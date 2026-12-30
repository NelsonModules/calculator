%=============================================================================
function state = ti92SetStatPlotsEnabled(state, command, arguments)
  if isempty(arguments)
    indices = 1:9;
  else
    indices = zeros(1, numel(arguments));
    for k = 1:numel(arguments)
      value = ti92DataArgumentValue(arguments{k});
      if ~isnumeric(value) || ~isscalar(value) || ~isfinite(value) || ...
          value ~= round(value) || value < 1 || value > 9
        error('calculator:Ti:plotNumber', 'Plot numbers must be integers from 1 through 9.');
      end
      indices(k) = value;
    end
  end
  enabled = strcmp(command, 'plotson');
  for index = indices
    if enabled && ~state.statPlots(index).defined
      error('calculator:Ti:plotUndefined', 'Plot %s is not defined.', num2str(index));
    end
    state.statPlots(index).enabled = enabled && state.statPlots(index).defined;
  end
end
%=============================================================================
