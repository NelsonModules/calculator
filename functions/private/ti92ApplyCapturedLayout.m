%=============================================================================
function ti92ApplyCapturedLayout(layout, scale, fontScale)
  if nargin < 3
    fontScale = scale;
  end
  for k = 1:numel(layout.Handles)
    control = layout.Handles{k};
    if ~isgraphics(control)
      continue
    end
    position = layout.Positions{k} .* scale;
    position(3:4) = max(1, position(3:4));
    if isprop(control, 'Type') && strcmp(control.Type, 'uislider')
      currentPosition = control.Position;
      position(4) = currentPosition(4);
    end
    control.Position = position;
    if k <= numel(layout.FontSizes) && isfinite(layout.FontSizes(k)) && ...
        isprop(control, 'FontSize')
      control.FontSize = max(6, layout.FontSizes(k) * fontScale);
    end
  end
end
%=============================================================================
