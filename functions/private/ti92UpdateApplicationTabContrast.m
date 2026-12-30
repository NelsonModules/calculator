%=============================================================================
function ti92UpdateApplicationTabContrast(tabs)
  if isempty(tabs) || ~isgraphics(tabs)
    return
  end
  inactiveColor = ti92ApplicationTabInactiveColor();
  pages = tabs.Children;
  for k = 1:numel(pages)
    pages(k).ForegroundColor = inactiveColor;
  end
  selected = tabs.SelectedTab;
  if ~isempty(selected) && isgraphics(selected)
    selected.ForegroundColor = [0.08 0.12 0.13];
  end
end
%=============================================================================
