%=============================================================================
function [ok, text, objects] = ti92GeometryAddObject( ...
  objects, operation, aText, bText, parameter)
  try
    if numel(objects) >= 200
      error('calculator:Ti:geometryLimit', 'A geometry workspace is limited to 200 objects.');
    end
    a = ti92GeometryPoint(aText, 'Point A');
    b = ti92GeometryPoint(bText, 'Point B');
    operation = char(operation);
    if any(strcmp(operation, {'Segment AB', 'Line AB', 'Ray AB', 'Vector AB', ...
      'Circle A through B', 'Perpendicular bisector'})) && norm(b - a) == 0
      error('calculator:Ti:geometryDistinct', '%s requires two distinct points.', operation);
    end
    if strcmp(operation, 'Ellipse center A radii B') && any(b <= 0)
      error('calculator:Ti:geometryRadii', 'Ellipse radii must be positive.');
    end
    if ~isnumeric(parameter) || ~isscalar(parameter) || ~isfinite(parameter)
      error('calculator:Ti:geometryParameter', 'Angle must be one finite number.');
    end
    valid = {'Point A', 'Point B', 'Segment AB', 'Line AB', 'Ray AB', ...
    'Vector AB', 'Circle A through B', 'Midpoint AB', ...
    'Perpendicular bisector', 'Translate A by B', 'Reflect A about B', ...
    'Rotate A around B', 'Ellipse center A radii B'};
    if ~any(strcmp(operation, valid))
      error('calculator:Ti:geometryObject', 'Unknown construction: %s', operation);
    end
    object = struct('type', operation, 'a', a, 'b', b, 'parameter', parameter);
    objects(end + 1) = object;
    text = ['Added ', operation, '.'];
    ok = true;
  catch e
    text = e.message;
    ok = false;
  end
end

function point = ti92GeometryPoint(text, name)
  point = evalin('base', char(text));
  if ~isnumeric(point) || ~isreal(point) || numel(point) ~= 2 || ...
    any(~isfinite(point))
    error('calculator:Ti:geometryPointSContainTwoFinite', '%s must contain two finite real coordinates.', name);
  end
  point = reshape(point, 1, 2);
end
%=============================================================================
