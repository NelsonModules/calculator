%=============================================================================
function output = ExpList(expression, variable)
  narginchk(2, 2);
  variable = char(variable);
  if ~isvarname(variable)
    error('calculator:Ti:expListVariable', 'exp4list requires a valid variable name.');
  elseif isnumeric(expression) || islogical(expression)
    output = reshape(expression, 1, []);
    return
  elseif ~(ischar(expression) || (isstring(expression) && isscalar(expression)))
    error('calculator:Ti:expListExpressionExp4listRequiresExpressionText', 'exp4list requires expression text or numeric solutions.');
  end
  text = strtrim(char(expression));
  lowered = lower(text);
  if (startsWith(lowered, 'solve(') || startsWith(lowered, 'csolve(')) && ...
      endsWith(text, ')')
    open = find(text == '(', 1);
    args = ti92SplitArguments(text(open + 1:end - 1));
    if numel(args) ~= 2 || ~strcmpi(strtrim(args{2}), variable)
      error('calculator:Ti:expListExpressionSolveExpressionUseRequested', 'The solve expression must use the requested variable.');
    end
    [ok, text] = ti92SymbolicEvaluate(args{1}, 'solve', variable, '0');
    if ~ok
      error('calculator:Ti:expListExpression', text);
    end
  end
  values = ti92ExpListValues(text, variable);
  numeric = NaN(1, numel(values));
  for k = 1:numel(values)
    numeric(k) = str2double(values{k});
  end
  if all(~isnan(numeric))
    output = sort(numeric);
  else
    output = values;
  end
end

function values = ti92ExpListValues(text, variable)
  text = strtrim(text);
  if startsWith(text, '[') && endsWith(text, ']')
    values = ti92SplitArguments(text(2:end - 1));
  else
    equations = regexp(text, '(?i)\s+or\s+', 'split');
    values = cell(1, numel(equations));
    pattern = ['^\s*', variable, '\s*=\s*(.+)$'];
    for k = 1:numel(equations)
      token = regexp(equations{k}, pattern, 'tokens', 'once');
      if isempty(token)
        error('calculator:Ti:expListExpressionExpectedEquationS', 'Expected an equation for %s.', variable);
      end
      values{k} = strtrim(token{1});
    end
  end
  values = values(~cellfun('isempty', values));
end
%=============================================================================
