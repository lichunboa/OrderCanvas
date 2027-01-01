// SPDX-License-Identifier: MPL-2.0
// Unified native workbench. Original module attribution: Indicators/THIRD_PARTY.md.
#property strict
#property copyright "Price Action Workbench; MPL-2.0 source acknowledgements in THIRD_PARTY.md"
#property version "3.01" // = OrderCanvas OC_VERSION 3.0.1
#property indicator_chart_window
#property indicator_buffers 6
#property indicator_plots 5
#property indicator_type1 DRAW_LINE
#property indicator_label1 "图表均线"
#property indicator_type2 DRAW_LINE
#property indicator_label2 "另一周期均线"
#property indicator_type3 DRAW_NONE
#property indicator_label3 "K线计数"
#property indicator_type4 DRAW_NONE
#property indicator_label4 "入场参考均线"
#property indicator_type5 DRAW_NONE
#property indicator_label5 "入场信号 H1=1 H2=2 L1=4 L2=8"
#include "../Include/TVWorkbenchDomain.mqh"
#include "../Include/OCReplayModeDomain.mqh"
input group "工作台模块"
input bool EnablePriceAction=true;
input bool EnableBarCount=true;
input bool EnableEntrySignals=true;
input group "均线与形态"
#include "../Include/TVWorkbenchPA.mqh"
input group "K线计数"
#include "../Include/TVWorkbenchBC.mqh"
input group "入场信号"
#include "../Include/TVWorkbenchSE.mqh"
// Internal lifecycle revision prevents MT5 from reviving a detached cached renderer.
sinput long WorkbenchInstance=0;
// Panel-created instances carry their R3 style/alert values in a per-chart file
// tagged with the same revision (see TV_WORKBENCH_PARAMS).
void WorkbenchLoadExtension()
{
 if(WorkbenchInstance<=0)return;
 const int f=FileOpen(WorkbenchExtensionFile(ChartID()),FILE_READ|FILE_TXT|FILE_ANSI|FILE_SHARE_READ);if(f==INVALID_HANDLE)return;
 const string head=FileReadString(f);const long revision=StringToInteger(FileReadString(f));
 long v[TV_WORKBENCH_EXT_VALUES];int n=0;while(n<TV_WORKBENCH_EXT_VALUES && !FileIsEnding(f))v[n++]=StringToInteger(FileReadString(f));
 FileClose(f);
 if(head!="TVSTUDYEXT1" || revision!=WorkbenchInstance || n!=TV_WORKBENCH_EXT_VALUES)return;
 PA_PVHighColor=(color)v[0];PA_PVLowColor=(color)v[1];PA_PVHighStyle=(ENUM_LINE_STYLE)v[2];PA_PVHighWidth=(int)v[3];PA_PVLowStyle=(ENUM_LINE_STYLE)v[4];PA_PVLowWidth=(int)v[5];
 PA_AlertOpen=v[6]!=0;PA_AlertWick=v[7]!=0;PA_AlertBody=v[8]!=0;PA_AlertPatterns=v[9]!=0;PA_AlertNotifications=v[10]!=0;
 PA_OpenUpColor=(color)v[11];PA_OpenDownColor=(color)v[12];PA_WickUpColor=(color)v[13];PA_WickDownColor=(color)v[14];PA_BodyUpColor=(color)v[15];PA_BodyDownColor=(color)v[16];
 SE_AlertNotifications=v[17]!=0;
}
bool StudyBackgroundChanged();
ulong g_workbenchStartedTick=0,g_workbenchLastHousekeepMs=0,g_workbenchLastOrphanCheckMs=0;
bool  g_workbenchEmbedded=false;
bool  g_workbenchSelfDetaching=false;
bool  g_suiteLastBcActive=true;
bool  g_suiteBcForceFull=false;

int SuiteBarCountPeriodSlot()
{
 const int sec=PeriodSeconds(_Period);
 return sec<300?0:(sec<900?1:(sec<1800?2:(sec<3600?3:(sec<14400?4:(sec<86400?5:6)))));
}
bool SuiteBarCountActive()
{
 if(!EnableBarCount)return false;
 if(WorkbenchInstance<=0)return true;
 const string key="TVST.BcTfMask."+IntegerToString(ChartID());
 if(!GlobalVariableCheck(key))return SuiteBarCountPeriodSlot()==1;
 const int mask=(int)MathRound(GlobalVariableGet(key));
 return ((mask>>SuiteBarCountPeriodSlot())&1)!=0;
}

