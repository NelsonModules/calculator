%=============================================================================
function text = ti92FormatValue(value, numberFormat, digits, complexFormat, angleMode, vectorFormat, displayFormat, baseMode)
  if nargin < 2
    numberFormat = '';
  end
  if nargin < 3
    digits = 12;
  end
  if nargin < 4
    complexFormat = 'Rectangular';
  end
  if nargin < 5
    angleMode = 'RAD';
  end
  if nargin < 6
    vectorFormat = 'Rectangular';
  end
  if nargin < 7
    displayFormat = 'Float';
  end
  if nargin < 8
    baseMode = 'Dec';
  end
  if isempty(value)
    text = '[]';
  elseif islogical(value)
    if isscalar(value)
      if value
        text = 'true';
      else
        text = 'false';
      end
    else
      text = mat2str(value);
    end
  elseif isnumeric(value)
    if isscalar(value) && isreal(value) && isfinite(value) && ...
        value == fix(value) && any(strcmpi(baseMode, {'Bin', 'Hex'}))
      [text, unused] = ti92DisplayBaseValue(value, lower(char(baseMode)));
      return
    end
    if isempty(numberFormat)
      if isscalar(value)
        text = num2str(value, 12);
      else
        text = mat2str(value, 12);
      end
    elseif isscalar(value)
      if isreal(value)
        text = ti92FormatScalar(value, numberFormat, digits, displayFormat);
      else
        text = ti92FormatComplexScalar(value, numberFormat, digits, ...
        complexFormat, angleMode, displayFormat);
      end
    elseif isreal(value) && isvector(value) && any(numel(value) == [2 3]) && ...
      ~strcmpi(vectorFormat, 'Rectangular')
      text = ti92FormatCoordinateVector(value, numberFormat, digits, ...
      vectorFormat, angleMode, displayFormat);
    else
      text = mat2str(value, digits);
    end
    text = regexprep(text, '\<NaN\>', 'undef');
  elseif ischar(value)
    text = value;
  elseif isstring(value)
    text = char(value);
  else
    text = evalc('disp(value)');
    text = strtrim(text);
  end
end

function text = ti92FormatCoordinateVector(value, numberFormat, digits, vectorFormat, angleMode, displayFormat)
  value = value(:).';
  planarRadius = sqrt(value(1) ^ 2 + value(2) ^ 2);
  theta = atan2(value(2), value(1));
  [theta, unit] = ti92ConvertVectorAngle(theta, angleMode);
  if numel(value) == 2
    converted = [planarRadius theta];
  elseif strcmpi(vectorFormat, 'Cylindrical')
    converted = [planarRadius theta value(3)];
  else
    radius = sqrt(sum(value .^ 2));
    phi = atan2(planarRadius, value(3));
    phi = ti92ConvertVectorAngle(phi, angleMode);
    converted = [radius theta phi];
  end
  parts = cell(1, numel(converted));
  for k = 1:numel(converted)
    parts{k} = ti92FormatScalar(converted(k), numberFormat, digits, displayFormat);
  end
  text = ['[', strjoin(parts, ' '), '] ', unit];
end

function [angle, unit] = ti92ConvertVectorAngle(angle, angleMode)
  unit = 'rad';
  if strcmpi(angleMode, 'DEG')
    angle = angle * 180 / pi;
    unit = 'deg';
  elseif strcmpi(angleMode, 'GRAD')
    angle = angle * 200 / pi;
    unit = 'grad';
  end
end

function text = ti92FormatComplexScalar(value, numberFormat, digits, complexFormat, angleMode, displayFormat)
  if strcmpi(complexFormat, 'Real')
    error('calculator:Ti:complexResult', 'Non-real result in Real mode.');
  elseif strcmpi(complexFormat, 'Polar')
    angle = atan2(imag(value), real(value));
    unit = 'rad';
    if strcmpi(angleMode, 'DEG')
      angle = angle * 180 / pi;
      unit = 'deg';
    elseif strcmpi(angleMode, 'GRAD')
      angle = angle * 200 / pi;
      unit = 'grad';
    end
    text = [ti92FormatScalar(abs(value), numberFormat, digits, displayFormat), ' @ ', ...
    ti92FormatScalar(angle, numberFormat, digits, displayFormat), ' ', unit];
    return
  end
  realText = ti92FormatScalar(real(value), numberFormat, digits, displayFormat);
  imaginaryText = ti92FormatScalar(abs(imag(value)), numberFormat, digits, displayFormat);
  signText = ' + ';
  if imag(value) < 0
    signText = ' - ';
  end
  text = [realText, signText, imaginaryText, '*i'];
end

function text = ti92FormatScalar(value, numberFormat, digits, displayFormat)
  digits = max(0, min(12, round(digits)));
  if strcmpi(numberFormat, 'Scientific')
    text = sprintf(['%.', num2str(max(0, digits - 1)), 'e'], value);
  elseif strcmpi(numberFormat, 'Engineering') && value ~= 0
    exponent = 3 * floor(log10(abs(value)) / 3);
    coefficient = value / (10 ^ exponent);
    text = [num2str(coefficient, max(1, digits)), 'e', sprintf('%+d', exponent)];
  elseif any(strcmpi(displayFormat, {'Fix', 'Fixed'}))
    text = sprintf(['%.', num2str(digits), 'f'], value);
  else
    text = num2str(value, max(1, digits));
  end
end
%=============================================================================
