%=============================================================================
function output = ti92NumericAngle(operation, firstValue, secondValue, angleMode)
  firstExpanded = firstValue;
  secondExpanded = secondValue;
  if isscalar(firstExpanded)
    firstExpanded = repmat(firstExpanded, size(secondExpanded));
  elseif isscalar(secondExpanded)
    secondExpanded = repmat(secondExpanded, size(firstExpanded));
  elseif ~isequal(size(firstExpanded), size(secondExpanded))
    error('calculator:Ti:angleDimension', 'Coordinate arguments must have equal dimensions.');
  end
  validateAngleValues(firstExpanded, secondExpanded);
  if any(strcmp(operation, {'p4rx', 'p4ry'}))
    angle = angleInputToRadians(secondExpanded, angleMode);
    if strcmp(operation, 'p4rx')
      output = firstExpanded .* cos(angle);
    else
      output = firstExpanded .* sin(angle);
    end
  elseif strcmp(operation, 'r4pr')
    output = hypot(firstExpanded, secondExpanded);
  else
    output = angleOutputFromRadians(atan2(secondExpanded, firstExpanded), angleMode);
  end
end

function validateAngleValues(first, second)
  if ~isreal(first) || ~isreal(second) || ...
      any(~isfinite(first(:))) || any(~isfinite(second(:)))
    error('calculator:Ti:angleCoordinateArgumentsContainFinite', 'Coordinate arguments must contain finite real values.');
  end
end

function angle = angleInputToRadians(angle, angleMode)
  if strcmp(angleMode, 'DEG')
    angle = angle * pi / 180;
  elseif strcmp(angleMode, 'GRAD')
    angle = angle * pi / 200;
  end
end

function angle = angleOutputFromRadians(angle, angleMode)
  if strcmp(angleMode, 'DEG')
    angle = angle * 180 / pi;
  elseif strcmp(angleMode, 'GRAD')
    angle = angle * 200 / pi;
  end
end
%=============================================================================