// W53-4 O(1) Incremental Series Checkpoint & Shadow-Buffer Resume:
// MT5 passes prevCalculated == 0 whenever background .hc history chunks merge on _Symbol (e.g. every 2.5..3.3s after
// visiting MN1/W1/D1 or ServeMae CopyRates), even when all closed bars [0 .. savedN-2] on this chart are 100% unchanged.
// Verifying 8 OHLC+time checkpoints across [0 .. savedN-2] (and restoring plot buffers via memcpy if MT5 cleared them)
// promotes spurious prevCalculated == 0 calls to O(1) tail-bar incremental updates (~12 us vs 15..95 ms for 100k bars).
#define TV_SUITE_CHECKPOINTS 8
int      g_suiteSavedN=0;
ulong    g_suiteIncrementalResumes=0;
datetime g_suiteChkTime[TV_SUITE_CHECKPOINTS];
double   g_suiteChkOpen[TV_SUITE_CHECKPOINTS];
double   g_suiteChkHigh[TV_SUITE_CHECKPOINTS];
double   g_suiteChkLow[TV_SUITE_CHECKPOINTS];
double   g_suiteChkClose[TV_SUITE_CHECKPOINTS];
double   g_suiteShadowPaEma[],g_suiteShadowPaMtf[],g_suiteShadowPaCalc[];
double   g_suiteShadowBcCount[],g_suiteShadowSeEma[],g_suiteShadowSeSig[];

