%=============================================================================
function result = Run(source, parameterNames, parameterValues, kind)
  narginchk(3, 4);
  if nargin < 4
    kind = 'prgm';
  end
  [parameterNames, parameterValues] = ti92ValidateSubprogramCall( ...
  parameterNames, parameterValues);
  availableNames = evalin('base', 'who');
  referencedNames = ti92BasicReferencedNames(source);
  globalNames = {};
  for k = 1:numel(availableNames)
    if any(strcmpi(referencedNames, availableNames{k}))
      globalNames{end + 1} = availableNames{k};
    end
  end
  excluded = [parameterNames ti92BasicLocalNames(source) {'ans'}];
  keep = true(size(globalNames));
  for k = 1:numel(globalNames)
    keep(k) = ~any(strcmpi(excluded, globalNames{k}));
  end
  globalNames = globalNames(keep);
  globalValues = cell(size(globalNames));
  for k = 1:numel(globalNames)
    globalValues{k} = evalin('base', globalNames{k});
  end
  depth = ti92EnterSubprogram();
  try
    [result, changedNames, changedValues] = ti92EvaluateSubprogramWorkspace( ...
    source, parameterNames, parameterValues, kind, globalNames, globalValues);
  catch e
    ti92RestoreSubprogramDepth(depth);
    rethrow(e);
  end
  ti92RestoreSubprogramDepth(depth);
  for k = 1:numel(changedNames)
    index = find(strcmp(globalNames, changedNames{k}), 1);
    if isempty(index) || ~isequaln(globalValues{index}, changedValues{k})
      assignin('base', changedNames{k}, changedValues{k});
    end
  end
end

function [names, values] = ti92ValidateSubprogramCall(names, values)
  if ~iscell(names) || ~iscell(values) || numel(names) ~= numel(values)
    error('calculator:Ti:subprogramArgumentsSubprogramNamesValuesEqually', 'Subprogram names and values must be equally sized cell arrays.');
  end
  names = names(:).';
  values = values(:).';
  for k = 1:numel(names)
    names{k} = char(names{k});
    if ~isvarname(names{k}) || any(strcmpi(names(1:k - 1), names{k}))
      error('calculator:Ti:subprogramArgumentsInvalidDuplicateParameterS', 'Invalid or duplicate parameter: %s', names{k});
    end
  end
end
%=============================================================================
