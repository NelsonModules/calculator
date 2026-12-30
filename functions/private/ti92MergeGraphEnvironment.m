%=============================================================================
function result = ti92MergeGraphEnvironment(value)
  result = ti92DefaultGraphEnvironment();
  if ~isstruct(value) || ~isscalar(value)
    error('calculator:Ti:graphEnvironmentInvalidGraphEnvironmentData', 'Invalid graph environment data.');
  end
  names = fieldnames(result);
  for k = 1:numel(names)
    name = names{k};
    if isfield(value, name)
      result.(name) = value.(name);
    end
  end
  ti92ValidateMergedGraphEnvironment(result);
end

function ti92ValidateMergedGraphEnvironment(value)
  numericNames = {'xscl', 'yscl', 'xres', 'xfact', 'yfact', 'tmin', ...
    'tmax', 'tstep', 'qmin', 'qmax', 'qstep', 'zmin', 'zmax', 'zscl', ...
    'ncontour', 'nmin', 'nmax', 'plotstrt', 'plotstep'};
  for k = 1:numel(numericNames)
    item = value.(numericNames{k});
    if ~isnumeric(item) || ~isscalar(item) || ~isreal(item) || ~isfinite(item)
      error('calculator:Ti:graphEnvironmentInvalidGraphEnvironmentValue', 'Invalid graph environment value.');
    end
  end
  if ~islogical(value.labels) || ~isscalar(value.labels) || ...
      ~islogical(value.leadingCursor) || ~isscalar(value.leadingCursor)
    error('calculator:Ti:graphEnvironmentInvalidGraphEnvironmentFlags', 'Invalid graph environment flags.');
  end
end
%=============================================================================
