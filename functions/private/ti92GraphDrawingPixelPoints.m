%=============================================================================
function points = ti92GraphDrawingPixelPoints(object)
  points = [];
  if strcmp(object.type, 'Pixel')
    points = eval(object.primary);
  elseif strcmp(object.type, 'PixelLine')
    points = ti92RasterLine(eval(object.primary), eval(object.secondary));
  elseif strcmp(object.type, 'PixelCircle')
    center = eval(object.primary);
    radius = eval(object.secondary);
    angle = linspace(0, 2 * pi, max(24, ceil(8 * radius)));
    points = round([center(1) + radius * sin(angle(:)), ...
      center(2) + radius * cos(angle(:))]);
  elseif strcmp(object.type, 'PixelHorizontal')
    points = [repmat(eval(object.primary), 239, 1), (0:238)'];
  elseif strcmp(object.type, 'PixelVertical')
    points = [(0:102)', repmat(eval(object.primary), 103, 1)];
  end
  if ~isempty(points)
    points = unique(points, 'rows');
    inside = points(:, 1) >= 0 & points(:, 1) <= 102 & ...
      points(:, 2) >= 0 & points(:, 2) <= 238;
    points = points(inside, :);
  end
end

function points = ti92RasterLine(first, last)
  count = max(abs(last - first)) + 1;
  rows = round(linspace(first(1), last(1), count));
  columns = round(linspace(first(2), last(2), count));
  points = [rows(:), columns(:)];
end
%=============================================================================
