#ifndef TV_STUDY_CLOCK_MQH
#define TV_STUDY_CLOCK_MQH
// IC server follows UTC+2 winter / UTC+3 US DST. Explicit configurable contract.
// Effective Sunday 2026-12-06 21:00:00 EST (2026-12-07 02:00:00 UTC), Nasdaq / NYSE Arca / Cboe EDGX run 23/5 trading:
// Overnight 21:00-04:00 ET, Pre-Market 04:00-09:30 ET, RTH Core 09:30-16:00 ET, After-Hours 16:00-20:00 ET,
// Mon-Thu 20:00-21:00 ET 1h clearing break, Fri 20:00 ET weekend close.
#define TV_US_23X5_CUTOVER_UTC ((datetime)1796608800)
datetime StudyNthSunday(const int year,const int month,const int nth,const int hour)
{MqlDateTime d;ZeroMemory(d);d.year=year;d.mon=month;d.day=1;d.hour=hour;datetime t=StructToTime(d);TimeToStruct(t,d);return t+((7-d.day_of_week)%7+7*(nth-1))*86400;}
datetime StudyYearStartUtc(const int year)
{MqlDateTime d;ZeroMemory(d);d.year=year;d.mon=1;d.day=1;return StructToTime(d);}
int g_studyDstCachedYear=-1;
datetime g_studyDstYearStart=0,g_studyDstYearEnd=0,g_studyDstBegin=0,g_studyDstFinish=0;
bool StudyUSDST(const datetime utc)
{
 if(g_studyDstCachedYear>0 && utc>=g_studyDstYearStart && utc<g_studyDstYearEnd)
  return utc>=g_studyDstBegin && utc<g_studyDstFinish;
 MqlDateTime d;TimeToStruct(utc,d);
 g_studyDstCachedYear=d.year;
 g_studyDstYearStart=StudyYearStartUtc(d.year);
 g_studyDstYearEnd=StudyYearStartUtc(d.year+1);
 g_studyDstBegin=StudyNthSunday(d.year,3,2,7);
 g_studyDstFinish=StudyNthSunday(d.year,11,1,6);
 return utc>=g_studyDstBegin && utc<g_studyDstFinish;
}
bool g_studySrvMemoValid=false,g_studySrvMemoDst=false;
datetime g_studySrvMemoIn=0,g_studySrvMemoOut=0;int g_studySrvMemoWin=0;
datetime StudyServerUTC(const datetime server,const int winterMinutes,const bool dst)
{
 if(g_studySrvMemoValid && server==g_studySrvMemoIn && winterMinutes==g_studySrvMemoWin && dst==g_studySrvMemoDst)
  return g_studySrvMemoOut;
 datetime utc=server-winterMinutes*60;
 datetime out=utc-(dst && StudyUSDST(utc)?3600:0);
 g_studySrvMemoValid=true;g_studySrvMemoIn=server;g_studySrvMemoWin=winterMinutes;g_studySrvMemoDst=dst;g_studySrvMemoOut=out;
 return out;
}
datetime StudyToUSEastern(const datetime utc)
{return utc+(StudyUSDST(utc)?-4:-5)*3600;}
bool StudyInSession(const datetime utc,const bool futures)
{
 datetime local=StudyToUSEastern(utc)-(futures?3600:0);
 int minute=0;
 if((long)local>=0)minute=(int)(((long)local%86400)/60);
 else{MqlDateTime d;TimeToStruct(local,d);minute=d.hour*60+d.min;}
 return minute>=(futures?510:570) && minute<(futures?915:960);
}
// 0=Closed/Clearing, 1=Overnight(21:00-04:00 ET), 2=Pre-Market(04:00-09:30 ET), 3=RTH(09:30-16:00 ET), 4=After-Hours(16:00-20:00 ET)
int StudyUS23x5Phase(const datetime utc)
{
 const datetime et=StudyToUSEastern(utc);
 int dow=0,m=0;
 if((long)et>=0){dow=(int)((((long)et/86400)+4)%7);m=(int)(((long)et%86400)/60);}
 else{MqlDateTime d;TimeToStruct(et,d);dow=d.day_of_week;m=d.hour*60+d.min;}
 if(utc<TV_US_23X5_CUTOVER_UTC)
 {
  if(dow<1 || dow>5)return 0;
  return m>=240 && m<570?2:(m>=570 && m<960?3:(m>=960 && m<1200?4:0));
 }
 if(dow==6)return 0;
 if(dow==0)return m>=1260?1:0;
 if(dow==5)return m<240?1:(m<570?2:(m<960?3:(m<1200?4:0)));
 return (m<240 || m>=1260)?1:(m<570?2:(m<960?3:(m<1200?4:0)));
}
bool StudyInUS23x5(const datetime utc){return StudyUS23x5Phase(utc)!=0;}
int StudyRthDayKey(const datetime utc,const bool futures){return (int)((StudyToUSEastern(utc)-(futures?3600:0))/86400);}
int StudyExchangeTradingDayKey(const datetime utc,const bool futures)
{
 const datetime et=StudyToUSEastern(utc);
 if(futures)return (int)((et+6*3600)/86400);
 if(utc>=TV_US_23X5_CUTOVER_UTC)return (int)((et+3*3600)/86400);
 return (int)(et/86400);
}
#endif
