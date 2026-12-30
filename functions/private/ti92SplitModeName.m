%=============================================================================
function mode = ti92SplitModeName(requested)
  names = {'full', 'topbottom', 'leftright'};
  values = {'FULL', 'TOP-BOTTOM', 'LEFT-RIGHT'};
  index = find(strcmp(names, requested), 1);
  if isempty(index)
    error('calculator:Ti:setModeUnsupportedSplitScreenSetting', 'Unsupported split-screen setting.');
  end
  mode = values{index};
end
%=============================================================================
