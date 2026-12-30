%=============================================================================
function state = ti92RestorePageLayout(state, page)
  for layoutIndex = 1:numel(state.splitPageLayouts)
    layout = state.splitPageLayouts(layoutIndex);
    if ~isequal(layout.Page, page)
      continue
    end
    for k = 1:numel(layout.Children)
      if isgraphics(layout.Children(k))
        layout.Children(k).Position = layout.Positions(k, :);
      end
    end
    page.AutoResizeChildren = layout.AutoResizeChildren;
    return
  end
end
%=============================================================================
