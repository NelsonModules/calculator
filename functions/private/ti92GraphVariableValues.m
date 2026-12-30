%=============================================================================
function values = ti92GraphVariableValues(expression, variable, samples)
  if strcmp(variable, 't')
    t = samples;
    values = eval(char(expression));
  elseif strcmp(variable, 'q')
    q = samples;
    values = eval(char(expression));
  else
    error('calculator:Ti:graphVariable', 'Unknown graph variable.');
  end
  if isscalar(values) && ~isscalar(samples)
    values = repmat(values, size(samples));
  end
  if ~isnumeric(values) || numel(values) ~= numel(samples)
    error('calculator:Ti:graphSizeDrawingExpressionReturnOne', 'A drawing expression must return one value per sample.');
  end
  values = reshape(values, size(samples));
end
%=============================================================================
