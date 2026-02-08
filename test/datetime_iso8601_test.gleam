import datetime_iso8601.{
  CalendarDate, Friday, Monday, Offset, Saturday, Sunday, Thursday, TimeHour,
  TimeMinute, TimeSecond, Tuesday, Utc, Wednesday, WeekDate, YearWeek,
}
import gleam/option.{None, Some}
import gleam/time/calendar.{
  April, August, December, February, January, July, June, March, May, November,
  October, September,
}
import gleeunit

pub fn main() -> Nil {
  gleeunit.main()
}

pub fn parse_calendar_date_extended_test() {
  assert datetime_iso8601.parse("2024-03-15")
    == Ok(CalendarDate(2024, March, 15, None))
}

pub fn parse_calendar_date_extended_january_test() {
  assert datetime_iso8601.parse("2024-01-01")
    == Ok(CalendarDate(2024, January, 1, None))
}

pub fn parse_calendar_date_extended_december_test() {
  assert datetime_iso8601.parse("2024-12-31")
    == Ok(CalendarDate(2024, December, 31, None))
}

pub fn parse_calendar_date_extended_leap_day_test() {
  assert datetime_iso8601.parse("2024-02-29")
    == Ok(CalendarDate(2024, February, 29, None))
}

pub fn parse_calendar_date_basic_test() {
  assert datetime_iso8601.parse("20240315")
    == Ok(CalendarDate(2024, March, 15, None))
}

pub fn parse_calendar_date_basic_january_test() {
  assert datetime_iso8601.parse("20240101")
    == Ok(CalendarDate(2024, January, 1, None))
}

pub fn parse_calendar_month_date_test() {
  assert datetime_iso8601.parse("2024-03")
    == Ok(datetime_iso8601.CalendarMonthDate(2024, March))
}

pub fn parse_calendar_month_date_january_test() {
  assert datetime_iso8601.parse("2024-01")
    == Ok(datetime_iso8601.CalendarMonthDate(2024, January))
}

pub fn parse_calendar_month_date_december_test() {
  assert datetime_iso8601.parse("2024-12")
    == Ok(datetime_iso8601.CalendarMonthDate(2024, December))
}

pub fn parse_calendar_year_date_test() {
  assert datetime_iso8601.parse("2024")
    == Ok(datetime_iso8601.CalendarYearDate(2024))
}

pub fn parse_calendar_year_date_year_zero_test() {
  assert datetime_iso8601.parse("0000")
    == Ok(datetime_iso8601.CalendarYearDate(0))
}

pub fn parse_calendar_year_date_far_future_test() {
  assert datetime_iso8601.parse("9999")
    == Ok(datetime_iso8601.CalendarYearDate(9999))
}

pub fn parse_ordinal_date_extended_test() {
  assert datetime_iso8601.parse("2024-075")
    == Ok(datetime_iso8601.OrdinalDate(2024, 75, None))
}

pub fn parse_ordinal_date_extended_first_day_test() {
  assert datetime_iso8601.parse("2024-001")
    == Ok(datetime_iso8601.OrdinalDate(2024, 1, None))
}

pub fn parse_ordinal_date_extended_last_day_test() {
  assert datetime_iso8601.parse("2024-366")
    == Ok(datetime_iso8601.OrdinalDate(2024, 366, None))
}

pub fn parse_ordinal_date_basic_test() {
  assert datetime_iso8601.parse("2024075")
    == Ok(datetime_iso8601.OrdinalDate(2024, 75, None))
}

pub fn parse_ordinal_date_basic_first_day_test() {
  assert datetime_iso8601.parse("2024001")
    == Ok(datetime_iso8601.OrdinalDate(2024, 1, None))
}

pub fn parse_week_date_extended_test() {
  assert datetime_iso8601.parse("2024-W11-5")
    == Ok(WeekDate(2024, 11, Friday, None))
}

pub fn parse_week_date_extended_monday_test() {
  assert datetime_iso8601.parse("2024-W01-1")
    == Ok(WeekDate(2024, 1, Monday, None))
}

pub fn parse_week_date_extended_sunday_test() {
  assert datetime_iso8601.parse("2024-W52-7")
    == Ok(WeekDate(2024, 52, Sunday, None))
}

pub fn parse_week_date_extended_tuesday_test() {
  assert datetime_iso8601.parse("2024-W10-2")
    == Ok(WeekDate(2024, 10, Tuesday, None))
}

pub fn parse_week_date_extended_wednesday_test() {
  assert datetime_iso8601.parse("2024-W10-3")
    == Ok(WeekDate(2024, 10, Wednesday, None))
}

