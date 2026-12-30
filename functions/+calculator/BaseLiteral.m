%=============================================================================
function value = BaseLiteral(base, digits)
  narginchk(2, 2);
  if ~(ischar(base) || (isstring(base) && isscalar(base))) || ...
      ~(ischar(digits) || (isstring(digits) && isscalar(digits)))
    error('calculator:Ti:baseLiteralBaseLiteralsRequireBase', 'Base literals require a base name and a digit string.');
  end
  baseName = lower(strtrim(char(base)));
  digitText = upper(strtrim(char(digits)));
  if strcmp(baseName, 'bin')
    if isempty(digitText) || isempty(regexp(digitText, '^[01]+$', 'once'))
      error('calculator:Ti:baseLiteralBinaryLiteralContainsOnly', 'A binary literal contains only 0 and 1.');
    elseif length(digitText) > 32
      error('calculator:Ti:baseLiteralRangeBinaryLiteralCannotExceed', 'A binary literal cannot exceed 32 digits.');
    end
    value = bin2dec(digitText);
  elseif strcmp(baseName, 'hex')
    if isempty(digitText) || isempty(regexp(digitText, '^[0-9A-F]+$', 'once'))
      error('calculator:Ti:baseLiteralHexadecimalLiteralContainsOnly', 'A hexadecimal literal contains only digits from 0 through F.');
    elseif length(digitText) > 8
      error('calculator:Ti:baseLiteralRangeHexadecimalLiteralCannotExceed', 'A hexadecimal literal cannot exceed 8 digits.');
    end
    value = hex2dec(digitText);
  else
    error('calculator:Ti:baseLiteralUnknownBaseLiteralPrefix', 'Unknown base literal prefix.');
  end
  if value >= 2147483648
    value = value - 4294967296;
  end
end
%=============================================================================
