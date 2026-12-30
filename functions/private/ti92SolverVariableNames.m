%=============================================================================
function names = ti92SolverVariableNames(text)
  raw = strsplit(char(text), ',');
  names = {};
  for k = 1:numel(raw)
    name = strtrim(raw{k});
    if ~isempty(name)
      if ~isvarname(name) || any(strcmp(names, name))
        error('calculator:Ti:solverVariableSystemVariablesUniqueValid', 'System variables must be unique valid identifiers.');
      end
      names{end + 1} = name;
    end
  end
  if isempty(names)
    error('calculator:Ti:solverVariableAtLeastOneSystem', 'At least one system variable is required.');
  end
end
%=============================================================================
