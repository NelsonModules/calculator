%=============================================================================
function text = ti92BasicFormatValue(value, formatValue)
  if ~isnumeric(value) || ~isscalar(value)
    error('calculator:Ti:formatValue', 'format requires a numeric scalar.');
  end
  specification = lower(strtrim(char(formatValue)));
  if isempty(specification) || ~any(specification(1) == 'fseg')
    error('calculator:Ti:formatStringInvalidNumericFormatString', 'Invalid numeric format string.');
  end
  kind = specification(1);
  remainder = specification(2:end);
  radix = '.';
  radixIndex = strfind(remainder, ',r');
  if ~isempty(radixIndex)
    suffix = remainder(radixIndex(1) + 2:end);
    if length(suffix) ~= 1
      error('calculator:Ti:formatStringInvalidRadixFormatFlag', 'Invalid radix format flag.');
    end
    radix = suffix;
    remainder = remainder(1:radixIndex(1) - 1);
  end
  digitText = regexp(remainder, '^\d*', 'match', 'once');
  digits = 6;
  if ~isempty(digitText)
    digits = str2double(digitText);
  end
  separator = ',';
  trailing = remainder(length(digitText) + 1:end);
  if kind == 'g' && ~isempty(trailing)
    if length(trailing) ~= 1
      error('calculator:Ti:formatStringInvalidGroupSeparator', 'Invalid group separator.');
    end
    separator = trailing;
  elseif kind ~= 'g' && ~isempty(trailing)
    error('calculator:Ti:formatStringInvalidNumericFormatString', 'Invalid numeric format string.');
  end
  digits = max(0, min(12, round(digits)));
  if kind == 's'
    text = sprintf(['%.', num2str(digits), 'e'], value);
    text = ti92NormalizeFormatExponent(text);
  elseif kind == 'e' && isfinite(value)
    exponent = 0;
    if value ~= 0
      exponent = 3 * floor(log10(abs(value)) / 3);
    end
    coefficient = value / (10 ^ exponent);
    text = [sprintf(['%.', num2str(digits), 'f'], coefficient), ...
    'E', num2str(exponent)];
  else
    text = sprintf(['%.', num2str(digits), 'f'], value);
  end
  if kind == 'g'
    point = strfind(text, '.');
    if isempty(point)
      point = length(text) + 1;
    end
    first = 1 + double(startsWith(text, '-'));
    position = point(1) - 3;
    while position > first
      text = [text(1:position - 1), separator, text(position:end)];
      position = position - 3;
    end
  end
  if radix ~= '.'
    text = strrep(text, '.', radix);
  end
end

function text = ti92NormalizeFormatExponent(text)
  exponentIndex = regexpi(text, 'e[+-]?\d+$', 'once');
  if isempty(exponentIndex)
    return
  end
  exponent = str2double(text(exponentIndex + 1:end));
  text = [text(1:exponentIndex - 1), 'E', num2str(exponent)];
end
%=============================================================================