void SuiteResetIncrementalState()
{
 g_suiteSavedN=0;
 ArrayResize(g_suiteShadowPaEma,0);ArrayResize(g_suiteShadowPaMtf,0);ArrayResize(g_suiteShadowPaCalc,0);
 ArrayResize(g_suiteShadowBcCount,0);ArrayResize(g_suiteShadowSeEma,0);ArrayResize(g_suiteShadowSeSig,0);
}
int SuiteCheckpointBarIndex(const int slot,const int stableEnd)
{
 if(stableEnd<=0 || slot<=0)return 0;
 if(slot==1)return MathMin(1,stableEnd);
 if(slot==2)return stableEnd/4;
 if(slot==3)return stableEnd/2;
 if(slot==4)return (stableEnd*3)/4;
 if(slot==5)return MathMax(0,stableEnd-16);
 if(slot==6)return MathMax(0,stableEnd-2);
 return stableEnd;
}
bool SuiteCanResumeSpuriousFullRecalc(const int n,const datetime &time[],const double &open[],
                                      const double &high[],const double &low[],const double &close[])
{
 if(g_suiteSavedN<16 || n<g_suiteSavedN || (n-g_suiteSavedN)>512)return false;
 const bool bcActive=SuiteBarCountActive();
 if(EnablePriceAction && (ArraySize(PA_states)<g_suiteSavedN || ArraySize(g_suiteShadowPaCalc)<g_suiteSavedN))return false;
 if(bcActive && (ArraySize(BC_counting)<g_suiteSavedN || ArraySize(g_suiteShadowBcCount)<g_suiteSavedN))return false;
 if(EnableEntrySignals && (ArraySize(SE_states)<g_suiteSavedN || ArraySize(g_suiteShadowSeEma)<g_suiteSavedN))return false;
 const int stableEnd=g_suiteSavedN-2;
 for(int s=0;s<TV_SUITE_CHECKPOINTS;s++)
 {
  const int idx=SuiteCheckpointBarIndex(s,stableEnd);
  if(time[idx]!=g_suiteChkTime[s] || open[idx]!=g_suiteChkOpen[s] ||
     high[idx]!=g_suiteChkHigh[s] || low[idx]!=g_suiteChkLow[s] || close[idx]!=g_suiteChkClose[s])
   return false;
 }
 return true;
}
void SuiteRestorePlotBuffersIfWiped(const int resumeN)
{
 const int tail=resumeN-2;
 if(tail<0)return;
 if(EnablePriceAction && (PA_emaCalc[0]!=g_suiteShadowPaCalc[0] || PA_emaCalc[tail]!=g_suiteShadowPaCalc[tail] ||
    PA_ema[tail]!=g_suiteShadowPaEma[tail] || PA_mtf[tail]!=g_suiteShadowPaMtf[tail]))
 {
  ArrayCopy(PA_ema,g_suiteShadowPaEma,0,0,resumeN);
  ArrayCopy(PA_mtf,g_suiteShadowPaMtf,0,0,resumeN);
  ArrayCopy(PA_emaCalc,g_suiteShadowPaCalc,0,0,resumeN);
 }
 if(SuiteBarCountActive() && (BC_count[0]!=g_suiteShadowBcCount[0] || BC_count[tail]!=g_suiteShadowBcCount[tail]))
  ArrayCopy(BC_count,g_suiteShadowBcCount,0,0,resumeN);
 if(EnableEntrySignals && (SE_ema[0]!=g_suiteShadowSeEma[0] || SE_ema[tail]!=g_suiteShadowSeEma[tail] ||
    SE_signals[tail]!=g_suiteShadowSeSig[tail]))
 {
  ArrayCopy(SE_ema,g_suiteShadowSeEma,0,0,resumeN);
  ArrayCopy(SE_signals,g_suiteShadowSeSig,0,0,resumeN);
 }
}
void SuiteSaveIncrementalState(const int n,const int effPrev,const datetime &time[],const double &open[],
                               const double &high[],const double &low[],const double &close[])
{
 if(n<16){g_suiteSavedN=0;return;}
 const bool bcActive=SuiteBarCountActive();
 const bool fullCopy=(effPrev<=0 || effPrev>n ||
                      (EnablePriceAction && ArraySize(g_suiteShadowPaCalc)<g_suiteSavedN) ||
                      (bcActive && ArraySize(g_suiteShadowBcCount)<g_suiteSavedN) ||
                      (EnableEntrySignals && ArraySize(g_suiteShadowSeEma)<g_suiteSavedN));
 const int start=fullCopy?0:MathMax(0,effPrev-1);
 const int count=n-start;
 if(EnablePriceAction)
 {
  if(ArraySize(g_suiteShadowPaCalc)!=n){ArrayResize(g_suiteShadowPaEma,n,256);ArrayResize(g_suiteShadowPaMtf,n,256);ArrayResize(g_suiteShadowPaCalc,n,256);}
  if(fullCopy){ArrayCopy(g_suiteShadowPaEma,PA_ema,0,0,n);ArrayCopy(g_suiteShadowPaMtf,PA_mtf,0,0,n);ArrayCopy(g_suiteShadowPaCalc,PA_emaCalc,0,0,n);}
  else for(int i=start;i<start+count;i++){g_suiteShadowPaEma[i]=PA_ema[i];g_suiteShadowPaMtf[i]=PA_mtf[i];g_suiteShadowPaCalc[i]=PA_emaCalc[i];}
 }
 if(bcActive)
 {
  if(ArraySize(g_suiteShadowBcCount)!=n)ArrayResize(g_suiteShadowBcCount,n,256);
  if(fullCopy)ArrayCopy(g_suiteShadowBcCount,BC_count,0,0,n);
  else for(int i=start;i<start+count;i++)g_suiteShadowBcCount[i]=BC_count[i];
 }
 if(EnableEntrySignals)
 {
  if(ArraySize(g_suiteShadowSeEma)!=n){ArrayResize(g_suiteShadowSeEma,n,256);ArrayResize(g_suiteShadowSeSig,n,256);}
  if(fullCopy){ArrayCopy(g_suiteShadowSeEma,SE_ema,0,0,n);ArrayCopy(g_suiteShadowSeSig,SE_signals,0,0,n);}
  else for(int i=start;i<start+count;i++){g_suiteShadowSeEma[i]=SE_ema[i];g_suiteShadowSeSig[i]=SE_signals[i];}
 }
 const int stableEnd=n-2;
 for(int s=0;s<TV_SUITE_CHECKPOINTS;s++)
 {
  const int idx=SuiteCheckpointBarIndex(s,stableEnd);
  g_suiteChkTime[s]=time[idx];g_suiteChkOpen[s]=open[idx];
  g_suiteChkHigh[s]=high[idx];g_suiteChkLow[s]=low[idx];g_suiteChkClose[s]=close[idx];
 }
 g_suiteSavedN=n;
}
bool WorkbenchSelfDestructIfOrphan()
{
 if(g_workbenchSelfDetaching)return true;
 const ulong now=GetTickCount64();
 const string rmKey="OC.Removed."+IntegerToString(ChartID());
 bool shouldDetach=false;
 if(GlobalVariableCheck(rmKey))
 {
  const ulong rmAt=(ulong)GlobalVariableGet(rmKey);
  if(rmAt+2000>=g_workbenchStartedTick && rmAt<=now+10000)
   shouldDetach=true;
 }
 if(!shouldDetach && g_workbenchEmbedded && now-g_workbenchLastOrphanCheckMs>=1500)
 {
  g_workbenchLastOrphanCheckMs=now;
  if(StringFind(ChartGetString(0,CHART_EXPERT_NAME),"OrderCanvas")!=0)
   shouldDetach=true;
 }
 if(!shouldDetach)return false;
 g_workbenchSelfDetaching=true;
 EventKillTimer();
 StudyToastClear();
 PA_Deinit(REASON_REMOVE);BC_Deinit(REASON_REMOVE);SE_Deinit(REASON_REMOVE);StudyReset();
 ObjectsDeleteAll(0,"TVST_PAIO_");
 ObjectsDeleteAll(0,"TVST_BC_");
 ObjectsDeleteAll(0,"TVST_SE_");
 bool deleted=false;
 for(int i=ChartIndicatorsTotal(0,0)-1;i>=0;i--)
 {
  const string nm=ChartIndicatorName(0,0,i);
  if(nm==TV_WORKBENCH_NAME || StringFind(nm,"TVStudySuite")>=0)
   if(ChartIndicatorDelete(0,0,nm))deleted=true;
 }
 if(!deleted)ChartIndicatorDelete(0,0,TV_WORKBENCH_NAME);
 ChartRedraw(0);
 return true;
}
int OnInit()
{
 g_workbenchStartedTick=GetTickCount64();
 g_workbenchLastHousekeepMs=g_workbenchStartedTick;
 g_workbenchLastOrphanCheckMs=g_workbenchStartedTick;
 g_workbenchEmbedded=(StringFind(MQLInfoString(MQL_PROGRAM_PATH),"::")>=0);
 g_workbenchSelfDetaching=false;
 g_suiteLastBcActive=SuiteBarCountActive();
 g_suiteBcForceFull=false;
 SuiteResetIncrementalState();
 WorkbenchLoadExtension();
 int a=PA_Init(),b=BC_Init(),c=SE_Init();
 if(a!=INIT_SUCCEEDED || b!=INIT_SUCCEEDED || c!=INIT_SUCCEEDED)
 {PrintFormat("[WORKBENCH_INIT_FAILED] symbol=%s period=%s PA=%d BC=%d SE=%d error=%d",_Symbol,EnumToString(_Period),a,b,c,GetLastError());return INIT_FAILED;}
 const string cidStr=IntegerToString(ChartID());
 const string prefixes[]={PA_prefix,BC_prefix,SE_prefix};const string roots[]={"TVST_PAIO_","TVST_BC_","TVST_SE_"};
 long newIds[3]={0,0,0};
 bool retiredPrev=false;
 for(int i=0;i<3;i++)
 {
  newIds[i]=(long)StringToInteger(StringSubstr(prefixes[i],StringLen(roots[i])));
  const string actKey="TVST.Workbench.Active."+cidStr+"."+IntegerToString(i);
  if(GlobalVariableCheck(actKey))
  {
   const long prevAct=(long)GlobalVariableGet(actKey);
   if(prevAct>0 && prevAct!=newIds[i])
   {
    ObjectsDeleteAll(0,roots[i]+IntegerToString(prevAct)+"_");
    GlobalVariableSet("TVST.Workbench.Prev."+cidStr+"."+IntegerToString(i),(double)prevAct);
    retiredPrev=true;
   }
  }
  const string prevKey="TVST.Workbench.Prev."+cidStr+"."+IntegerToString(i);
  if(GlobalVariableCheck(prevKey))
  {
   const long prevSaved=(long)GlobalVariableGet(prevKey);
   if(prevSaved>0 && prevSaved!=newIds[i])
   {
    ObjectsDeleteAll(0,roots[i]+IntegerToString(prevSaved)+"_");
    GlobalVariableSet(prevKey,0.0);
    retiredPrev=true;
   }
  }
  GlobalVariableSet(actKey,(double)newIds[i]);
 }
 long minNewId=newIds[0];if(newIds[1]<minNewId)minNewId=newIds[1];if(newIds[2]<minNewId)minNewId=newIds[2];
 if(retiredPrev && minNewId>0)
 {
  GlobalVariableSet("TVST.Workbench.Retired."+cidStr,(double)minNewId);
  GlobalVariableSet("TVST.Workbench.SweptOnce."+cidStr,1.0);
 }
 IndicatorSetString(INDICATOR_SHORTNAME,TV_WORKBENCH_NAME);
 StudyBackgroundChanged();   // seed studyChartBg so the first timer tick never fires a false theme-change reload
 if(!EventSetMillisecondTimer(250))EventSetTimer(1); // fast orphan detach (<=250ms) + 1s study housekeeping
 PlotIndexSetInteger(0,PLOT_DRAW_TYPE,EnablePriceAction && PA_ShowChartEMA?DRAW_LINE:DRAW_NONE);
 PlotIndexSetInteger(1,PLOT_DRAW_TYPE,EnablePriceAction && PA_ShowThirdEMA?DRAW_LINE:DRAW_NONE);
 return INIT_SUCCEEDED;
}
// A theme switch changes the chart background: recolour at once. The check used to live only in OnCalculate, which
// needs a tick - on a quiet market the gap zones kept the old theme's blend (Owner 2026-10-25). The refresh makes
// MetaTrader call OnCalculate, which then repaints everything (studyForceFull).
bool studyForceFull=false;
bool StudyBackgroundChanged()
{const string key="TVST.Bg."+IntegerToString(ChartID());if(!GlobalVariableCheck(key))return false;const color bg=(color)(long)GlobalVariableGet(key);if(bg==studyChartBg)return false;studyChartBg=bg;return true;}
void PublishStudyLayers()
{
 StudyPublishObjectCount();
 if(!studyRaisePending)return;
 StudyPublishRaise();
 if(OCIsReplaySeriesName(_Symbol))
    EventChartCustom(0,(ushort)TV_WORKBENCH_RAISE_EVENT,0,0.0,"");
}
void OnTimer()
{
 if(WorkbenchSelfDestructIfOrphan())return;
#ifndef TV_STUDY_HOST_TEST
 if(StudyActiveDragNow())return;
#endif
 const ulong now=GetTickCount64();
 if(now-g_workbenchLastHousekeepMs<950)return;
 g_workbenchLastHousekeepMs=now;
 const bool bcNow=SuiteBarCountActive();
 if(bcNow!=g_suiteLastBcActive)
 {
  g_suiteLastBcActive=bcNow;
  if(!bcNow){BC_Deinit(REASON_REMOVE);ObjectsDeleteAll(0,BC_prefix);ArrayResize(g_suiteShadowBcCount,0);ChartRedraw();}
  else{g_suiteBcForceFull=true;ChartRedraw();}
 }
 StudyToastTick();PublishStudyLayers();if(StudyBackgroundChanged()){StudyRecolorBlendedBoxes();studyForceFull=true;ChartRedraw();}
}
void OnDeinit(const int reason)
{
 EventKillTimer();StudyToastClear();SuiteResetIncrementalState();
 PrintFormat("[STUDY_CACHE] commands=%I64u skipped=%I64u resumes=%I64u",studyCacheCommands,studyCacheSkips,g_suiteIncrementalResumes);
 const string cidStr=IntegerToString(ChartID());
 const string savedPa=PA_prefix,savedBc=BC_prefix,savedSe=SE_prefix;
 PA_Deinit(reason);BC_Deinit(reason);SE_Deinit(reason);StudyReset();
 if(savedPa!="")ObjectsDeleteAll(0,savedPa);
 if(savedBc!="")ObjectsDeleteAll(0,savedBc);
 if(savedSe!="")ObjectsDeleteAll(0,savedSe);
 const long paId=StringToInteger(StringSubstr(savedPa,StringLen("TVST_PAIO_")));
 const long bcId=StringToInteger(StringSubstr(savedBc,StringLen("TVST_BC_")));
 const long seId=StringToInteger(StringSubstr(savedSe,StringLen("TVST_SE_")));
 if(paId>0)GlobalVariableSet("TVST.Workbench.Prev."+cidStr+".0",(double)paId);
 if(bcId>0)GlobalVariableSet("TVST.Workbench.Prev."+cidStr+".1",(double)bcId);
 if(seId>0)GlobalVariableSet("TVST.Workbench.Prev."+cidStr+".2",(double)seId);
 const string markKey="TVST.Workbench.Retired."+cidStr;
 const long prevMark=GlobalVariableCheck(markKey)?(long)GlobalVariableGet(markKey):-1;
 if(paId>0 && seId>=paId && (prevMark<0 || prevMark<=seId))
  GlobalVariableSet(markKey,(double)(seId+1));
}
void EmptyModuleBuffer(double &buffer[],const int n,const int prev)
{for(int i=prev>0 && prev<=n?MathMax(0,prev-1):0;i<n;i++)buffer[i]=EMPTY_VALUE;}
int OnCalculate(const int n,const int prevCalculated,const datetime &time[],const double &open[],const double &high[],const double &low[],const double &close[],const long &tick_volume[],const long &volume[],const int &spread[])
{
 if(n<3)return 0;
 ArraySetAsSeries(time,false);ArraySetAsSeries(open,false);ArraySetAsSeries(high,false);ArraySetAsSeries(low,false);ArraySetAsSeries(close,false);
#ifndef TV_STUDY_HOST_TEST
 const bool dragActive=StudyActiveDragNow();
#else
 const bool dragActive=false;
#endif
 // The chart background decides the zone blend; a theme switch repaints everything once.
 // Never a synchronous chart read here (ChartGetInteger waits for the chart thread): while the panel EA
 // replaced this indicator, that read deadlocked MetaTrader on the Mac (round 26). The panel publishes
 // the background as a global; without a panel the dark default stays.
 if(!dragActive)
 {static ulong checked=0;const ulong now=GetTickCount64();if((prevCalculated==0 && g_suiteSavedN==0) || now-checked>2000){checked=now;const string key="TVST.Bg."+IntegerToString(ChartID());
  if(GlobalVariableCheck(key)){const color bg=(color)(long)GlobalVariableGet(key);if(bg!=studyChartBg){studyChartBg=bg;StudyRecolorBlendedBoxes();studyForceFull=true;}}}}
 const bool forceReset=studyForceFull;
 if(forceReset)SuiteResetIncrementalState();
 int prev=forceReset?0:prevCalculated;
 if(prev==0 && !forceReset && SuiteCanResumeSpuriousFullRecalc(n,time,open,high,low,close))
 {
  SuiteRestorePlotBuffersIfWiped(g_suiteSavedN);
  prev=g_suiteSavedN;
  g_suiteIncrementalResumes++;
 }
 studyForceFull=false;studyForceReset=forceReset;   // a new background: everything again, now
 ulong startUs=GetMicrosecondCount();if(prev==0)PrintFormat("[WORKBENCH_CALC] begin bars=%d",n);
 if(EnablePriceAction){if(PA_Calculate(n,prev,time,open,high,low,close,tick_volume,volume,spread)==0){studyForceReset=false;return 0;}}
 else{EmptyModuleBuffer(PA_ema,n,prev);EmptyModuleBuffer(PA_mtf,n,prev);EmptyModuleBuffer(PA_emaCalc,n,prev);}
 if(prev==0)PrintFormat("[WORKBENCH_CALC] price_action_us=%I64u",GetMicrosecondCount()-startUs);
 const bool bcActive=SuiteBarCountActive();
 if(bcActive!=g_suiteLastBcActive)
 {
  g_suiteLastBcActive=bcActive;
  if(!bcActive){BC_Deinit(REASON_REMOVE);ObjectsDeleteAll(0,BC_prefix);ArrayResize(g_suiteShadowBcCount,0);}
  else g_suiteBcForceFull=true;
 }
 if(bcActive){BC_Calculate(n,g_suiteBcForceFull?0:prev,time,open,high,low,close,tick_volume,volume,spread);g_suiteBcForceFull=false;}
 else EmptyModuleBuffer(BC_count,n,prev);
 if(prev==0)PrintFormat("[WORKBENCH_CALC] bar_count_us=%I64u",GetMicrosecondCount()-startUs);
 if(EnableEntrySignals)SE_Calculate(n,prev,time,open,high,low,close,tick_volume,volume,spread);
 else{EmptyModuleBuffer(SE_ema,n,prev);EmptyModuleBuffer(SE_signals,n,prev);}
 studyForceReset=false;
 SuiteSaveIncrementalState(n,prev,time,open,high,low,close);
 if(!dragActive)PublishStudyLayers();
 if(prev==0)PrintFormat("[WORKBENCH_CALC] ready bars=%d elapsed_us=%I64u",n,GetMicrosecondCount()-startUs);return n;
}
