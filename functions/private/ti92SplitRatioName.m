%=============================================================================
function ratio = ti92SplitRatioName(requested)
  if strcmp(requested, '11')
    ratio = '1:1';
  elseif strcmp(requested, '12')
    ratio = '1:2';
  elseif strcmp(requested, '21')
    ratio = '2:1';
  else
    error('calculator:Ti:setModeUnsupportedSplitScreenRatio', 'Unsupported split-screen ratio.');
  end
end
%=============================================================================