pub fn parse_week_date_extended_thursday_test() {
  assert datetime_iso8601.parse("2024-W10-4")
    == Ok(WeekDate(2024, 10, Thursday, None))
}

pub fn parse_week_date_extended_friday_test() {
  assert datetime_iso8601.parse("2024-W10-5")
    == Ok(WeekDate(2024, 10, Friday, None))
}

pub fn parse_week_date_extended_saturday_test() {
  assert datetime_iso8601.parse("2024-W10-6")
    == Ok(WeekDate(2024, 10, Saturday, None))
}

pub fn parse_week_date_basic_test() {
  assert datetime_iso8601.parse("2024W115")
    == Ok(WeekDate(2024, 11, Friday, None))
}

pub fn parse_week_date_basic_monday_test() {
  assert datetime_iso8601.parse("2024W011")
    == Ok(WeekDate(2024, 1, Monday, None))
}

pub fn parse_year_week_extended_test() {
  assert datetime_iso8601.parse("2024-W11") == Ok(YearWeek(2024, 11))
}

pub fn parse_year_week_extended_first_week_test() {
  assert datetime_iso8601.parse("2024-W01") == Ok(YearWeek(2024, 1))
}

pub fn parse_year_week_extended_week_53_test() {
  assert datetime_iso8601.parse("2020-W53") == Ok(YearWeek(2020, 53))
}

pub fn parse_year_week_basic_test() {
  assert datetime_iso8601.parse("2024W11") == Ok(YearWeek(2024, 11))
}

pub fn parse_year_week_basic_first_week_test() {
  assert datetime_iso8601.parse("2024W01") == Ok(YearWeek(2024, 1))
}

pub fn parse_calendar_datetime_second_naive_test() {
  let time = TimeSecond(14, 30, 0, None, None)
  assert datetime_iso8601.parse("2024-03-15T14:30:00")
    == Ok(CalendarDate(2024, March, 15, Some(time)))
}

pub fn parse_calendar_datetime_second_utc_test() {
  let time = TimeSecond(14, 30, 0, None, Some(Utc))
  assert datetime_iso8601.parse("2024-03-15T14:30:00Z")
    == Ok(CalendarDate(2024, March, 15, Some(time)))
}

pub fn parse_calendar_datetime_second_positive_offset_test() {
  let time = TimeSecond(14, 30, 0, None, Some(Offset(5, 30)))
  assert datetime_iso8601.parse("2024-03-15T14:30:00+05:30")
    == Ok(CalendarDate(2024, March, 15, Some(time)))
}

pub fn parse_calendar_datetime_second_negative_offset_test() {
  let time = TimeSecond(14, 30, 0, None, Some(Offset(-8, 0)))
  assert datetime_iso8601.parse("2024-03-15T14:30:00-08:00")
    == Ok(CalendarDate(2024, March, 15, Some(time)))
}

pub fn parse_calendar_datetime_second_fractional_test() {
  let time = TimeSecond(14, 30, 0, Some(123_456_789), Some(Utc))
  assert datetime_iso8601.parse("2024-03-15T14:30:00.123456789Z")
    == Ok(CalendarDate(2024, March, 15, Some(time)))
}

pub fn parse_calendar_datetime_second_fractional_short_test() {
  let time = TimeSecond(14, 30, 0, Some(500_000_000), Some(Utc))
  assert datetime_iso8601.parse("2024-03-15T14:30:00.5Z")
    == Ok(CalendarDate(2024, March, 15, Some(time)))
}

pub fn parse_calendar_datetime_basic_test() {
  let time = TimeSecond(14, 30, 0, None, Some(Utc))
  assert datetime_iso8601.parse("20240315T143000Z")
    == Ok(CalendarDate(2024, March, 15, Some(time)))
}

pub fn parse_calendar_datetime_basic_naive_test() {
  let time = TimeSecond(14, 30, 0, None, None)
  assert datetime_iso8601.parse("20240315T143000")
    == Ok(CalendarDate(2024, March, 15, Some(time)))
}

pub fn parse_calendar_datetime_minute_naive_test() {
  let time = TimeMinute(14, 30, None, None)
  assert datetime_iso8601.parse("2024-03-15T14:30")
    == Ok(CalendarDate(2024, March, 15, Some(time)))
}

pub fn parse_calendar_datetime_minute_utc_test() {
  let time = TimeMinute(14, 30, None, Some(Utc))
  assert datetime_iso8601.parse("2024-03-15T14:30Z")
    == Ok(CalendarDate(2024, March, 15, Some(time)))
}

