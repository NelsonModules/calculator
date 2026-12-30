%=============================================================================
function [state, message] = ti92StoreGraphDatabase(state, name)
  name = strtrim(char(name));
  if ~isvarname(name)
    error('calculator:Ti:graphDatabaseName', 'Graph database name must be a valid variable name.');
  end
  [allowed, message] = ti92VariableWriteAllowed(state.varLinkEntries, name);
  if ~allowed
    error('calculator:Ti:graphDatabaseWrite', message);
  end
  assignin('base', name, ti92CaptureGraphDatabase(state));
  state.controls.graphDatabaseName.Value = name;
  message = ['Stored graph database ', name, '.'];
  state = ti92RefreshVariableControls(state, name, message);
end
%=============================================================================
