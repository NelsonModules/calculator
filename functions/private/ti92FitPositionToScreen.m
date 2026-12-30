%=============================================================================
function position = ti92FitPositionToScreen(position, designSize)
  screen = get(0, 'ScreenSize');
  margin = 40;
  if nargin > 1 && numel(designSize) == 2
    requestedScale = min(position(3:4) ./ designSize);
    minimumScale = 0.4;
    maximumScale = 1;
    if numel(screen) >= 4 && screen(3) > 1 && screen(4) > 1
      availableSize = max([320 240], screen(3:4) - margin);
      maximumScale = min([1, availableSize ./ designSize]);
      minimumScale = min(minimumScale, maximumScale);
    end
    scale = min(max(requestedScale, minimumScale), maximumScale);
    position(3:4) = floor(designSize * scale);
  elseif numel(screen) >= 4 && screen(3) > 1 && screen(4) > 1
    availableSize = max([320 240], screen(3:4) - margin);
    scale = min([1, availableSize ./ position(3:4)]);
    position(3:4) = floor(position(3:4) * scale);
  end

  if numel(screen) < 4 || screen(3) <= 1 || screen(4) <= 1
    return
  end
  minX = screen(1);
  minY = screen(2);
  maxX = screen(1) + screen(3) - position(3);
  maxY = screen(2) + screen(4) - position(4);
  position(1) = min(max(position(1), minX), maxX);
  position(2) = min(max(position(2), minY), maxY);
end
%=============================================================================
