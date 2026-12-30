%=============================================================================
function value = ti92SyncProgramWrite(name, value)
  name = char(name);
  if ~isvarname(name)
    error('calculator:Ti:variableNameInvalidAssignmentTarget', 'Invalid assignment target.');
  end
  if ~ti92HasProgramFigure()
    return
  end
  hasDepth = evalin('base', 'exist(''ti92__subprogramDepth'', ''var'')') ~= 0;
  if hasDepth && evalin('base', 'ti92__subprogramDepth') > 0
    return
  end
  assignin('base', name, value);
end
%=============================================================================
