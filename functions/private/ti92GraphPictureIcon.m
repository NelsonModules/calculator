%=============================================================================
function icon = ti92GraphPictureIcon(image)
  icon = double(image);
  if max(icon(:)) > 1
    icon = icon / 255;
  end
  icon = max(0, min(1, icon));
  sourceSize = size(icon);
  targetSize = [206 288];
  scale = min(targetSize ./ sourceSize(1:2));
  fittedSize = max([1 1], floor(sourceSize(1:2) * scale));
  fitted = imresize(icon, fittedSize);
  icon = ti92GraphPicturePlaceholder();
  offset = floor((targetSize - fittedSize) / 2) + 1;
  rows = offset(1):(offset(1) + fittedSize(1) - 1);
  columns = offset(2):(offset(2) + fittedSize(2) - 1);
  icon(rows, columns, :) = fitted;
end
%=============================================================================
