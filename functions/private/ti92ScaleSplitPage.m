%=============================================================================
function state = ti92ScaleSplitPage(state, pane)
  group = state.controls.(['splitTabs', int2str(pane)]);
  pages = group.Children;
  if isempty(pages)
    return
  end
  page = pages(1);
  state = ti92RememberPageLayout(state, page);
  layout = findLayout(state.splitPageLayouts, page);
  available = [max(80, group.Position(3) - 20), ...
    max(80, group.Position(4) - 38)];
  scale = min(ones(1, 2), available ./ [330 510]);
  for k = 1:numel(layout.Children)
    if ~isgraphics(layout.Children(k))
      continue
    end
    position = layout.Positions(k, :);
    position(1:2) = max(2, floor(position(1:2) .* scale));
    position(3) = max(24, floor(position(3) * scale(1)));
    position(4) = max(18, floor(position(4) * scale(2)));
    layout.Children(k).Position = position;
  end
end

function layout = findLayout(layouts, page)
  for k = 1:numel(layouts)
    if isequal(layouts(k).Page, page)
      layout = layouts(k);
      return
    end
  end
  error('calculator:Ti:splitLayout', 'Split-screen page layout was not captured.');
end
%=============================================================================
