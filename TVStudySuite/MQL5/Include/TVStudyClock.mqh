#ifndef TV_STUDY_CLOCK_MQH
#define TV_STUDY_CLOCK_MQH
// IC server follows UTC+2 winter / UTC+3 US DST. Explicit configurable contract.
// Effective Sunday 2026-12-06 21:00:00 EST (2026-12-07 02:00:00 UTC), Nasdaq / NYSE Arca / Cboe EDGX run 23/5 trading:
// Overnight 21:00-04:00 ET, Pre-Market 04:00-09:30 ET, RTH Core 09:30-16:00 ET, After-Hours 16:00-20:00 ET,
// Mon-Thu 20:00-21:00 ET 1h clearing break, Fri 20:00 ET weekend close.
#define TV_US_23X5_CUTOVER_UTC ((datetime)1796608800)
datetime StudyNthSunday(const int year,const int month,const int nth,const int hour)
{MqlDateTime d;ZeroMemory(d);d.year=year;d.mon=month;d.day=1;d.hour=hour;datetime t=StructToTime(d);TimeToStruct(t,d);return t+((7-d.day_of_week)%7+7*(nth-1))*86400;}
bool StudyUSDST(const datetime utc)
{MqlDateTime d;TimeToStruct(utc,d);return utc>=StudyNthSunday(d.year,3,2,7) && utc<StudyNthSunday(d.year,11,1,6);}
datetime StudyServerUTC(const datetime server,const int winterMinutes,const bool dst)
{datetime utc=server-winterMinutes*60;return utc-(dst && StudyUSDST(utc)?3600:0);}
datetime StudyToUSEastern(const datetime utc)
{return utc+(StudyUSDST(utc)?-4:-5)*3600;}
bool StudyInSession(const datetime utc,const bool futures)
{
 datetime local=StudyToUSEastern(utc)-(futures?3600:0);
 MqlDateTime d;TimeToStruct(local,d);
 int minute=d.hour*60+d.min;
 return minute>=(futures?510:570) && minute<(futures?915:960);
}
// 0=Closed/Clearing, 1=Overnight(21:00-04:00 ET), 2=Pre-Market(04:00-09:30 ET), 3=RTH(09:30-16:00 ET), 4=After-Hours(16:00-20:00 ET)
int StudyUS23x5Phase(const datetime utc)
{
 MqlDateTime d;TimeToStruct(StudyToUSEastern(utc),d);
 const int m=d.hour*60+d.min;
 if(utc<TV_US_23X5_CUTOVER_UTC)
 {
  if(d.day_of_week<1 || d.day_of_week>5)return 0;
  return m>=240 && m<570?2:(m>=570 && m<960?3:(m>=960 && m<1200?4:0));
 }
 if(d.day_of_week==6)return 0;
 if(d.day_of_week==0)return m>=1260?1:0;
 if(d.day_of_week==5)return m<240?1:(m<570?2:(m<960?3:(m<1200?4:0)));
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
