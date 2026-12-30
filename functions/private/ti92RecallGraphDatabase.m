%=============================================================================
function [state, message] = ti92RecallGraphDatabase(state, name)
  name = strtrim(char(name));
  if ~isvarname(name) || evalin('base', ['exist(''', name, ''', ''var'')']) ~= 1
    error('calculator:Ti:graphDatabaseMissing', 'Graph database not found: %s.', name);
  end
  database = evalin('base', name);
  state = ti92ApplyGraphDatabase(state, database);
  state.controls.graphDatabaseName.Value = name;
  message = ['Recalled graph database ', name, '.'];
end
%=============================================================================
