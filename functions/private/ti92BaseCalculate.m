%=============================================================================
function [ok, text, value] = ti92BaseCalculate(a, b, command, bits)
  if nargin < 4
    bits = 32;
  end
  value = [];
  try
    if ~isscalar(a) || ~isfinite(a) || a ~= fix(a) || a < 0
      error('calculator:Ti:invalidIntegerNonnegativeInteger', 'A must be a nonnegative integer.');
    end
    if ~any(bits == [8 16 32]) || a >= 2 ^ bits
      error('calculator:Ti:wordSize', 'A does not fit the selected word size.');
    end
    if strcmp(command, 'convert')
      value = a;
    elseif strcmp(command, 'not')
      value = (2 ^ bits - 1) - a;
    else
      if ~isscalar(b) || ~isfinite(b) || b ~= fix(b) || b < 0
        error('calculator:Ti:invalidIntegerBNonnegativeInteger', 'B must be a nonnegative integer.');
      end
      if any(strcmp(command, {'shiftleft', 'shiftright'}))
        if b > bits
          error('calculator:Ti:shiftSize', 'Shift count exceeds the selected word size.');
        end
        shift = b;
        if strcmp(command, 'shiftright')
          shift = -shift;
        end
        value = bitshift(a, shift);
        value = rem(value, 2 ^ bits);
      elseif strcmp(command, 'and')
        value = bitand(a, b);
      elseif strcmp(command, 'or')
        value = bitor(a, b);
      else
        value = bitxor(a, b);
      end
    end
    text = ['DEC  ', num2str(value), sprintf('\n'), ...
    'HEX  ', dec2hex(value), sprintf('\n'), ...
    'BIN  ', dec2bin(value), sprintf('\n'), ...
    'OCT  ', dec2base(value, 8)];
    ok = true;
  catch e
    text = e.message;
    ok = false;
  end
end
%=============================================================================
