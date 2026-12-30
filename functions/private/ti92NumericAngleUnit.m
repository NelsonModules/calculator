%=============================================================================
function output = ti92NumericAngleUnit(sourceUnit, input, angleMode)
  if ~isnumeric(input) || isempty(input) || ~isreal(input) || ...
      any(~isfinite(input(:)))
    error('calculator:Ti:angleUnitValue', 'Angle unit input must contain finite real values.');
  end
  if strcmp(sourceUnit, 'dms')
    input = decimalDms(input);
    sourceUnit = 'deg';
  end
  radians = input;
  if strcmp(sourceUnit, 'deg')
    radians = input * pi / 180;
  end
  output = radians;
  if strcmp(angleMode, 'DEG')
    output = radians * 180 / pi;
  elseif strcmp(angleMode, 'GRAD')
    output = radians * 200 / pi;
  end
end

function value = decimalDms(input)
  if ~isvector(input) || numel(input) ~= 3
    error('calculator:Ti:dmsValue', 'DMS input must contain three numeric values.');
  end
  input = input(:).';
  if input(2) < 0 || input(2) >= 60 || input(3) < 0 || input(3) >= 60
    error('calculator:Ti:dmsRange', 'DMS minutes and seconds must be from zero through 60.');
  end
  signValue = 1;
  if input(1) < 0, signValue = -1; end
  value = signValue * (abs(input(1)) + input(2) / 60 + input(3) / 3600);
end
%=============================================================================
