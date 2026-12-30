%=============================================================================
function component = ti92OdeComponentIndex(component, count)
  if ~isscalar(component) || component ~= fix(component) || ...
    component < 1 || component > count
    error('calculator:Ti:odeAnalysisComponent', 'Component index is outside the state vector.');
  end
end
%=============================================================================
