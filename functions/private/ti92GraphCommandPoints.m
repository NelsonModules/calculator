%=============================================================================
function [points, resultSize] = ti92GraphCommandPoints(state, command, arguments)
  ti92RequireGraphDrawingCount(arguments, 2, command);
  first = ti92GraphDrawingArgumentValue(arguments{1});
  second = ti92GraphDrawingArgumentValue(arguments{2});
  resultSize = size(first);
  points = ti92CoordinatePairs(first, second);
  if startsWith(command, 'pt') && ~startsWith(command, 'pxl')
    bounds = [state.controls.xMin.Value state.controls.xMax.Value ...
      state.controls.yMin.Value state.controls.yMax.Value];
    columns = round((points(:, 1) - bounds(1)) / diff(bounds(1:2)) * 238);
    rows = round((bounds(4) - points(:, 2)) / diff(bounds(3:4)) * 102);
    points = [rows columns];
  end
  ti92ValidateCommandPixels(points);
end

function pairs = ti92CoordinatePairs(first, second)
  valid = isnumeric(first) && isnumeric(second) && ...
    isvector(first) && isvector(second) && isequal(size(first), size(second));
  if ~valid || isempty(first) || any(~isfinite(first(:))) || ...
      any(~isfinite(second(:)))
    error('calculator:Ti:graphDrawingArgumentsCoordinateArgumentsEquallySized', 'Coordinate arguments must be equally sized finite numeric vectors.');
  end
  pairs = [first(:) second(:)];
end

function ti92ValidateCommandPixels(points)
  if any(points(:, 1) < 0) || any(points(:, 1) > 102) || ...
      any(points(:, 2) < 0) || any(points(:, 2) > 238) || ...
      any(points(:) ~= round(points(:)))
    error('calculator:Ti:graphDrawingPixelPixelCoordinatesIntegersRow', 'Pixel coordinates must be integers with row 0..102 and column 0..238.');
  end
end
%=============================================================================
