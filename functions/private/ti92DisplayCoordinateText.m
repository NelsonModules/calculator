%=============================================================================
function text = ti92DisplayCoordinateText(value, angleMode, ...
    numberFormat, digits, displayFormat, showUnit)
  if isscalar(value)
    text = ti92FormatValue(value, numberFormat, digits, ...
    'Rectangular', angleMode, 'Rectangular', displayFormat);
    return
  end
  parts = cell(1, numel(value));
  for k = 1:numel(value)
    parts{k} = ti92FormatValue(value(k), numberFormat, digits, ...
    'Rectangular', angleMode, 'Rectangular', displayFormat);
  end
  text = ['[', strjoin(parts, ' '), ']'];
  if showUnit
    text = [text, ' ', ti92DisplayAngleUnit(angleMode)];
  end
end
%=============================================================================
