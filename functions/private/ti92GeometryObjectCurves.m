%=============================================================================
function curves = ti92GeometryObjectCurves(objects)
  curves = cell(1, numel(objects));
  extent = ti92GeometryExtent(objects);
  theta = linspace(0, 2 * pi, 241).';
  for k = 1:numel(objects)
    object = objects(k);
    a = object.a;
    b = object.b;
    direction = b - a;
    if strcmp(object.type, 'Point A')
      curve = a;
    elseif strcmp(object.type, 'Point B')
      curve = b;
    elseif strcmp(object.type, 'Segment AB') || strcmp(object.type, 'Vector AB')
      curve = [a; b];
    elseif strcmp(object.type, 'Line AB')
      unit = direction / norm(direction);
      midpoint = (a + b) / 2;
      curve = [midpoint - extent * unit; midpoint + extent * unit];
    elseif strcmp(object.type, 'Ray AB')
      unit = direction / norm(direction);
      curve = [a; a + extent * unit];
    elseif strcmp(object.type, 'Circle A through B')
      radius = norm(direction);
      curve = a + radius .* [cos(theta) sin(theta)];
    elseif strcmp(object.type, 'Midpoint AB')
      curve = (a + b) / 2;
    elseif strcmp(object.type, 'Perpendicular bisector')
      unit = [-direction(2) direction(1)] / norm(direction);
      midpoint = (a + b) / 2;
      curve = [midpoint - extent * unit; midpoint + extent * unit];
    elseif strcmp(object.type, 'Translate A by B')
      curve = [a; a + b];
    elseif strcmp(object.type, 'Reflect A about B')
      curve = [a; b; 2 * b - a];
    elseif strcmp(object.type, 'Rotate A around B')
      angle = object.parameter * pi / 180;
      rotation = [cos(angle) -sin(angle); sin(angle) cos(angle)];
      rotated = b + (rotation * (a - b).').';
      curve = [a; b; rotated];
    elseif strcmp(object.type, 'Ellipse center A radii B')
      curve = a + [b(1) .* cos(theta) b(2) .* sin(theta)];
    else
      error('calculator:Ti:geometryObject', 'Unknown construction: %s', object.type);
    end
    curves{k} = curve;
  end
end

function extent = ti92GeometryExtent(objects)
  points = zeros(0, 2);
  for k = 1:numel(objects)
    points(end + 1, :) = objects(k).a;
    points(end + 1, :) = objects(k).b;
  end
  if isempty(points)
    extent = 10;
  else
    span = max(max(points, [], 1) - min(points, [], 1));
    extent = max(5, 1.5 * span);
  end
end
%=============================================================================
