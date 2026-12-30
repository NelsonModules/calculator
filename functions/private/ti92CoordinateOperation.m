%=============================================================================
function result = ti92CoordinateOperation(value, operation, angleMode)
  if ~isnumeric(value) || ~isreal(value) || ~isvector(value) || ...
      any(~isfinite(value))
    error('calculator:Ti:coordinateInput', 'A must be a finite real coordinate vector.');
  end
  value = value(:).';
  if any(strcmp(operation, {'Cartesian to polar', 'Polar to Cartesian'}))
    ti92RequireCoordinateSize(value, 2, operation);
  else
    ti92RequireCoordinateSize(value, 3, operation);
  end
  if strcmp(operation, 'Cartesian to polar')
    radius = hypot(value(1), value(2));
    angle = ti92AngleFromRadians(atan2(value(2), value(1)), angleMode);
    result = [radius angle];
  elseif strcmp(operation, 'Polar to Cartesian')
    angle = ti92AngleToRadians(value(2), angleMode);
    result = value(1) * [cos(angle) sin(angle)];
  elseif strcmp(operation, 'Cartesian to cylindrical')
    radius = hypot(value(1), value(2));
    angle = ti92AngleFromRadians(atan2(value(2), value(1)), angleMode);
    result = [radius angle value(3)];
  elseif strcmp(operation, 'Cylindrical to Cartesian')
    angle = ti92AngleToRadians(value(2), angleMode);
    result = [value(1) * cos(angle) value(1) * sin(angle) value(3)];
  elseif strcmp(operation, 'Cartesian to spherical')
    radius = norm(value);
    azimuth = ti92AngleFromRadians(atan2(value(2), value(1)), angleMode);
    elevation = ti92AngleFromRadians(atan2(hypot(value(1), value(2)), value(3)), angleMode);
    result = [radius azimuth elevation];
  elseif strcmp(operation, 'Spherical to Cartesian')
    azimuth = ti92AngleToRadians(value(2), angleMode);
    elevation = ti92AngleToRadians(value(3), angleMode);
    planarRadius = value(1) * sin(elevation);
    result = [planarRadius * cos(azimuth) planarRadius * sin(azimuth) ...
    value(1) * cos(elevation)];
  else
    error('calculator:Ti:coordinateOperation', 'Unknown coordinate operation: %s', operation);
  end
end

function ti92RequireCoordinateSize(value, count, operation)
  if numel(value) ~= count
    error('calculator:Ti:coordinateSize', '%s requires %s values in A.', operation, num2str(count));
  end
end
%=============================================================================
