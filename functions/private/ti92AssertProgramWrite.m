%=============================================================================
function ti92AssertProgramWrite(name)
  name = char(name);
  if ~isvarname(name)
    error('calculator:Ti:variableNameInvalidAssignmentTarget', 'Invalid assignment target.');
  end
  if ~ti92HasProgramFigure()
    return
  end
  fig = evalin('base', 'ti92__programFigure');
  state = fig.UserData;
  state = ti92RefreshVariableControls(state, '', '');
  [allowed, message] = ti92VariableWriteAllowed(state.varLinkEntries, name);
  fig.UserData = state;
  if ~allowed
    error('calculator:Ti:variableProtected', message);
  end
end
%=============================================================================
