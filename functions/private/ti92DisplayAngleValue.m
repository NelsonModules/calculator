%=============================================================================
function [text, degrees] = ti92DisplayAngleValue(operation, input, ...
    angleMode, numberFormat, digits, displayFormat, source)
  requireFiniteReal(input);
  degrees = input;
  if strcmp(angleMode, 'RAD')
    degrees = input * 180 / pi;
  elseif strcmp(angleMode, 'GRAD')
    degrees = input * 0.9;
  end
  if strcmp(operation, 'dd')
    text = ti92FormatValue(degrees, numberFormat, digits, ...
    'Rectangular', 'DEG', 'Rectangular', displayFormat);
  else
    text = formatDms(degrees, source, digits);
  end
end

function text = formatDms(value, source, digits)
  items = cell(size(value));
  for k = 1:numel(value)
    items{k} = formatDmsScalar(value(k), digits);
  end
  if isscalar(value)
    text = items{1};
    return
  end
  rows = cell(1, size(value, 1));
  for row = 1:size(value, 1)
    rows{row} = strjoin(items(row, :), ' ');
  end
  if ~isempty(strtrim(source)) && startsWith(strtrim(source), '{')
    text = ['{', strjoin(rows, '; '), '}'];
  else
    text = ['[', strjoin(rows, '; '), ']'];
  end
end

function text = formatDmsScalar(value, digits)
  signText = '';
  if value < 0, signText = '-'; end
  absolute = abs(value);
  degrees = floor(absolute);
  minutesValue = (absolute - degrees) * 60;
  minutes = floor(minutesValue);
  seconds = (minutesValue - minutes) * 60;
  if seconds > 59.99999999995
    seconds = 0;
    minutes = minutes + 1;
  end
  if minutes == 60
    minutes = 0;
    degrees = degrees + 1;
  end
  secondsText = num2str(seconds, max(1, min(12, digits)));
  text = [signText, num2str(degrees), char(176), num2str(minutes), ...
    '''', secondsText, '"'];
end

function requireFiniteReal(value)
  if ~isnumeric(value) || isempty(value) || ~isreal(value) || ...
      any(~isfinite(value(:)))
    error('calculator:Ti:displayValue', 'Angle display requires finite real values.');
  end
end
%=============================================================================
