%=============================================================================
function value = ti92GraphPixelState(objects, points)
  if ~isnumeric(points) || size(points, 2) ~= 2 || ...
      any(points(:) ~= round(points(:)))
    error('calculator:Ti:graphDrawingPixelPixelCoordinatesIntegerRow', 'Pixel coordinates must be integer row and column pairs.');
  end
  value = false(size(points, 1), 1);
  objects = ti92ValidateGraphDrawings(objects);
  for k = 1:numel(objects)
    drawn = ti92GraphDrawingPixelPoints(objects(k));
    if isempty(drawn)
      continue
    end
    for p = 1:size(points, 1)
      if any(drawn(:, 1) == points(p, 1) & drawn(:, 2) == points(p, 2))
        if objects(k).mode == 1
          value(p) = true;
        elseif objects(k).mode == 0
          value(p) = false;
        else
          value(p) = ~value(p);
        end
      end
    end
  end
end
%=============================================================================