pub fn parse_calendar_datetime_minute_fractional_test() {
  let time = TimeMinute(14, 30, Some(500_000_000), Some(Utc))
  assert datetime_iso8601.parse("2024-03-15T14:30.5Z")
    == Ok(CalendarDate(2024, March, 15, Some(time)))
}

pub fn parse_calendar_datetime_hour_naive_test() {
  assert datetime_iso8601.parse("2024-03-15T14")
    == Ok(CalendarDate(2024, March, 15, Some(TimeHour(14, None, None))))
}

pub fn parse_calendar_datetime_hour_utc_test() {
  let time = TimeHour(14, None, Some(Utc))
  assert datetime_iso8601.parse("2024-03-15T14Z")
    == Ok(CalendarDate(2024, March, 15, Some(time)))
}

pub fn parse_calendar_datetime_hour_fractional_test() {
  let time = TimeHour(14, Some(500_000_000), Some(Utc))
  assert datetime_iso8601.parse("2024-03-15T14.5Z")
    == Ok(CalendarDate(2024, March, 15, Some(time)))
}

pub fn parse_ordinal_datetime_second_utc_test() {
  let time = TimeSecond(14, 30, 0, None, Some(Utc))
  assert datetime_iso8601.parse("2024-075T14:30:00Z")
    == Ok(datetime_iso8601.OrdinalDate(2024, 75, Some(time)))
}

pub fn parse_ordinal_datetime_basic_test() {
  let time = TimeSecond(14, 30, 0, None, Some(Utc))
  assert datetime_iso8601.parse("2024075T143000Z")
    == Ok(datetime_iso8601.OrdinalDate(2024, 75, Some(time)))
}

pub fn parse_week_datetime_second_utc_test() {
  let time = TimeSecond(14, 30, 0, None, Some(Utc))
  assert datetime_iso8601.parse("2024-W11-5T14:30:00Z")
    == Ok(WeekDate(2024, 11, Friday, Some(time)))
}

pub fn parse_week_datetime_basic_test() {
  let time = TimeSecond(14, 30, 0, None, Some(Utc))
  assert datetime_iso8601.parse("2024W115T143000Z")
    == Ok(WeekDate(2024, 11, Friday, Some(time)))
}

pub fn parse_midnight_start_of_day_test() {
  let time = TimeSecond(0, 0, 0, None, Some(Utc))
  assert datetime_iso8601.parse("2024-03-15T00:00:00Z")
    == Ok(CalendarDate(2024, March, 15, Some(time)))
}

pub fn parse_midnight_end_of_day_test() {
  let time = TimeSecond(24, 0, 0, None, Some(Utc))
  assert datetime_iso8601.parse("2024-03-15T24:00:00Z")
    == Ok(CalendarDate(2024, March, 15, Some(time)))
}

pub fn parse_timezone_offset_basic_test() {
  let time = TimeSecond(14, 30, 0, None, Some(Offset(5, 30)))
  assert datetime_iso8601.parse("2024-03-15T14:30:00+0530")
    == Ok(CalendarDate(2024, March, 15, Some(time)))
}

pub fn parse_timezone_offset_hour_only_test() {
  let time = TimeSecond(14, 30, 0, None, Some(Offset(5, 0)))
  assert datetime_iso8601.parse("2024-03-15T14:30:00+05")
    == Ok(CalendarDate(2024, March, 15, Some(time)))
}

pub fn parse_timezone_zero_offset_test() {
  let time = TimeSecond(14, 30, 0, None, Some(Offset(0, 0)))
  assert datetime_iso8601.parse("2024-03-15T14:30:00+00:00")
    == Ok(CalendarDate(2024, March, 15, Some(time)))
}

pub fn parse_invalid_empty_test() {
  assert datetime_iso8601.parse("") == Error(Nil)
}

pub fn parse_invalid_garbage_test() {
  assert datetime_iso8601.parse("not a date") == Error(Nil)
}

pub fn parse_invalid_month_13_test() {
  assert datetime_iso8601.parse("2024-13-01") == Error(Nil)
}

pub fn parse_invalid_month_00_test() {
  assert datetime_iso8601.parse("2024-00-01") == Error(Nil)
}

pub fn parse_invalid_day_32_test() {
  assert datetime_iso8601.parse("2024-01-32") == Error(Nil)
}

pub fn parse_invalid_day_00_test() {
  assert datetime_iso8601.parse("2024-01-00") == Error(Nil)
}

pub fn parse_invalid_ordinal_day_367_test() {
  assert datetime_iso8601.parse("2024-367") == Error(Nil)
}

pub fn parse_invalid_ordinal_day_366_non_leap_year_test() {
  assert datetime_iso8601.parse("2023-366") == Error(Nil)
}

