%=============================================================================
function state = ti92ReturnSplitPages(state)
  names = {'splitTabs1', 'splitTabs2'};
  for k = 1:numel(names)
    group = state.controls.(names{k});
    pages = group.Children;
    for pageIndex = 1:numel(pages)
      state = ti92RestorePageLayout(state, pages(pageIndex));
      pages(pageIndex).Parent = state.controls.tabs;
    end
  end
end
%=============================================================================
