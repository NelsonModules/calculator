%=============================================================================
function text = ti92DisplayCoordinateValue(operation, input, ...
    angleMode, numberFormat, digits, displayFormat)
  requireFiniteNumeric(input, 'Coordinate display requires finite numeric values.');
  if strcmp(operation, 'polar')
    converted = polarValue(input, angleMode);
    text = ti92DisplayCoordinateText(converted, angleMode, numberFormat, ...
    digits, displayFormat, true);
  elseif strcmp(operation, 'cylind')
    converted = cylindricalValue(input, angleMode);
    text = ti92DisplayCoordinateText(converted, angleMode, numberFormat, ...
    digits, displayFormat, true);
  elseif strcmp(operation, 'sphere')
    requireRealThreeVector(input, 'Spherical');
    converted = polarValue(input, angleMode);
    text = ti92DisplayCoordinateText(converted, angleMode, numberFormat, ...
    digits, displayFormat, true);
  else
    converted = rectangularValue(input, angleMode);
    text = ti92DisplayCoordinateText(converted, angleMode, numberFormat, ...
    digits, displayFormat, false);
  end
end

function converted = cylindricalValue(input, angleMode)
  requireRealThreeVector(input, 'Cylindrical');
  cartesian = input(:).';
  planar = hypot(cartesian(1), cartesian(2));
  theta = angleFromRadians(atan2(cartesian(2), cartesian(1)), angleMode);
  converted = [planar theta cartesian(3)];
end

function converted = polarValue(input, angleMode)
  if isscalar(input)
    converted = [abs(input) angleFromRadians( ...
      atan2(imag(input), real(input)), angleMode)];
    return
  end
  requireRealVector(input, 'Polar');
  cartesian = input(:).';
  planar = hypot(cartesian(1), cartesian(2));
  theta = angleFromRadians(atan2(cartesian(2), cartesian(1)), angleMode);
  if numel(cartesian) == 2
    converted = [planar theta];
  else
    radius = norm(cartesian);
    phi = angleFromRadians(atan2(planar, cartesian(3)), angleMode);
    converted = [radius theta phi];
  end
end

function converted = rectangularValue(input, angleMode)
  if isscalar(input)
    converted = input;
    return
  end
  requireRealVector(input, 'Rectangular');
  polar = input(:).';
  if numel(polar) == 2
    converted = ti92CoordinateOperation(polar, 'Polar to Cartesian', angleMode);
  else
    converted = ti92CoordinateOperation(polar, 'Spherical to Cartesian', angleMode);
  end
end

function angle = angleFromRadians(angle, mode)
  if strcmp(mode, 'DEG')
    angle = angle * 180 / pi;
  elseif strcmp(mode, 'GRAD')
    angle = angle * 200 / pi;
  end
end

function requireRealVector(value, name)
  if ~isreal(value) || ~isvector(value) || ~any(numel(value) == [2 3])
    error('calculator:Ti:displayVectorSDisplayRequiresScalar', '%s display requires a scalar or a two- or three-value real vector.', name);
  end
end

function requireRealThreeVector(value, name)
  if ~isreal(value) || ~isvector(value) || numel(value) ~= 3
    error('calculator:Ti:displayVectorSDisplayRequiresThree', '%s display requires a three-value real vector.', name);
  end
end

function requireFiniteNumeric(value, message)
  if ~isnumeric(value) || isempty(value) || any(~isfinite(value(:)))
    error('calculator:Ti:displayValue', message);
  end
end
%=============================================================================