pub fn parse_invalid_ordinal_day_000_test() {
  assert datetime_iso8601.parse("2024-000") == Error(Nil)
}

pub fn parse_invalid_week_00_test() {
  assert datetime_iso8601.parse("2024-W00-1") == Error(Nil)
}

pub fn parse_invalid_week_54_test() {
  assert datetime_iso8601.parse("2024-W54-1") == Error(Nil)
}

pub fn parse_invalid_week_53_on_52_week_year_test() {
  // 2024 only has 52 weeks
  assert datetime_iso8601.parse("2024-W53-1") == Error(Nil)
}

pub fn parse_invalid_weekday_0_test() {
  assert datetime_iso8601.parse("2024-W11-0") == Error(Nil)
}

pub fn parse_invalid_weekday_8_test() {
  assert datetime_iso8601.parse("2024-W11-8") == Error(Nil)
}

pub fn parse_invalid_hour_25_test() {
  assert datetime_iso8601.parse("2024-03-15T25:00:00") == Error(Nil)
}

pub fn parse_invalid_hour_24_nonzero_minute_test() {
  assert datetime_iso8601.parse("2024-03-15T24:01:00") == Error(Nil)
}

pub fn parse_invalid_hour_24_nonzero_second_test() {
  assert datetime_iso8601.parse("2024-03-15T24:00:01") == Error(Nil)
}

pub fn parse_invalid_hour_24_fractional_test() {
  assert datetime_iso8601.parse("2024-03-15T24:00:00.1") == Error(Nil)
}

pub fn parse_invalid_minute_60_test() {
  assert datetime_iso8601.parse("2024-03-15T14:60:00") == Error(Nil)
}

pub fn parse_invalid_second_60_test() {
  assert datetime_iso8601.parse("2024-03-15T14:30:60") == Error(Nil)
}

pub fn parse_invalid_february_30_test() {
  assert datetime_iso8601.parse("2024-02-30") == Error(Nil)
}

pub fn parse_invalid_leap_day_non_leap_year_test() {
  assert datetime_iso8601.parse("2023-02-29") == Error(Nil)
}

pub fn parse_invalid_april_31_test() {
  assert datetime_iso8601.parse("2024-04-31") == Error(Nil)
}

pub fn parse_january_test() {
  assert datetime_iso8601.parse("2024-01-15")
    == Ok(CalendarDate(2024, January, 15, None))
}

pub fn parse_february_test() {
  assert datetime_iso8601.parse("2024-02-15")
    == Ok(CalendarDate(2024, February, 15, None))
}

pub fn parse_march_test() {
  assert datetime_iso8601.parse("2024-03-15")
    == Ok(CalendarDate(2024, March, 15, None))
}

pub fn parse_april_test() {
  assert datetime_iso8601.parse("2024-04-15")
    == Ok(CalendarDate(2024, April, 15, None))
}

pub fn parse_may_test() {
  assert datetime_iso8601.parse("2024-05-15")
    == Ok(CalendarDate(2024, May, 15, None))
}

pub fn parse_june_test() {
  assert datetime_iso8601.parse("2024-06-15")
    == Ok(CalendarDate(2024, June, 15, None))
}

pub fn parse_july_test() {
  assert datetime_iso8601.parse("2024-07-15")
    == Ok(CalendarDate(2024, July, 15, None))
}

pub fn parse_august_test() {
  assert datetime_iso8601.parse("2024-08-15")
    == Ok(CalendarDate(2024, August, 15, None))
}

pub fn parse_september_test() {
  assert datetime_iso8601.parse("2024-09-15")
    == Ok(CalendarDate(2024, September, 15, None))
}

pub fn parse_october_test() {
  assert datetime_iso8601.parse("2024-10-15")
    == Ok(CalendarDate(2024, October, 15, None))
}

pub fn parse_november_test() {
  assert datetime_iso8601.parse("2024-11-15")
    == Ok(CalendarDate(2024, November, 15, None))
}

pub fn parse_december_test() {
  assert datetime_iso8601.parse("2024-12-15")
    == Ok(CalendarDate(2024, December, 15, None))
}

pub fn parse_lowercase_t_separator_test() {
  let time = TimeSecond(14, 30, 0, None, Some(Utc))
  assert datetime_iso8601.parse("2024-03-15t14:30:00Z")
    == Ok(CalendarDate(2024, March, 15, Some(time)))
}

pub fn parse_space_separator_test() {
  let time = TimeSecond(14, 30, 0, None, Some(Utc))
  assert datetime_iso8601.parse("2024-03-15 14:30:00Z")
    == Ok(CalendarDate(2024, March, 15, Some(time)))
}
