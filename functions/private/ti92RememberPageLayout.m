%=============================================================================
function state = ti92RememberPageLayout(state, page)
  for k = 1:numel(state.splitPageLayouts)
    if isequal(state.splitPageLayouts(k).Page, page)
      return
    end
  end
  children = page.Children;
  positions = zeros(numel(children), 4);
  for k = 1:numel(children)
    positions(k, :) = designPosition(state, page, children(k));
  end
  layout = struct('Page', page, 'Children', children, ...
    'Positions', positions, 'AutoResizeChildren', page.AutoResizeChildren);
  state.splitPageLayouts(end + 1) = layout;
  page.AutoResizeChildren = 'off';
end

function position = designPosition(state, page, child)
  position = child.Position;
  if ~isfield(state, 'layout') || ~isfield(state.layout, 'PageLayouts')
    return
  end
  layouts = state.layout.PageLayouts;
  for pageIndex = 1:numel(layouts)
    if ~isequal(layouts(pageIndex).Page, page)
      continue
    end
    layout = layouts(pageIndex).Layout;
    for childIndex = 1:numel(layout.Handles)
      if isequal(layout.Handles{childIndex}, child)
        position = layout.Positions{childIndex};
        return
      end
    end
  end
end
%=============================================================================
