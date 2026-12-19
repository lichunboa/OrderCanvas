#ifndef TV_STUDY_OBJECTS_MQH
#define TV_STUDY_OBJECTS_MQH
#include <Generic/HashMap.mqh>
// Native study presentation only. Namespaces never overlap ticket/trade objects.
// Indicator calculation must not synchronously query the chart while an EA
// is waiting for iCustom/ChartIndicatorAdd. Own a bounded local object registry.
string studyKeys[];datetime studyTimes[];
// One owned presentation record per registry slot; no synchronous chart reads.
struct TVStudyPaintState{bool created;uint pointMask,intMask,sweepEpoch;bool sweepHidden;datetime time[2];double price[2];long integers[6];string text;bool textKnown;color blendInk;double blendOpacity;};
TVStudyPaintState studyPaint[];ulong studyCacheCommands=0,studyCacheSkips=0;
bool studyForceReset=false,studyInSweep=false;uint studySweepEpoch=0;
void StudyTouch(const int index){if(index>=0){studyPaint[index].sweepEpoch=studySweepEpoch;studyPaint[index].sweepHidden=false;}}
// MT5 draws objects in the order they became visible: a bar count or H1 / L1 badge shown after the
// OrderCanvas ticket covered it (Owner round 26 #6). When this suite shows objects it bumps a chart
// global; the panel then lifts its own objects back on top (TVLiftOwnedObjects).
bool studyRaisePending=false;int studyRaiseCount=0;datetime studyRaiseTime=0;double studyRaisePrice=0.0;int studyLastPublishedCount=-1;int studyToastActiveObjects=0;
void StudyNoteForegroundCreate(const datetime t,const double p){studyRaisePending=true;studyRaiseCount++;studyRaiseTime=t;studyRaisePrice=p;}
void StudyPublishObjectCount()
{
 const int cur=ArraySize(studyKeys)+studyToastActiveObjects;
 if(cur==studyLastPublishedCount)return;
 studyLastPublishedCount=cur;
 GlobalVariableSet("TVST.ObjCount."+IntegerToString(ChartID()),(double)cur);
}
void StudyPublishRaise()
{
 StudyPublishObjectCount();
 if(!studyRaisePending)return;
 const string cid=IntegerToString(ChartID());
 const int cnt=studyRaiseCount;const datetime rt=studyRaiseTime;const double rp=studyRaisePrice;
 studyRaisePending=false;studyRaiseCount=0;studyRaiseTime=0;studyRaisePrice=0.0;
 GlobalVariableSet("TVST.RaiseCnt."+cid,(double)cnt);
 GlobalVariableSet("TVST.RaiseTime."+cid,(double)rt);
 GlobalVariableSet("TVST.RaisePrice."+cid,rp);
 GlobalVariableSet("TVST.Raise."+cid,(double)GetTickCount64());
}
int StudyIntSlot(const ENUM_OBJECT_PROPERTY_INTEGER property)
{return property==OBJPROP_COLOR?0:(property==OBJPROP_FONTSIZE?1:(property==OBJPROP_ANCHOR?2:(property==OBJPROP_STYLE?3:(property==OBJPROP_TIMEFRAMES?4:(property==OBJPROP_WIDTH?5:-1)))));}
void StudySetInt(const int index,const string key,const ENUM_OBJECT_PROPERTY_INTEGER property,const long value)
{
 if(studyInSweep && property==OBJPROP_TIMEFRAMES){studyPaint[index].sweepEpoch=studySweepEpoch;studyPaint[index].sweepHidden=(value==OBJ_NO_PERIODS);return;}
 int slot=StudyIntSlot(property);uint bit=slot>=0?(uint)(1<<slot):0;
 if(slot>=0 && (studyPaint[index].intMask&bit)!=0 && studyPaint[index].integers[slot]==value){studyCacheSkips++;return;}
 studyCacheCommands++;if(ObjectSetInteger(0,key,property,value) && slot>=0){studyPaint[index].integers[slot]=value;studyPaint[index].intMask|=bit;}
}
void StudyMoveCached(const int index,const string key,const int point,const datetime time,const double price)
{
 uint bit=(uint)(1<<point);if((studyPaint[index].pointMask&bit)!=0 && studyPaint[index].time[point]==time && studyPaint[index].price[point]==price){studyCacheSkips++;return;}
 studyCacheCommands++;if(ObjectMove(0,key,point,time,price)){studyPaint[index].time[point]=time;studyPaint[index].price[point]=price;studyPaint[index].pointMask|=bit;}
}
void StudySetText(const int index,const string key,const string text)
{
 if(studyPaint[index].textKnown && studyPaint[index].text==text){studyCacheSkips++;return;}
 studyCacheCommands++;if(ObjectSetString(0,key,OBJPROP_TEXT,text)){studyPaint[index].text=text;studyPaint[index].textKnown=true;}
}
CHashMap<string,int> studyIndexMap;bool studyIndexHealthy=true;
void StudyReindex()
{studyIndexMap.Clear();studyIndexHealthy=true;for(int i=0;i<ArraySize(studyKeys);i++)if(!studyIndexMap.Add(studyKeys[i],i))studyIndexHealthy=false;}
int StudyIndex(const string key)
{
 if(studyIndexHealthy){int index=-1;return studyIndexMap.TryGetValue(key,index)?index:-1;}
 for(int i=0;i<ArraySize(studyKeys);i++)if(studyKeys[i]==key)return i;return -1;
}
bool StudyNew(const string key,const datetime t)
{
 if(StudyIndex(key)>=0)return false;int n=ArraySize(studyKeys);ArrayResize(studyKeys,n+1,256);ArrayResize(studyTimes,n+1,256);ArrayResize(studyPaint,n+1,256);ZeroMemory(studyPaint[n]);studyKeys[n]=key;studyTimes[n]=t;
 if(studyIndexHealthy && !studyIndexMap.Add(key,n))studyIndexHealthy=false;return true;
}
void StudyReset(){for(int i=0;i<ArraySize(studyKeys);i++)ObjectDelete(0,studyKeys[i]);ArrayResize(studyKeys,0);ArrayResize(studyTimes,0);ArrayResize(studyPaint,0);studyIndexMap.Clear();studyIndexHealthy=true;}
// Each unified module cleans only its own namespace; indexed lookup avoids
// turning three standalone registries into one per-tick quadratic scan.
void StudyResetPrefix(const string studyNamespace)
{
 bool removed=false;for(int i=ArraySize(studyKeys)-1;i>=0;i--)if(StringFind(studyKeys[i],studyNamespace)==0)
 {ObjectDelete(0,studyKeys[i]);ArrayRemove(studyKeys,i,1);ArrayRemove(studyTimes,i,1);ArrayRemove(studyPaint,i,1);removed=true;}
 if(removed)StudyReindex();
}
// Mark-and-sweep pass for full recalculations (prev==0): keeps existing unchanged chart objects in place
// instead of deleting and recreating them (which forced MT5 to draw H1/H2/ioi/bar-counts on top of the
// OrderCanvas ticket panel on every Replay step!).
void StudyBeginSweep(const string studyNamespace)
{
 if(studyForceReset){StudyResetPrefix(studyNamespace);return;}
 studySweepEpoch++;if(studySweepEpoch==0)studySweepEpoch=1;
 studyInSweep=true;
}
void StudyEndSweep(const string studyNamespace)
{
 if(!studyInSweep)return;
 studyInSweep=false;
 bool removed=false;
 for(int i=ArraySize(studyKeys)-1;i>=0;i--)
 {
  if(StringFind(studyKeys[i],studyNamespace)!=0)continue;
  if(studyPaint[i].sweepEpoch!=studySweepEpoch)
  {
   ObjectDelete(0,studyKeys[i]);ArrayRemove(studyKeys,i,1);ArrayRemove(studyTimes,i,1);ArrayRemove(studyPaint,i,1);removed=true;
   continue;
  }
  StudySetInt(i,studyKeys[i],OBJPROP_TIMEFRAMES,studyPaint[i].sweepHidden?OBJ_NO_PERIODS:OBJ_ALL_PERIODS);
 }
 if(removed)StudyReindex();
}
string StudyPrefix(const string name)
{
 // Replacing an indicator can defer old OnDeinit until after new OnInit.
 // A monotonic namespace prevents that old cleanup deleting new drawings.
 string counter="TVST.Instance."+IntegerToString(ChartID());
 if(!GlobalVariableCheck(counter))GlobalVariableSet(counter,0);
 double previous=GlobalVariableGet(counter);
 while(!GlobalVariableSetOnCondition(counter,previous+1,previous))previous=GlobalVariableGet(counter);
 return "TVST_"+name+"_"+IntegerToString((long)(previous+1))+"_";
}
string StudyKey(const string studyNamespace,const string role,const datetime t){return studyNamespace+role+"_"+IntegerToString((long)t);}
int StudyEnsure(const string key,const datetime a,const ENUM_OBJECT type,const double p0,const datetime b=0,const double p1=0)
{
 StudyNew(key,a);int index=StudyIndex(key);if(index<0)return -1;if(studyPaint[index].created)return index;
 studyCacheCommands++;bool created=type==OBJ_TEXT?ObjectCreate(0,key,type,0,a,p0):ObjectCreate(0,key,type,0,a,p0,b,p1);if(!created)return -1;
 if(type==OBJ_TEXT)StudyNoteForegroundCreate(a,p0);   // zones and lines are drawn behind the candles
 studyPaint[index].created=true;studyPaint[index].time[0]=a;studyPaint[index].price[0]=p0;studyPaint[index].pointMask=1;
 if(type!=OBJ_TEXT){studyPaint[index].time[1]=b;studyPaint[index].price[1]=p1;studyPaint[index].pointMask=3;}
 // Labels (bar counts) in front of the grid; zones and lines stay behind the candles.
 ObjectSetInteger(0,key,OBJPROP_SELECTABLE,false);ObjectSetInteger(0,key,OBJPROP_HIDDEN,true);ObjectSetInteger(0,key,OBJPROP_BACK,type!=OBJ_TEXT);ObjectSetString(0,key,OBJPROP_TOOLTIP,"\n");studyCacheCommands+=4;
 if(type==OBJ_TEXT){ObjectSetString(0,key,OBJPROP_FONT,"Arial");studyCacheCommands++;}
 if(type==OBJ_RECTANGLE){ObjectSetInteger(0,key,OBJPROP_FILL,true);studyCacheCommands++;}
 if(type==OBJ_TREND){ObjectSetInteger(0,key,OBJPROP_RAY_RIGHT,false);studyCacheCommands++;}
 return index;
}
void StudyText(const string key,const datetime t,const double price,const string text,const color ink,const int size,const ENUM_ANCHOR_POINT anchor)
{
 int i=StudyEnsure(key,t,OBJ_TEXT,price);if(i<0)return;StudyTouch(i);
 StudyMoveCached(i,key,0,t,price);StudySetText(i,key,text);StudySetInt(i,key,OBJPROP_COLOR,ink);StudySetInt(i,key,OBJPROP_FONTSIZE,size);StudySetInt(i,key,OBJPROP_ANCHOR,anchor);StudySetInt(i,key,OBJPROP_TIMEFRAMES,OBJ_ALL_PERIODS);
}
void StudyHide(const string key){int i=StudyIndex(key);if(i<0)return;if(studyInSweep){studyPaint[i].sweepHidden=true;return;}StudySetInt(i,key,OBJPROP_TIMEFRAMES,OBJ_NO_PERIODS);}
void StudyBox(const string key,const datetime a,const datetime b,const double top,const double bottom,const color ink)
{
 int i=StudyEnsure(key,a,OBJ_RECTANGLE,top,b,bottom);if(i<0)return;StudyTouch(i);
 StudyMoveCached(i,key,0,a,top);StudyMoveCached(i,key,1,b,bottom);StudySetInt(i,key,OBJPROP_COLOR,ink);StudySetInt(i,key,OBJPROP_TIMEFRAMES,OBJ_ALL_PERIODS);
}
void StudyLine(const string key,const datetime a,const datetime b,const double price,const color ink,const ENUM_LINE_STYLE style=STYLE_DASH,const int width=1)
{
 if(price==EMPTY_VALUE)return;int i=StudyEnsure(key,a,OBJ_TREND,price,b,price);if(i<0)return;StudyTouch(i);
 StudyMoveCached(i,key,0,a,price);StudyMoveCached(i,key,1,b,price);StudySetInt(i,key,OBJPROP_COLOR,ink);StudySetInt(i,key,OBJPROP_STYLE,style);if(width!=1 || (studyPaint[i].intMask&(1<<5))!=0)StudySetInt(i,key,OBJPROP_WIDTH,width);StudySetInt(i,key,OBJPROP_TIMEFRAMES,OBJ_ALL_PERIODS);
}
// Sweep only on a new bar/history reset; bounded by retained study history.
void StudyPrune(const string studyNamespace,const datetime oldest)
{
 bool removed=false;for(int i=ArraySize(studyKeys)-1;i>=0;i--)if(StringFind(studyKeys[i],studyNamespace)==0 && studyTimes[i]<oldest){ObjectDelete(0,studyKeys[i]);ArrayRemove(studyKeys,i,1);ArrayRemove(studyTimes,i,1);ArrayRemove(studyPaint,i,1);removed=true;}
 if(removed)StudyReindex();
}
// Owner 2026-10-15: signal alerts appear as a small toast in the chart's top-right
// corner (sound + journal line kept) instead of MetaTrader's Alert window, which
// takes the focus and covers the chart while trading. Toasts expire after 12 s.
#ifdef TV_STUDY_HOST_TEST
// The replay compares alerts with the Pine transcription's original wording.
#define StudySignalMessage(t,event,source) (_Symbol+" "+EnumToString((ENUM_TIMEFRAMES)_Period)+" "+TimeToString(t)+" "+(source)+(event))
#else
// Interface language: the OrderCanvas panel publishes it (1 Chinese, 0 English); a suite on its own
// follows the terminal language. Signal texts are short and translated (Owner round 27: the toast
// showed "BTCUSD PERIOD_M5 2026.10.18 07:35 PAIO: Gap Down(B…", cut off, English only).
bool StudyChinese()
{
 const string key="TVST.Lang."+IntegerToString(ChartID());
 if(GlobalVariableCheck(key))return GlobalVariableGet(key)!=0;
 return StringFind(TerminalInfoString(TERMINAL_LANGUAGE),"Chinese")>=0;
}
string StudySignalText(const string event)
{
 const bool zh=StudyChinese();
 string kind=StringFind(event,"(Open)")>0?(zh?"开盘缺口":"opening gap"):(StringFind(event,"(Wick)")>0?(zh?"影线缺口":"wick gap"):(StringFind(event,"(Body)")>0?(zh?"实体缺口":"body gap"):""));
 if(kind!="")return StringFind(event,"Gap Up")==0?(zh?"向上":"Up ")+kind:(zh?"向下":"Down ")+kind;
 if(event=="H1" || event=="H2")return event+(zh?" 买入信号":" buy signal");
 if(event=="L1" || event=="L2")return event+(zh?" 卖出信号":" sell signal");
 return event;
}
string StudySignalMessage(const datetime t,const string event,const string source)
{
 string tf=EnumToString((ENUM_TIMEFRAMES)_Period);StringReplace(tf,"PERIOD_","");
 return StudySignalText(event)+" · "+_Symbol+" "+tf+" · "+TimeToString(t,TIME_MINUTES);
}
#endif
#ifdef TV_STUDY_HOST_TEST
#ifndef STUDY_TOAST_HOST_SINK
#define STUDY_TOAST_HOST_SINK(m)
#endif
void StudyToast(const string message){STUDY_TOAST_HOST_SINK(message);}
void StudyToastTick(){}
void StudyToastClear(){}
#else
#define STUDY_TOAST_MAX 3
string studyToastText[STUDY_TOAST_MAX];ulong studyToastUntil[STUDY_TOAST_MAX];bool studyToastMade[STUDY_TOAST_MAX];
string StudyToastName(const int i){return "TVST_TOAST_"+IntegerToString(i);}
// One look with OrderCanvas's notes (Owner 2026-10-19): the chart theme's colours (it was always dark),
// a subtle frame and a bar on the left in the signal's colour - blue buy, red sell, amber gap.
color StudyToastAccent(const string text)
{
 if(StringFind(text,"买入")>=0 || StringFind(text,"buy")>=0)return C'41,98,255';
 if(StringFind(text,"卖出")>=0 || StringFind(text,"sell")>=0)return C'242,54,69';
 return C'255,152,0';
}
void StudyToastPaint()
{
 const double k=MathMax(1.0,TerminalInfoInteger(TERMINAL_SCREEN_DPI)/96.0);
 const int w=(int)MathRound(300*k),h=(int)MathRound(30*k),gap=(int)MathRound(6*k),bar=(int)MathMax(2,MathRound(3*k));
 const color bg=(color)ChartGetInteger(0,CHART_COLOR_BACKGROUND);
 const bool light=0.299*((int)bg&255)+0.587*(((int)bg>>8)&255)+0.114*(((int)bg>>16)&255)>128;
 for(int i=0;i<STUDY_TOAST_MAX;i++)
 {
  const string n=StudyToastName(i),nb=n+"_BAR";
  if(StringLen(studyToastText[i])==0){   // NULL until first use: == "" does not match NULL
 if(studyToastMade[i]){ObjectDelete(0,n);ObjectDelete(0,nb);studyToastMade[i]=false;}continue;}
  if(!studyToastMade[i])
  {
   studyToastMade[i]=ObjectCreate(0,n,OBJ_EDIT,0,0,0);if(!studyToastMade[i])continue;
   ObjectSetInteger(0,n,OBJPROP_CORNER,CORNER_RIGHT_UPPER);ObjectSetInteger(0,n,OBJPROP_READONLY,true);
   ObjectSetInteger(0,n,OBJPROP_SELECTABLE,false);ObjectSetInteger(0,n,OBJPROP_HIDDEN,true);ObjectSetInteger(0,n,OBJPROP_ZORDER,90);
   ObjectSetInteger(0,n,OBJPROP_FONTSIZE,9);ObjectSetString(0,n,OBJPROP_FONT,"Microsoft YaHei UI");ObjectSetInteger(0,n,OBJPROP_ALIGN,ALIGN_LEFT);
   ObjectSetInteger(0,n,OBJPROP_XSIZE,w);ObjectSetInteger(0,n,OBJPROP_YSIZE,h);ObjectSetInteger(0,n,OBJPROP_XDISTANCE,w+(int)MathRound(10*k));
   ObjectCreate(0,nb,OBJ_RECTANGLE_LABEL,0,0,0);ObjectSetInteger(0,nb,OBJPROP_CORNER,CORNER_RIGHT_UPPER);ObjectSetInteger(0,nb,OBJPROP_BORDER_TYPE,BORDER_FLAT);
   ObjectSetInteger(0,nb,OBJPROP_SELECTABLE,false);ObjectSetInteger(0,nb,OBJPROP_HIDDEN,true);ObjectSetInteger(0,nb,OBJPROP_ZORDER,91);
   ObjectSetInteger(0,nb,OBJPROP_XSIZE,bar);ObjectSetInteger(0,nb,OBJPROP_YSIZE,h-(int)MathRound(12*k));ObjectSetInteger(0,nb,OBJPROP_XDISTANCE,w+(int)MathRound(10*k)-(int)MathRound(6*k));
  }
  const int y=(int)MathRound(36*k)+i*(h+gap);const color accent=StudyToastAccent(studyToastText[i]);
  ObjectSetInteger(0,n,OBJPROP_BGCOLOR,light?C'255,255,255':C'30,34,45');ObjectSetInteger(0,n,OBJPROP_BORDER_COLOR,light?C'209,212,220':C'54,58,69');ObjectSetInteger(0,n,OBJPROP_COLOR,light?C'19,23,34':C'219,219,219');
  ObjectSetInteger(0,n,OBJPROP_YDISTANCE,y);
  ObjectSetString(0,n,OBJPROP_TEXT,"   "+studyToastText[i]);ObjectSetString(0,n,OBJPROP_TOOLTIP,studyToastText[i]);
  ObjectSetInteger(0,nb,OBJPROP_YDISTANCE,y+(int)MathRound(6*k));ObjectSetInteger(0,nb,OBJPROP_BGCOLOR,accent);ObjectSetInteger(0,nb,OBJPROP_COLOR,accent);
 }
 int toastObjs=0;for(int ti=0;ti<STUDY_TOAST_MAX;ti++)if(studyToastMade[ti])toastObjs+=2;
 studyToastActiveObjects=toastObjs;
 StudyPublishObjectCount();
 ChartRedraw();
}
void StudyToast(const string message)
{
 Print("[ALERT] ",message);PlaySound("alert.wav");
 for(int i=STUDY_TOAST_MAX-1;i>0;i--){studyToastText[i]=studyToastText[i-1];studyToastUntil[i]=studyToastUntil[i-1];}
 studyToastText[0]=message;studyToastUntil[0]=GetTickCount64()+12000;StudyToastPaint();
}
void StudyToastTick()
{
 const ulong now=GetTickCount64();bool changed=false;
 for(int i=STUDY_TOAST_MAX-1;i>=0;i--)if(studyToastText[i]!="" && now>=studyToastUntil[i])
 {for(int j=i;j<STUDY_TOAST_MAX-1;j++){studyToastText[j]=studyToastText[j+1];studyToastUntil[j]=studyToastUntil[j+1];}studyToastText[STUDY_TOAST_MAX-1]="";changed=true;}
 if(changed)StudyToastPaint();
}
void StudyToastClear(){for(int i=0;i<STUDY_TOAST_MAX;i++){studyToastText[i]="";if(studyToastMade[i]){ObjectDelete(0,StudyToastName(i));ObjectDelete(0,StudyToastName(i)+"_BAR");}studyToastMade[i]=false;}studyToastActiveObjects=0;}
#endif
// Zone fills are opaque: blend them toward the chart background (dark or light theme), not a
// fixed dark grey - on a white chart the old blend drew near-black boxes (Owner 2026-10-16).
color studyChartBg=C'15,15,15';
color StudyBlend(const color ink,const double opacity)
{
 const int br=(int)studyChartBg&255,bgr=((int)studyChartBg>>8)&255,bb=((int)studyChartBg>>16)&255;
 return (color)((int)(((int)ink&255)*opacity+br*(1-opacity))|((int)((((int)ink>>8)&255)*opacity+bgr*(1-opacity))<<8)|((int)((((int)ink>>16)&255)*opacity+bb*(1-opacity))<<16));
}
void StudyBoxBlend(const string key,const datetime a,const datetime b,const double top,const double bottom,const color rawInk,const double opacity)
{
 const int i=StudyEnsure(key,a,OBJ_RECTANGLE,top,b,bottom);if(i<0)return;StudyTouch(i);
 studyPaint[i].blendInk=rawInk;studyPaint[i].blendOpacity=opacity;
 StudyMoveCached(i,key,0,a,top);StudyMoveCached(i,key,1,b,bottom);StudySetInt(i,key,OBJPROP_COLOR,StudyBlend(rawInk,opacity));StudySetInt(i,key,OBJPROP_TIMEFRAMES,OBJ_ALL_PERIODS);
}
void StudyRecolorBlendedBoxes()
{
 for(int i=0;i<ArraySize(studyKeys);i++)
  if(studyPaint[i].created && studyPaint[i].blendOpacity>0.0)
   StudySetInt(i,studyKeys[i],OBJPROP_COLOR,StudyBlend(studyPaint[i].blendInk,studyPaint[i].blendOpacity));
}
#endif
