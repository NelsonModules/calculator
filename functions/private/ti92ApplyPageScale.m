%=============================================================================
function state = ti92ApplyPageScale(state, page)
  if ~isfield(state.layout, 'PageLayouts')
    return
  end
  scale = state.layout.WindowScale;
  fontScale = scale;
  if isfield(state.layout, 'LogicalWindowScale')
    fontScale = state.layout.LogicalWindowScale;
  end
  layouts = state.layout.PageLayouts;
  for k = 1:numel(layouts)
    if isequal(layouts(k).Page, page)
      layout = ti92InsetPageHeaderLayout(layouts(k).Layout);
      ti92ApplyCapturedLayout(layout, scale, fontScale);
      return
    end
  end
end
%=============================================================================
