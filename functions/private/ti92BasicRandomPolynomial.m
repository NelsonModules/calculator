%=============================================================================
function output = ti92BasicRandomPolynomial(variable, order)
  if nargin ~= 2
    error('calculator:Ti:numberArgumentsRandpolyRequiresVariableOrder', 'randPoly requires a variable and order.');
  end
  variable = char(variable);
  if ~isvarname(variable) || ~isnumeric(order) || ~isscalar(order) || ...
      ~isfinite(order) || order ~= fix(order) || order < 0 || order > 99
    error('calculator:Ti:randomPolynomial', 'randPoly requires a variable name and an order from 0 through 99.');
  end
  coefficients = floor(19 * rand(1, double(order) + 1)) - 9;
  while coefficients(1) == 0
    coefficients(1) = floor(19 * rand()) - 9;
  end
  terms = {};
  for k = 1:numel(coefficients)
    coefficient = coefficients(k);
    power = double(order) - k + 1;
    if coefficient == 0
      continue
    end
    term = num2str(coefficient);
    if power > 0
      term = [term, '*', variable];
      if power > 1
        term = [term, '^', num2str(power)];
      end
    end
    terms{end + 1} = term;
  end
  output = string(strrep(strjoin(terms, '+'), '+-', '-'));
end
%=============================================================================
