%=============================================================================
function text = ti92RewriteWithOperator(text)
  text = char(text);
  pipes = topLevelPipes(text);
  if isempty(pipes)
    text = appendStoredDerivativeConditions(text);
    return
  elseif numel(pipes) ~= 1
    error('calculator:Ti:withOperatorSymbolicExpressionCanContain', 'A symbolic expression can contain only one top-level with operator.');
  end
  left = strtrim(text(1:pipes - 1));
  condition = strtrim(text(pipes + 1:end));
  if isempty(left) || isempty(condition)
    error('calculator:Ti:withOperatorOperatorRequiresExpressionCondition', 'The with operator requires an expression and a condition.');
  end
  lowered = lower(left);
  appendCondition = startsWith(lowered, 'calculator.symbolic(''fmin''') || ...
    startsWith(lowered, 'calculator.symbolic(''fmax''') || ...
    startsWith(lowered, 'calculator.symbolic(''derivativedirect''') || ...
    startsWith(lowered, 'calculator.symbolic(''solvereal''') || ...
    startsWith(lowered, 'calculator.symbolic(''zerosreal''') || ...
    startsWith(lowered, 'calculator.symbolic(''factordirect''') || ...
    startsWith(lowered, 'calculator.symbolic(''expanddirect''');
  if appendCondition && left(end) == ')'
    text = [left(1:end - 1), ', ', quoteText(condition), ')'];
  else
    text = ['calculator.Symbolic(''with'', ', quoteText(left), ', '''', ', ...
    quoteText(condition), ')'];
  end
end

function text = appendStoredDerivativeConditions(text)
  marker = 'calculator.Symbolic(''derivativedirect''';
  searchFrom = 1;
  while searchFrom <= length(text)
    start = strfind(text(searchFrom:end), marker);
    if isempty(start)
      return
    end
    start = start(1) + searchFrom - 1;
    open = start + length('calculator.Symbolic');
    close = ti92FindClosingParenthesis(text, open);
    if isempty(close)
      return
    end
    args = ti92SplitArguments(text(open + 1:close - 1));
    if numel(args) == 4
      variable = unquote(args{3});
      condition = storedCondition(variable);
      if ~isempty(condition)
        addition = [', ', quoteText(condition)];
        text = [text(1:close - 1), addition, text(close:end)];
        close = close + length(addition);
      end
    end
    searchFrom = close + 1;
  end
end

function value = unquote(value)
  value = strtrim(char(value));
  if length(value) >= 2 && value(1) == '''' && value(end) == ''''
    value = strrep(value(2:end - 1), '''''', '''');
  end
end

function condition = storedCondition(variable)
  condition = '';
  if isempty(variable) || ~isvarname(variable) || ...
      ~evalin('base', ['exist(''', variable, ''', ''var'')'])
    return
  end
  stored = evalin('base', variable);
  if (isnumeric(stored) || islogical(stored)) && isscalar(stored) && isreal(stored)
    condition = [variable, '=', mat2str(stored, 17)];
  elseif ischar(stored) || (isstring(stored) && isscalar(stored))
    condition = [variable, '=', char(stored)];
  end
end

function positions = topLevelPipes(text)
  positions = [];
  depth = 0;
  quote = '';
  for k = 1:length(text)
    current = text(k);
    if ~isempty(quote)
      if current == quote && (k == 1 || text(k - 1) ~= '\')
        quote = '';
      end
    elseif current == '''' || current == '"'
      quote = current;
    elseif current == '('
      depth = depth + 1;
    elseif current == ')'
      depth = max(0, depth - 1);
    elseif current == '|' && depth == 0 && ...
        (k == 1 || text(k - 1) ~= '|') && ...
        (k == length(text) || text(k + 1) ~= '|')
      positions(end + 1) = k;
    end
  end
end

function value = quoteText(text)
  value = ['''', strrep(char(text), '''', ''''''), ''''];
end
%=============================================================================
