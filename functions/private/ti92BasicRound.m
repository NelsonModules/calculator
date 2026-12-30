%=============================================================================
function output = ti92BasicRound(value, varargin)
  if nargin < 1 || nargin > 2 || numel(varargin) > 1
    error('calculator:Ti:numberArgumentsRoundRequiresValueOptional', 'round requires a value and optional digits.');
  end
  value = ti92BasicNumericValue(value, 'round');
  if isempty(varargin)
    output = ti92RoundSignificant(value, 12);
    return
  end
  digits = varargin{1};
  if ~isnumeric(digits) || ~isscalar(digits) || ~isfinite(digits) || ...
      digits ~= fix(digits) || digits < 0 || digits > 12
    error('calculator:Ti:numberDigits', 'digits must be an integer from 0 through 12.');
  end
  factor = 10 ^ double(digits);
  output = ti92RoundComplex(value * factor) / factor;
end

function output = ti92RoundSignificant(value, digits)
  output = value;
  for k = 1:numel(value)
    if value(k) == 0 || ~isfinite(value(k))
      continue
    end
    if isreal(value(k))
      places = digits - 1 - floor(log10(abs(value(k))));
      factor = 10 ^ places;
      output(k) = round(value(k) * factor) / factor;
    else
      output(k) = ti92RoundSignificant(real(value(k)), digits) + ...
      1i * ti92RoundSignificant(imag(value(k)), digits);
    end
  end
end

function output = ti92RoundComplex(value)
  output = round(real(value)) + 1i * round(imag(value));
  if isreal(value)
    output = real(output);
  end
end
%=============================================================================
