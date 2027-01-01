#ifndef TV_STUDY_OBJECTS_MQH
#define TV_STUDY_OBJECTS_MQH
#include <Generic/HashMap.mqh>
// Native study presentation only. Namespaces never overlap ticket/trade objects.
// Indicator calculation must not synchronously query the chart while an EA
// is waiting for iCustom/ChartIndicatorAdd. Own a bounded local object registry.

string studyBadgeResName[4];
int studyBadgeResW[4],studyBadgeResH[4];
bool studyBadgeResValid=false;
void StudyBindBadgeResource(const int role,const string resName,const int w,const int h)
{
 if(role<0 || role>3)return;
 studyBadgeResName[role]=resName;studyBadgeResW[role]=w;studyBadgeResH[role]=h;
 studyBadgeResValid=true;
}
void StudyUnbindBadgeResources()
{
 for(int i=0;i<4;i++){studyBadgeResName[i]="";studyBadgeResW[i]=0;studyBadgeResH[i]=0;}
 studyBadgeResValid=false;
}

color studyChartBg=C'15,15,15';
color StudyBlend(const color ink,const double opacity)
{
 const int br=(int)studyChartBg&255,bgr=((int)studyChartBg>>8)&255,bb=((int)studyChartBg>>16)&255;
 return (color)((int)(((int)ink&255)*opacity+br*(1-opacity))|((int)((((int)ink>>8)&255)*opacity+bgr*(1-opacity))<<8)|((int)((((int)ink>>16)&255)*opacity+bb*(1-opacity))<<16));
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

#ifdef TV_STUDY_HOST_TEST
string studyKeys[];datetime studyTimes[];
struct TVStudyPaintState{bool created;uint pointMask,intMask,sweepEpoch;bool sweepHidden;datetime time[2];double price[2];long integers[6];string text;bool textKnown;color blendInk;double blendOpacity;};
TVStudyPaintState studyPaint[];ulong studyCacheCommands=0,studyCacheSkips=0;
bool studyForceReset=false,studyInSweep=false;uint studySweepEpoch=0;
void StudyTouch(const int index){if(index>=0){studyPaint[index].sweepEpoch=studySweepEpoch;studyPaint[index].sweepHidden=false;}}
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
void StudyResetPrefix(const string studyNamespace)
{
 bool removed=false;for(int i=ArraySize(studyKeys)-1;i>=0;i--)if(StringFind(studyKeys[i],studyNamespace)==0)
 {ObjectDelete(0,studyKeys[i]);ArrayRemove(studyKeys,i,1);ArrayRemove(studyTimes,i,1);ArrayRemove(studyPaint,i,1);removed=true;}
 if(removed)StudyReindex();
}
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
int StudyEnsure(const string key,const datetime a,const ENUM_OBJECT type,const double p0,const datetime b=0,const double p1=0)
{
 StudyNew(key,a);int index=StudyIndex(key);if(index<0)return -1;if(studyPaint[index].created)return index;
 studyCacheCommands++;bool created=type==OBJ_TEXT?ObjectCreate(0,key,type,0,a,p0):ObjectCreate(0,key,type,0,a,p0,b,p1);if(!created)return -1;
 if(type==OBJ_TEXT)StudyNoteForegroundCreate(a,p0);
 studyPaint[index].created=true;studyPaint[index].time[0]=a;studyPaint[index].price[0]=p0;studyPaint[index].pointMask=1;
 if(type!=OBJ_TEXT){studyPaint[index].time[1]=b;studyPaint[index].price[1]=p1;studyPaint[index].pointMask=3;}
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
void StudyPrune(const string studyNamespace,const datetime oldest)
{
 bool removed=false;for(int i=ArraySize(studyKeys)-1;i>=0;i--)if(StringFind(studyKeys[i],studyNamespace)==0 && studyTimes[i]<oldest){ObjectDelete(0,studyKeys[i]);ArrayRemove(studyKeys,i,1);ArrayRemove(studyTimes,i,1);ArrayRemove(studyPaint,i,1);removed=true;}
 if(removed)StudyReindex();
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
bool StudyDeferBadgeVirtual(const string key,const datetime t,const double price,const int role){return false;}
#define StudySignalMessage(t,event,source) (_Symbol+" "+EnumToString((ENUM_TIMEFRAMES)_Period)+" "+TimeToString(t)+" "+(source)+(event))
#ifndef STUDY_TOAST_HOST_SINK
#define STUDY_TOAST_HOST_SINK(m)
#endif
void StudyToast(const string message){STUDY_TOAST_HOST_SINK(message);}
void StudyToastTick(){}
void StudyToastClear(){}

#else
// ---- Live MT5 Virtual-Registry + Viewport-Culled Frame-Throttled Materializer ----
// Strict caps (W52-1):
//  - At most TV_STUDY_MAX_VISIBLE_OBJECTS (132, <= 150 with toasts) materialized TVST_* objects on chart
//  - At most TV_STUDY_MAX_CREATES_PER_FRAME (24, <= 25) ObjectCreate calls per frame
//  - Zero synchronous ChartGetInteger calls from indicator threads (reads lock-free TVST.Vp* globals)
//  - Zero synchronous ObjectCreate calls on frame 0 (OnInit / timeframe switch stays < 80 ms)
#define TV_STUDY_MAX_VISIBLE_OBJECTS   132
#define TV_STUDY_MAX_CREATES_PER_FRAME 24

string studyKeys[];
datetime studyTimes[];
struct TVStudyPaintState
{
 bool created;
 bool desiredVisible;
 ENUM_OBJECT kind;
 int badgeRole;
 uint pointMask,intMask,sweepEpoch;
 bool sweepHidden;
 datetime wantTime[2];
 double wantPrice[2];
 color wantInk;
 int wantFontSize,wantWidth;
 ENUM_ANCHOR_POINT wantAnchor;
 ENUM_LINE_STYLE wantStyle;
 string wantText;
 datetime time[2];
 double price[2];
 long integers[6];
 string text;
 bool textKnown;
 color blendInk;
 double blendOpacity;
};
TVStudyPaintState studyPaint[];
ulong studyCacheCommands=0,studyCacheSkips=0;
bool studyForceReset=false,studyInSweep=false;
uint studySweepEpoch=0;

bool studyRaisePending=false;
int studyRaiseCount=0;
datetime studyRaiseTime=0;
double studyRaisePrice=0.0;
int studyLastPublishedCount=-1;
int studyToastActiveObjects=0;
int studyMaterializedCount=0;

bool studySpecsDirty=true;
bool studyPendingDrain=false;
bool studyFirstCalcDeferred=false;
datetime studyLastVpMin=-1,studyLastVpMax=-1;
int studyTimerMode=0; // 0=1000ms, 1=200ms, 2=35ms
ulong studyFastPollUntilMs=0;

void StudyArmDrainTimer(const int wantMode)
{
 if(MQLInfoInteger(MQL_TESTER) || MQLInfoInteger(MQL_OPTIMIZATION))return;
 if(wantMode==studyTimerMode)return;
 bool ok=false;
 if(wantMode==2)ok=EventSetMillisecondTimer(35);
 else if(wantMode==1)ok=EventSetMillisecondTimer(200);
 else ok=EventSetTimer(1);
 if(ok)studyTimerMode=wantMode;
}

void StudyNoteForegroundCreate(const datetime t,const double p)
{studyRaisePending=true;studyRaiseCount++;studyRaiseTime=t;studyRaisePrice=p;}

bool StudyActiveDragNow()
{
 if(MQLInfoInteger(MQL_TESTER) || MQLInfoInteger(MQL_OPTIMIZATION))return false;
 const string dk="TVST.Drag."+IntegerToString(ChartID());
 return GlobalVariableCheck(dk) && GlobalVariableGet(dk)!=0.0;
}
void StudyPublishLiveCountNow()
{
 const int cur=studyMaterializedCount+studyToastActiveObjects;
 if(cur==studyLastPublishedCount)return;
 studyLastPublishedCount=cur;
 GlobalVariableSet("TVST.ObjCount."+IntegerToString(ChartID()),(double)cur);
}

int StudyIntSlot(const ENUM_OBJECT_PROPERTY_INTEGER property)
{return property==OBJPROP_COLOR?0:(property==OBJPROP_FONTSIZE?1:(property==OBJPROP_ANCHOR?2:(property==OBJPROP_STYLE?3:(property==OBJPROP_TIMEFRAMES?4:(property==OBJPROP_WIDTH?5:-1)))));}

void StudySetInt(const int index,const string key,const ENUM_OBJECT_PROPERTY_INTEGER property,const long value)
{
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

CHashMap<string,int> studyIndexMap;
bool studyIndexHealthy=true;
void StudyReindex()
{studyIndexMap.Clear();studyIndexHealthy=true;for(int i=0;i<ArraySize(studyKeys);i++)if(!studyIndexMap.Add(studyKeys[i],i))studyIndexHealthy=false;}
int StudyIndex(const string key)
{
 if(studyIndexHealthy){int index=-1;return studyIndexMap.TryGetValue(key,index)?index:-1;}
 for(int i=0;i<ArraySize(studyKeys);i++)if(studyKeys[i]==key)return i;
 return -1;
}
int StudyEnsureVirtualSlot(const string key,const datetime t)
{
 int idx=StudyIndex(key);
 if(idx>=0)
 {
  studyTimes[idx]=t;
  return idx;
 }
 const int n=ArraySize(studyKeys);
 ArrayResize(studyKeys,n+1,256);ArrayResize(studyTimes,n+1,256);ArrayResize(studyPaint,n+1,256);
 ZeroMemory(studyPaint[n]);
 studyPaint[n].badgeRole=-1;
 studyKeys[n]=key;studyTimes[n]=t;
 if(studyIndexHealthy && !studyIndexMap.Add(key,n))studyIndexHealthy=false;
 studySpecsDirty=true;
 return n;
}
void StudyTouchVirtual(const int index)
{
 if(index<0)return;
 studyPaint[index].sweepEpoch=studySweepEpoch;
 studyPaint[index].sweepHidden=false;
 if(!studyPaint[index].desiredVisible)
 {
  studyPaint[index].desiredVisible=true;
  studySpecsDirty=true;
 }
}

void StudyDeleteMaterializedSlot(const int index)
{
 if(index<0 || !studyPaint[index].created)return;
 ObjectDelete(0,studyKeys[index]);
 studyCacheCommands++;
 studyPaint[index].created=false;
 studyPaint[index].pointMask=0;
 studyPaint[index].intMask=0;
 studyPaint[index].textKnown=false;
 if(studyMaterializedCount>0)studyMaterializedCount--;
}

void StudyReset()
{
 for(int i=0;i<ArraySize(studyKeys);i++)if(studyPaint[i].created)ObjectDelete(0,studyKeys[i]);
 ArrayResize(studyKeys,0);ArrayResize(studyTimes,0);ArrayResize(studyPaint,0);
 studyIndexMap.Clear();studyIndexHealthy=true;
 studyMaterializedCount=0;studySpecsDirty=true;studyPendingDrain=false;
 StudyPublishLiveCountNow();
}
void StudyResetPrefix(const string studyNamespace)
{
 bool removed=false;
 for(int i=ArraySize(studyKeys)-1;i>=0;i--)
  if(StringFind(studyKeys[i],studyNamespace)==0)
  {
   StudyDeleteMaterializedSlot(i);
   ArrayRemove(studyKeys,i,1);ArrayRemove(studyTimes,i,1);ArrayRemove(studyPaint,i,1);
   removed=true;
  }
 if(removed){StudyReindex();StudyPublishLiveCountNow();}
 studySpecsDirty=true;
}
bool studyOrphansPurged=false;
void StudyBeginSweep(const string studyNamespace)
{
 if(!studyOrphansPurged && ArraySize(studyKeys)==0)
 {
  studyOrphansPurged=true;
  ObjectsDeleteAll(0,"TVST_PAIO_");
  ObjectsDeleteAll(0,"TVST_BC_");
  ObjectsDeleteAll(0,"TVST_SE_");
 }
 if(studyForceReset){StudyResetPrefix(studyNamespace);return;}
 studySweepEpoch++;if(studySweepEpoch==0)studySweepEpoch=1;
 studyInSweep=true;
}
void StudyEndSweep(const string studyNamespace)
{
 if(!studyInSweep)return;
 studyInSweep=false;
 bool removed=false,visChanged=false;
 for(int i=ArraySize(studyKeys)-1;i>=0;i--)
 {
  if(StringFind(studyKeys[i],studyNamespace)!=0)continue;
  if(studyPaint[i].sweepEpoch!=studySweepEpoch)
  {
   StudyDeleteMaterializedSlot(i);
   ArrayRemove(studyKeys,i,1);ArrayRemove(studyTimes,i,1);ArrayRemove(studyPaint,i,1);
   removed=true;
   continue;
  }
  const bool nextVis=!studyPaint[i].sweepHidden;
  if(studyPaint[i].desiredVisible!=nextVis){studyPaint[i].desiredVisible=nextVis;visChanged=true;}
 }
 if(removed){StudyReindex();StudyPublishLiveCountNow();}
 if(removed || visChanged)studySpecsDirty=true;
}

void StudySyncMaterializedObject(const int i);
void StudyNotifyVirtualSpecChanged(const int i)
{
 if(i<0)return;
 if(studyPaint[i].created && !studyInSweep && !StudyActiveDragNow())
  StudySyncMaterializedObject(i);
 else
  studySpecsDirty=true;
}

bool StudyNew(const string key,const datetime t){return false;}
void StudyTouch(const int index){}
void StudyText(const string key,const datetime t,const double price,const string text,const color ink,const int size,const ENUM_ANCHOR_POINT anchor)
{
 const int i=StudyEnsureVirtualSlot(key,t);if(i<0)return;
 const bool wasVis=studyPaint[i].desiredVisible;
 StudyTouchVirtual(i);
 const bool changed=(!wasVis || studyPaint[i].kind!=OBJ_TEXT || studyPaint[i].badgeRole!=-1 ||
                     studyPaint[i].wantTime[0]!=t || studyPaint[i].wantPrice[0]!=price ||
                     studyPaint[i].wantText!=text || studyPaint[i].wantInk!=ink ||
                     studyPaint[i].wantFontSize!=size || studyPaint[i].wantAnchor!=anchor ||
                     studyPaint[i].blendOpacity!=0.0);
 if(!changed)return;
 studyPaint[i].kind=OBJ_TEXT;studyPaint[i].badgeRole=-1;
 studyPaint[i].wantTime[0]=t;studyPaint[i].wantTime[1]=t;
 studyPaint[i].wantPrice[0]=price;studyPaint[i].wantPrice[1]=price;
 studyPaint[i].wantText=text;studyPaint[i].wantInk=ink;
 studyPaint[i].wantFontSize=size;studyPaint[i].wantAnchor=anchor;
 studyPaint[i].blendOpacity=0.0;
 StudyNotifyVirtualSpecChanged(i);
}
void StudyHide(const string key)
{
 const int i=StudyIndex(key);if(i<0)return;
 if(studyInSweep){studyPaint[i].sweepEpoch=studySweepEpoch;studyPaint[i].sweepHidden=true;}
 if(studyPaint[i].desiredVisible){studyPaint[i].desiredVisible=false;studySpecsDirty=true;}
}
void StudyBox(const string key,const datetime a,const datetime b,const double top,const double bottom,const color ink)
{
 const int i=StudyEnsureVirtualSlot(key,a);if(i<0)return;
 const bool wasVis=studyPaint[i].desiredVisible;
 StudyTouchVirtual(i);
 const bool changed=(!wasVis || studyPaint[i].kind!=OBJ_RECTANGLE || studyPaint[i].badgeRole!=-1 ||
                     studyPaint[i].wantTime[0]!=a || studyPaint[i].wantTime[1]!=b ||
                     studyPaint[i].wantPrice[0]!=top || studyPaint[i].wantPrice[1]!=bottom ||
                     studyPaint[i].wantInk!=ink || studyPaint[i].blendOpacity!=0.0);
 if(!changed)return;
 studyPaint[i].kind=OBJ_RECTANGLE;studyPaint[i].badgeRole=-1;
 studyPaint[i].wantTime[0]=a;studyPaint[i].wantTime[1]=b;
 studyPaint[i].wantPrice[0]=top;studyPaint[i].wantPrice[1]=bottom;
 studyPaint[i].wantInk=ink;studyPaint[i].blendOpacity=0.0;
 StudyNotifyVirtualSpecChanged(i);
}
void StudyBoxBlend(const string key,const datetime a,const datetime b,const double top,const double bottom,const color rawInk,const double opacity)
{
 const int i=StudyEnsureVirtualSlot(key,a);if(i<0)return;
 const bool wasVis=studyPaint[i].desiredVisible;
 StudyTouchVirtual(i);
 const color blended=StudyBlend(rawInk,opacity);
 const bool changed=(!wasVis || studyPaint[i].kind!=OBJ_RECTANGLE || studyPaint[i].badgeRole!=-1 ||
                     studyPaint[i].wantTime[0]!=a || studyPaint[i].wantTime[1]!=b ||
                     studyPaint[i].wantPrice[0]!=top || studyPaint[i].wantPrice[1]!=bottom ||
                     studyPaint[i].blendInk!=rawInk || studyPaint[i].blendOpacity!=opacity ||
                     studyPaint[i].wantInk!=blended);
 if(!changed)return;
 studyPaint[i].kind=OBJ_RECTANGLE;studyPaint[i].badgeRole=-1;
 studyPaint[i].wantTime[0]=a;studyPaint[i].wantTime[1]=b;
 studyPaint[i].wantPrice[0]=top;studyPaint[i].wantPrice[1]=bottom;
 studyPaint[i].blendInk=rawInk;studyPaint[i].blendOpacity=opacity;
 studyPaint[i].wantInk=blended;
 StudyNotifyVirtualSpecChanged(i);
}
void StudyLine(const string key,const datetime a,const datetime b,const double price,const color ink,const ENUM_LINE_STYLE style=STYLE_DASH,const int width=1)
{
 if(price==EMPTY_VALUE)return;
 const int i=StudyEnsureVirtualSlot(key,a);if(i<0)return;
 const bool wasVis=studyPaint[i].desiredVisible;
 StudyTouchVirtual(i);
 const bool changed=(!wasVis || studyPaint[i].kind!=OBJ_TREND || studyPaint[i].badgeRole!=-1 ||
                     studyPaint[i].wantTime[0]!=a || studyPaint[i].wantTime[1]!=b ||
                     studyPaint[i].wantPrice[0]!=price || studyPaint[i].wantPrice[1]!=price ||
                     studyPaint[i].wantInk!=ink || studyPaint[i].wantStyle!=style ||
                     studyPaint[i].wantWidth!=width || studyPaint[i].blendOpacity!=0.0);
 if(!changed)return;
 studyPaint[i].kind=OBJ_TREND;studyPaint[i].badgeRole=-1;
 studyPaint[i].wantTime[0]=a;studyPaint[i].wantTime[1]=b;
 studyPaint[i].wantPrice[0]=price;studyPaint[i].wantPrice[1]=price;
 studyPaint[i].wantInk=ink;studyPaint[i].wantStyle=style;studyPaint[i].wantWidth=width;
 studyPaint[i].blendOpacity=0.0;
 StudyNotifyVirtualSpecChanged(i);
}
bool StudyDeferBadgeVirtual(const string key,const datetime t,const double price,const int role)
{
 const int i=StudyEnsureVirtualSlot(key,t);if(i<0)return true;
 const bool wasVis=studyPaint[i].desiredVisible;
 StudyTouchVirtual(i);
 const ENUM_ANCHOR_POINT wantAnc=(role<2?ANCHOR_UPPER:ANCHOR_LOWER);
 const bool changed=(!wasVis || studyPaint[i].kind!=OBJ_BITMAP || studyPaint[i].badgeRole!=role ||
                     studyPaint[i].wantTime[0]!=t || studyPaint[i].wantPrice[0]!=price ||
                     studyPaint[i].wantAnchor!=wantAnc || studyPaint[i].blendOpacity!=0.0);
 if(!changed)return true;
 studyPaint[i].kind=OBJ_BITMAP;studyPaint[i].badgeRole=role;
 studyPaint[i].wantTime[0]=t;studyPaint[i].wantTime[1]=t;
 studyPaint[i].wantPrice[0]=price;studyPaint[i].wantPrice[1]=price;
 studyPaint[i].wantAnchor=wantAnc;
 studyPaint[i].blendOpacity=0.0;
 StudyNotifyVirtualSpecChanged(i);
 return true;
}
void StudyPrune(const string studyNamespace,const datetime oldest)
{
 bool removed=false;
 for(int i=ArraySize(studyKeys)-1;i>=0;i--)
  if(StringFind(studyKeys[i],studyNamespace)==0 && studyTimes[i]<oldest)
  {
   StudyDeleteMaterializedSlot(i);
   ArrayRemove(studyKeys,i,1);ArrayRemove(studyTimes,i,1);ArrayRemove(studyPaint,i,1);
   removed=true;
  }
 if(removed){StudyReindex();StudyPublishLiveCountNow();studySpecsDirty=true;}
}
void StudyRecolorBlendedBoxes()
{
 for(int i=0;i<ArraySize(studyKeys);i++)
  if(studyPaint[i].blendOpacity>0.0)
  {
   studyPaint[i].wantInk=StudyBlend(studyPaint[i].blendInk,studyPaint[i].blendOpacity);
   if(studyPaint[i].created)StudySetInt(i,studyKeys[i],OBJPROP_COLOR,studyPaint[i].wantInk);
  }
}

int StudyModuleBucket(const string key)
{
 if(StringFind(key,"TVST_PAIO_")==0)return 0;
 if(StringFind(key,"TVST_BC_")==0)return 1;
 if(StringFind(key,"TVST_SE_")==0)return 2;
 return 3;
}
void StudyResolveViewportWindow(const string cid,datetime &outMin,datetime &outMax)
{
 const string kPer="TVST.VpPeriod."+cid,kMin="TVST.VpMin."+cid,kMax="TVST.VpMax."+cid;
 const long curSec=MathMax(60,PeriodSeconds(_Period));
 if(GlobalVariableCheck(kPer) && (long)MathRound(GlobalVariableGet(kPer))==curSec &&
    GlobalVariableCheck(kMin) && GlobalVariableCheck(kMax))
 {
  const datetime gmin=(datetime)(long)GlobalVariableGet(kMin);
  const datetime gmax=(datetime)(long)GlobalVariableGet(kMax);
  if(gmax>0 && gmax>=gmin){outMin=gmin;outMax=gmax;return;}
 }
 datetime maxT=0;
 const int n=ArraySize(studyTimes);
 for(int i=n-1;i>=MathMax(0,n-32);i--)if(studyTimes[i]>maxT)maxT=studyTimes[i];
 if(maxT<=0)maxT=TimeCurrent();
 outMax=maxT+(datetime)(curSec*24);
 outMin=maxT-(datetime)(curSec*96);
}
bool StudyCreateMaterializedObject(const int index)
{
 const string key=studyKeys[index];
 const ENUM_OBJECT type=studyPaint[index].kind;
 const datetime a=studyPaint[index].wantTime[0],b=studyPaint[index].wantTime[1];
 const double p0=studyPaint[index].wantPrice[0],p1=studyPaint[index].wantPrice[1];
 if(type==OBJ_BITMAP)
 {
  const int role=studyPaint[index].badgeRole;
  if(!studyBadgeResValid || role<0 || role>3 || studyBadgeResName[role]=="")return false;
  studyCacheCommands++;
  if(!ObjectCreate(0,key,OBJ_BITMAP,0,a,p0))return false;
  StudyNoteForegroundCreate(a,p0);
  ObjectSetString(0,key,OBJPROP_BMPFILE,studyBadgeResName[role]);
  ObjectSetInteger(0,key,OBJPROP_XSIZE,studyBadgeResW[role]);
  ObjectSetInteger(0,key,OBJPROP_YSIZE,studyBadgeResH[role]);
  ObjectSetInteger(0,key,OBJPROP_SELECTABLE,false);
  ObjectSetInteger(0,key,OBJPROP_HIDDEN,true);
  ObjectSetInteger(0,key,OBJPROP_BACK,false);
  const ENUM_ANCHOR_POINT bmpAnc=(role<2?ANCHOR_UPPER:ANCHOR_LOWER);
  ObjectSetInteger(0,key,OBJPROP_ANCHOR,bmpAnc);
  const string hints[]={"H1 · 入场信号","H2 · 入场信号","L1 · 入场信号","L2 · 入场信号"};
  ObjectSetString(0,key,OBJPROP_TOOLTIP,hints[role]);
  studyCacheCommands+=8;
  studyPaint[index].created=true;
  studyPaint[index].time[0]=a;studyPaint[index].price[0]=p0;studyPaint[index].pointMask=1;
  studyPaint[index].integers[2]=bmpAnc;studyPaint[index].integers[4]=OBJ_ALL_PERIODS;
  studyPaint[index].intMask|=(uint)((1<<2)|(1<<4));
  studyMaterializedCount++;
  return true;
 }
 studyCacheCommands++;
 const bool ok=(type==OBJ_TEXT)?ObjectCreate(0,key,type,0,a,p0):ObjectCreate(0,key,type,0,a,p0,b,p1);
 if(!ok)return false;
 if(type==OBJ_TEXT)StudyNoteForegroundCreate(a,p0);
 studyPaint[index].created=true;
 studyPaint[index].time[0]=a;studyPaint[index].price[0]=p0;studyPaint[index].pointMask=1;
 if(type!=OBJ_TEXT){studyPaint[index].time[1]=b;studyPaint[index].price[1]=p1;studyPaint[index].pointMask=3;}
 studyPaint[index].integers[4]=OBJ_ALL_PERIODS;studyPaint[index].intMask|=(uint)(1<<4);
 ObjectSetInteger(0,key,OBJPROP_SELECTABLE,false);
 ObjectSetInteger(0,key,OBJPROP_HIDDEN,true);
 ObjectSetInteger(0,key,OBJPROP_BACK,type!=OBJ_TEXT);
 ObjectSetString(0,key,OBJPROP_TOOLTIP,"\n");
 studyCacheCommands+=4;
 if(type==OBJ_TEXT){ObjectSetString(0,key,OBJPROP_FONT,"Arial");studyCacheCommands++;}
 if(type==OBJ_RECTANGLE){ObjectSetInteger(0,key,OBJPROP_FILL,true);studyCacheCommands++;}
 if(type==OBJ_TREND){ObjectSetInteger(0,key,OBJPROP_RAY_RIGHT,false);studyCacheCommands++;}
 studyMaterializedCount++;
 return true;
}
void StudySyncMaterializedObject(const int i)
{
 if(!studyPaint[i].created)return;
 const string key=studyKeys[i];
 const ENUM_OBJECT type=studyPaint[i].kind;
 StudyMoveCached(i,key,0,studyPaint[i].wantTime[0],studyPaint[i].wantPrice[0]);
 if(type==OBJ_RECTANGLE || type==OBJ_TREND)
  StudyMoveCached(i,key,1,studyPaint[i].wantTime[1],studyPaint[i].wantPrice[1]);
 if(type==OBJ_TEXT)
 {
  StudySetText(i,key,studyPaint[i].wantText);
  StudySetInt(i,key,OBJPROP_COLOR,studyPaint[i].wantInk);
  StudySetInt(i,key,OBJPROP_FONTSIZE,studyPaint[i].wantFontSize);
  StudySetInt(i,key,OBJPROP_ANCHOR,studyPaint[i].wantAnchor);
 }
 else if(type==OBJ_RECTANGLE)
 {
  const color c=(studyPaint[i].blendOpacity>0.0)?StudyBlend(studyPaint[i].blendInk,studyPaint[i].blendOpacity):studyPaint[i].wantInk;
  StudySetInt(i,key,OBJPROP_COLOR,c);
 }
 else if(type==OBJ_TREND)
 {
  StudySetInt(i,key,OBJPROP_COLOR,studyPaint[i].wantInk);
  StudySetInt(i,key,OBJPROP_STYLE,studyPaint[i].wantStyle);
  if(studyPaint[i].wantWidth!=1 || (studyPaint[i].intMask&(1<<5))!=0)
   StudySetInt(i,key,OBJPROP_WIDTH,studyPaint[i].wantWidth);
 }
 StudySetInt(i,key,OBJPROP_TIMEFRAMES,OBJ_ALL_PERIODS);
}

int StudyMaterializeViewportSlice(const bool fromTimer)
{
 const string cid=IntegerToString(ChartID());
 const bool inTester=(MQLInfoInteger(MQL_TESTER)!=0 || MQLInfoInteger(MQL_OPTIMIZATION)!=0);
 if(!inTester && GlobalVariableCheck("TVST.Drag."+cid) && GlobalVariableGet("TVST.Drag."+cid)!=0.0)
 {
  studyFastPollUntilMs=GetTickCount64()+2500;
  StudyArmDrainTimer(1);
  return 0;
 }
 // Defer initial synchronous OnCalculate object creation out of timeframe-switch / OnInit main thread!
 if(!inTester && !fromTimer && !studyFirstCalcDeferred)
 {
  studyFirstCalcDeferred=true;
  studyPendingDrain=true;
  studyFastPollUntilMs=GetTickCount64()+3000;
  StudyArmDrainTimer(2);
  return 0;
 }
 datetime vpMin=0,vpMax=0;
 StudyResolveViewportWindow(cid,vpMin,vpMax);
 const bool vpMoved=(vpMin!=studyLastVpMin || vpMax!=studyLastVpMax);
 if(vpMoved)studyFastPollUntilMs=GetTickCount64()+2500;
 if(!studySpecsDirty && !studyPendingDrain && !vpMoved)
 {
  StudyArmDrainTimer((GetTickCount64()<studyFastPollUntilMs)?1:0);
  return 0;
 }

 const int total=ArraySize(studyKeys);
 bool eligible[],keep[];
 ArrayResize(eligible,total);ArrayResize(keep,total);
 ArrayInitialize(eligible,false);ArrayInitialize(keep,false);
 for(int i=0;i<total;i++)
 {
  if(!studyPaint[i].desiredVisible)continue;
  if(studyPaint[i].kind==OBJ_BITMAP && (!studyBadgeResValid || studyPaint[i].badgeRole<0 || studyPaint[i].badgeRole>3))continue;
  const datetime a=studyPaint[i].wantTime[0];
  const datetime b=(studyPaint[i].kind==OBJ_RECTANGLE || studyPaint[i].kind==OBJ_TREND)?studyPaint[i].wantTime[1]:a;
  const datetime tLo=MathMin(a,b),tHi=MathMax(a,b);
  if(tHi>=vpMin && tLo<=vpMax)eligible[i]=true;
 }
 int modUsed[4]={0,0,0,0};
 const int modQuota[4]={68,32,32,16};
 int selected=0;
 for(int i=total-1;i>=0 && selected<TV_STUDY_MAX_VISIBLE_OBJECTS;i--)
 {
  if(!eligible[i])continue;
  const int mb=StudyModuleBucket(studyKeys[i]);
  if(modUsed[mb]>=modQuota[mb])continue;
  keep[i]=true;modUsed[mb]++;selected++;
 }
 for(int i=total-1;i>=0 && selected<TV_STUDY_MAX_VISIBLE_OBJECTS;i--)
 {
  if(!eligible[i] || keep[i])continue;
  keep[i]=true;selected++;
 }

 int deletedNow=0;
 for(int i=0;i<total;i++)
  if(studyPaint[i].created && !keep[i])
  {StudyDeleteMaterializedSlot(i);deletedNow++;}

 const int createBudget=inTester?TV_STUDY_MAX_VISIBLE_OBJECTS:TV_STUDY_MAX_CREATES_PER_FRAME;
 int createdNow=0;
 bool morePending=false;
 for(int i=total-1;i>=0;i--)
 {
  if(!keep[i])continue;
  if(!studyPaint[i].created)
  {
   if(createdNow>=createBudget){morePending=true;continue;}
   if(!StudyCreateMaterializedObject(i))continue;
   createdNow++;
  }
  StudySyncMaterializedObject(i);
 }
 studySpecsDirty=false;
 studyPendingDrain=morePending;
 studyLastVpMin=vpMin;
 studyLastVpMax=vpMax;
 StudyPublishLiveCountNow();
 StudyArmDrainTimer(morePending?2:((GetTickCount64()<studyFastPollUntilMs)?1:0));
 return createdNow+deletedNow;
}

void StudyPublishObjectCount()
{
 StudyMaterializeViewportSlice(false);
 StudyPublishLiveCountNow();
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

#define STUDY_TOAST_MAX 3
string studyToastText[STUDY_TOAST_MAX];ulong studyToastUntil[STUDY_TOAST_MAX];bool studyToastMade[STUDY_TOAST_MAX];
string StudyToastName(const int i){return "TVST_TOAST_"+IntegerToString(i);}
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
 const color bg=studyChartBg;
 const bool light=0.299*((int)bg&255)+0.587*(((int)bg>>8)&255)+0.114*(((int)bg>>16)&255)>128;
 for(int i=0;i<STUDY_TOAST_MAX;i++)
 {
  const string n=StudyToastName(i),nb=n+"_BAR";
  if(StringLen(studyToastText[i])==0)
  {if(studyToastMade[i]){ObjectDelete(0,n);ObjectDelete(0,nb);studyToastMade[i]=false;}continue;}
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
 const int sliceDelta=StudyMaterializeViewportSlice(true);
 if(sliceDelta>0)
 {
  const int cur=studyMaterializedCount+studyToastActiveObjects;
  if(cur!=studyLastPublishedCount)
  {
   studyLastPublishedCount=cur;
   GlobalVariableSet("TVST.ObjCount."+IntegerToString(ChartID()),(double)cur);
  }
  if(!studyPendingDrain)ChartRedraw();
 }
}
void StudyToastClear(){for(int i=0;i<STUDY_TOAST_MAX;i++){studyToastText[i]="";if(studyToastMade[i]){ObjectDelete(0,StudyToastName(i));ObjectDelete(0,StudyToastName(i)+"_BAR");}studyToastMade[i]=false;}studyToastActiveObjects=0;}
#endif
#endif
