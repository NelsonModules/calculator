%=============================================================================
function value = ti92EvaluateGraphSystemExpression(state, expression)
  expression = strtrim(char(expression));
  if isempty(expression)
    error('calculator:Ti:graphSystemValueValueRequired', 'A value is required.');
  end
  names = ti92GraphSystemNames();
  atTable = num2str(ti92GraphSystemValue(state, '@tbl'), 17);
  expression = regexprep(expression, '@tbl', ['(', atTable, ')'], 'ignorecase');
  names(strcmp(names, '@tbl')) = [];
  names = sort(names);
  names = fliplr(names);
  for k = 1:numel(names)
    name = names{k};
    replacement = ['(', num2str(ti92GraphSystemValue(state, name), 17), ')'];
    expression = regexprep(expression, ['\<', name, '\>'], replacement, 'ignorecase');
  end
  try
    value = evalin('base', expression);
  catch
    error('calculator:Ti:graphSystemValueUnableEvaluateGraphSystem', 'Unable to evaluate graph system value: %s.', expression);
  end
  if ~isnumeric(value) || ~isscalar(value) || ~isreal(value) || ~isfinite(value)
    error('calculator:Ti:graphSystemValueGraphSystemValuesFinite', 'Graph system values must be finite real numeric scalars.');
  end
  value = double(value);
end
%=============================================================================
