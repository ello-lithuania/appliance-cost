## -*- texinfo -*-
## @deftypefn {} {@var{cost} =} running_cost (@var{kwh_per_day}, @var{price})
## @deftypefnx {} {@var{cost} =} running_cost (@var{kwh_per_day}, @var{price}, @var{days_per_week})
## Energy and money by period.
##
## The result is a struct with the fields @code{day}, @code{week}, @code{month} and
## @code{year}.  Each holds two numbers: kWh and cost.  A day is a day of use, a
## month is one twelfth of a year of 365 days.
##
## @example
## @group
## c = running_cost (3, 0.25);
## c.year
##     @result{} 1095.00    273.75
## @end group
## @end example
## @end deftypefn

function cost = running_cost (kwh_per_day, price, days_per_week = 7)

  if (nargin < 2)
    print_usage ();
  endif
  check_num (kwh_per_day, "kwh_per_day", 0, Inf, false);
  check_num (price, "price", 0, Inf, false);
  check_num (days_per_week, "days_per_week", 0, 7, false);
  if (! (isscalar (kwh_per_day) && isscalar (price) && isscalar (days_per_week)))
    error ("running_cost: give one number for each argument");
  endif

  year = kwh_per_day * days_per_week / 7 * 365;
  cost.day = kwh_per_day * [1, price];
  cost.week = kwh_per_day * days_per_week * [1, price];
  cost.month = year / 12 * [1, price];
  cost.year = year * [1, price];

endfunction

%!test
%! c = running_cost (3, 0.25);
%! assert (c.day, [3, 0.75], 1e-9);
%! assert (c.week, [21, 5.25], 1e-9);
%! assert (c.month, [91.25, 22.8125], 1e-9);
%! assert (c.year, [1095, 273.75], 1e-9);
%!assert (running_cost (1, 1, 3.5).year(1), 182.5, 1e-9)
%!error <one number for each> running_cost ([1 2], 1)
