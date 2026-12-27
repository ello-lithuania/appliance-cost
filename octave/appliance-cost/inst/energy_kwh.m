## -*- texinfo -*-
## @deftypefn {} {@var{kwh} =} energy_kwh (@var{watts}, @var{hours})
## @deftypefnx {} {@var{kwh} =} energy_kwh (@var{watts}, @var{hours}, @var{duty})
## @deftypefnx {} {@var{kwh} =} energy_kwh (@var{watts}, @var{hours}, @var{duty}, @var{quantity})
## Energy an appliance uses in a day, in kWh.
##
## @var{duty} is the share of the @var{hours} during which the appliance really
## draws its rated power, in percent.
##
## @example
## @group
## energy_kwh (1500, 2)
##     @result{} 3
## @end group
## @end example
## @end deftypefn

function kwh = energy_kwh (watts, hours, duty = 100, quantity = 1)

  if (nargin < 2)
    print_usage ();
  endif
  check_num (watts, "watts", 0, Inf, false);
  check_num (hours, "hours", 0, 24, false);
  check_num (duty, "duty", 0, 100, false);
  check_num (quantity, "quantity", 0, Inf, false);
  kwh = watts .* hours .* duty / 100 .* quantity / 1000;

endfunction

%!assert (energy_kwh (1500, 2), 3, 1e-12)
%!assert (energy_kwh (100, 24, 40, 2), 1.92, 1e-12)
%!error <hours is out of range> energy_kwh (100, 25)
