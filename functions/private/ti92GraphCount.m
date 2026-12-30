%=============================================================================
function count = ti92GraphCount(requested)
  count = str2double(requested);
  if ~any(count == [1 2])
    error('calculator:Ti:setModeNumberGraphs12', 'Number of Graphs must be 1 or 2.');
  end
end
%=============================================================================
