## -*- texinfo -*-
## @deftypefn {} {@var{years} =} payback_years (@var{extra_price}, @var{yearly_saving})
## Years until a more efficient model pays for itself.
##
## @var{extra_price} is how much more it costs, @var{yearly_saving} the money it
## saves in a year.  The result is @code{Inf} when nothing is saved.
##
## @example
## @group
## payback_years (120, 40)
##     @result{} 3
## @end group
## @end example
## @end deftypefn

function years = payback_years (extra_price, yearly_saving)

  if (nargin < 2)
    print_usage ();
  endif
  check_num (extra_price, "extra_price", 0, Inf, true);
  check_num (yearly_saving, "yearly_saving", -Inf, Inf, false);
  years = extra_price ./ max (yearly_saving, 0);

endfunction

%!assert (payback_years (120, 40), 3, 1e-12)
%!assert (payback_years (120, [0 -5 60]), [Inf Inf 2], 1e-12)
