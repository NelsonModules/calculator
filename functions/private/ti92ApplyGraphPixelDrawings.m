%=============================================================================
function imageData = ti92ApplyGraphPixelDrawings(imageData, objects)
  if isempty(objects)
    return
  end
  objects = ti92ValidateGraphDrawings(objects);
  for k = 1:numel(objects)
    object = objects(k);
    points = ti92GraphDrawingPixelPoints(object);
    if ~isempty(points)
      imageData = ti92ApplyLogicalPixels(imageData, points, object.mode);
    end
  end
end

function imageData = ti92ApplyLogicalPixels(imageData, points, mode)
  height = size(imageData, 1);
  width = size(imageData, 2);
  for k = 1:size(points, 1)
    row = points(k, 1);
    column = points(k, 2);
    firstRow = floor(row * height / 103) + 1;
    lastRow = max(firstRow, floor((row + 1) * height / 103));
    firstColumn = floor(column * width / 239) + 1;
    lastColumn = max(firstColumn, floor((column + 1) * width / 239));
    if mode == 1
      imageData(firstRow:lastRow, firstColumn:lastColumn, :) = 0;
    elseif mode == 0
      imageData(firstRow:lastRow, firstColumn:lastColumn, :) = 255;
    else
      block = imageData(firstRow:lastRow, firstColumn:lastColumn, :);
      imageData(firstRow:lastRow, firstColumn:lastColumn, :) = uint8(255) - block;
    end
  end
end
%=============================================================================
