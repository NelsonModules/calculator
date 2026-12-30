%=============================================================================
function text = ti92RewriteSymbolicInspectorCalls(text)
  text = char(text);
  searchFrom = 1;
  while searchFrom <= length(text)
    [start, name] = ti92NextInspectorCall(text, searchFrom);
    if isempty(start)
      return
    end
    open = start + find(text(start:end) == '(', 1) - 1;
    close = ti92FindClosingParenthesis(text, open);
    if isempty(close)
      return
    end
    args = ti92SplitArguments(text(open + 1:close - 1));
    [replacement, changed] = ti92InspectorReplacement(name, args);
    if changed
      text = [text(1:start - 1), replacement, text(close + 1:end)];
      searchFrom = 1;
    else
      searchFrom = close + 1;
    end
  end
end

function [start, name] = ti92NextInspectorCall(text, searchFrom)
  names = {'exp4list', 'part', 'left', 'right', 'approx', 'exact', ...
  'getnum', 'getdenom', 'comdenom', ...
  'propfrac', 'tcollect', 'texpand', 'cfactor', 'csolve', 'czeros', 'nsolve', ...
  'stddev', 'variance'};
  names = [names, {'limit', 'taylor', 'arclen', 'nderiv', 'nint', ...
  'fmin', 'fmax', 'd', 'desolve', 'factor', 'expand', 'integrate', ...
  'solve', 'zeros', 'sum', 'product', 'seq'}];
  positions = -inf(size(names));
  for k = 1:numel(names)
    found = regexp(text(searchFrom:end), ...
    ['(?i)(?<![.\w])', names{k}, '\s*\('], 'start');
    if ~isempty(found)
      positions(k) = found(end) + searchFrom - 1;
    end
  end
  [start, index] = max(positions);
  if isinf(start)
    start = [];
    name = '';
  else
    name = names{index};
  end
end

function [replacement, changed] = ti92InspectorReplacement(name, args)
  replacement = '';
  changed = false;
  expected = symbolicArgumentCounts(name);
  if ~any(numel(args) == expected) || ti92InspectorArgumentIsQuoted(args{1})
    return
  end
  expression = strrep(strtrim(args{1}), '''', '''''');
  if any(strcmp(name, {'stddev', 'variance'}))
    replacement = ti92SymbolicStatisticsExpression(name, args);
  elseif strcmp(name, 'part')
    values = {symbolicExpressionArgument(args{1})};
    if numel(args) == 2
      values{2} = strtrim(args{2});
    end
    replacement = ['calculator.Part(', strjoin(values, ', '), ')'];
  elseif strcmp(name, 'exp4list')
    variable = strtrim(args{2});
    if ~isvarname(variable)
      return
    end
    replacement = ['calculator.ExpList(', symbolicExpressionArgument(args{1}), ...
      ', ''', variable, ''')'];
  elseif strcmp(name, 'seq')
    [values, valid] = sequenceArguments(args);
    if ~valid
      return
    end
    replacement = ['calculator.Sequence(', strjoin(values, ', '), ')'];
  elseif any(strcmp(name, {'left', 'right'}))
    if numel(args) ~= 1 || isempty(regexp(args{1}, '<=|>=|~=|!=|=|<|>', 'once'))
      return
    end
    operation = [name, 'side'];
    replacement = ['calculator.Symbolic(''', operation, ''', ', ...
      symbolicExpressionArgument(args{1}), ')'];
  elseif any(strcmp(name, {'solve', 'zeros'}))
    variable = strtrim(args{2});
    if ~validSolveVariables(variable)
      return
    end
    operation = symbolicOperation(name);
    values = {symbolicExpressionArgument(args{1}), quotedArgument(variable), ...
      '''__none__'''};
    replacement = ['calculator.Symbolic(''', operation, ''', ', ...
    strjoin(values, ', '), ')'];
  elseif any(strcmp(name, ...
      {'factor', 'expand', 'integrate', 'sum', 'product', 'approx', 'exact'}))
    operation = symbolicOperation(name);
    [values, valid] = directTransformArguments(name, args);
    if ~valid
      return
    end
    replacement = ['calculator.Symbolic(''', operation, ''', ', ...
    strjoin(values, ', '), ')'];
  elseif any(strcmp(name, ...
      {'limit', 'taylor', 'arclen', 'nderiv', 'nint', 'd', 'desolve'}))
    operation = symbolicOperation(name);
    [values, valid] = calculusArguments(name, args);
    if ~valid
      return
    end
    replacement = ['calculator.Symbolic(''', operation, ''', ', ...
    strjoin(values, ', '), ')'];
  else
    operation = symbolicOperation(name);
    values = {symbolicExpressionArgument(args{1})};
    if numel(args) == 2
      parameter = strtrim(args{2});
      if any(strcmp(name, {'nsolve'}))
        pieces = ti92SplitArguments(strrep(parameter, '=', ','));
        variable = strtrim(pieces{1});
        if numel(pieces) == 2
          values{2} = ['''', variable, ''''];
          values{3} = ['''', strtrim(pieces{2}), ''''];
        else
          values{2} = ['''', variable, ''''];
          values{3} = '''0''';
        end
      else
        values{2} = ['''', parameter, ''''];
      end
    elseif strcmp(name, 'nsolve')
      return
    end
    replacement = ['calculator.Symbolic(''', operation, ''', ', ...
    strjoin(values, ', '), ')'];
  end
  changed = true;
end

function counts = symbolicArgumentCounts(name)
  if any(strcmp(name, {'getnum', 'getdenom', 'tcollect', 'texpand', ...
      'left', 'right', 'approx'}))
    counts = 1;
  elseif any(strcmp(name, {'csolve', 'czeros', 'nsolve', 'exp4list', ...
      'fmin', 'fmax'}))
    counts = 2;
  elseif any(strcmp(name, {'limit', 'taylor'}))
    counts = [3 4];
  elseif any(strcmp(name, {'arclen', 'nint'}))
    counts = 4;
  elseif strcmp(name, 'nderiv') || strcmp(name, 'd')
    counts = [2 3];
  elseif strcmp(name, 'desolve')
    counts = 3;
  elseif any(strcmp(name, {'factor', 'expand'}))
    counts = [1 2];
  elseif strcmp(name, 'exact')
    counts = [1 2];
  elseif any(strcmp(name, {'solve', 'zeros'}))
    counts = 2;
  elseif strcmp(name, 'integrate')
    counts = [2 3 4];
  elseif any(strcmp(name, {'sum', 'product'}))
    counts = 4;
  elseif strcmp(name, 'seq')
    counts = [4 5];
  else
    counts = [1 2];
  end
end

function operation = symbolicOperation(name)
  names = {'getnum', 'getdenom', 'comdenom', 'propfrac', 'tcollect', ...
  'texpand', 'cfactor', 'csolve', 'czeros', 'nsolve', 'limit', ...
  'taylor', 'arclen', 'nderiv', 'nint', 'fmin', 'fmax', 'd', 'desolve', ...
  'factor', 'expand', 'integrate', 'solve', 'zeros', 'sum', 'product', ...
  'left', 'right', 'approx', 'exact'};
  operations = {'numerator', 'denominator', 'commondenominator', ...
  'properfraction', 'trigcollect', 'trigexpand', 'cfactor', ...
  'csolve', 'czeros', 'nsolve', 'limitdirect', 'taylordirect', ...
  'arclen', 'nderiv', 'nint', 'fmin', 'fmax', 'derivativedirect', 'desolve', ...
  'factordirect', 'expanddirect', 'integratedirect', 'solvereal', ...
  'zerosreal', 'sumdirect', 'productdirect', 'leftside', 'rightside', ...
  'approxdirect', 'exactdirect'};
  index = find(strcmp(name, names), 1);
  operation = operations{index};
end

function [values, valid] = calculusArguments(name, args)
  values = {};
  valid = false;
  variable = strtrim(args{2});
  values = {symbolicExpressionArgument(args{1}), quotedArgument(variable)};
  if strcmp(name, 'desolve')
    values{3} = quotedArgument(args{3});
  elseif strcmp(name, 'd')
    if numel(args) == 3
      values{3} = quotedArgument(args{3});
    else
      values{3} = '''1''';
    end
  elseif strcmp(name, 'nderiv')
    if numel(args) == 3
      values{3} = quotedArgument(args{3});
    else
      values{3} = '''0.001''';
    end
  else
    values{3} = quotedArgument(args{3});
    if numel(args) == 4
      values{4} = quotedArgument(args{4});
    else
      values{4} = '''0''';
    end
  end
  valid = true;
end

function value = quotedArgument(argument)
  escaped = strrep(strtrim(argument), '''', '''''');
  value = ['''', escaped, ''''];
end

function value = symbolicExpressionArgument(expression)
  expression = strtrim(expression);
  if startsWith(expression, 'calculator.Symbolic(')
    value = expression;
  else
    escaped = strrep(expression, '''', '''''');
    value = ['''', escaped, ''''];
  end
end

function [values, valid] = directTransformArguments(name, args)
  values = {symbolicExpressionArgument(args{1})};
  valid = true;
  if any(strcmp(name, {'approx', 'exact'}))
    values{2} = '''''';
    values{3} = '''__none__''';
    values{4} = '''__none__''';
    if strcmp(name, 'exact')
      values{3} = '''0''';
      if numel(args) == 2
        values{3} = quotedArgument(args{2});
      end
    end
  elseif any(strcmp(name, {'factor', 'expand'}))
    variable = '';
    if numel(args) == 2
      variable = strtrim(args{2});
      valid = isvarname(variable);
    end
    values{2} = quotedArgument(variable);
    values{3} = '''__none__''';
  else
    variable = strtrim(args{2});
    valid = isvarname(variable);
    values{2} = quotedArgument(variable);
    values{3} = '''__none__''';
    values{4} = '''__none__''';
    if numel(args) >= 3
      values{3} = quotedArgument(args{3});
    end
    if numel(args) == 4
      values{4} = quotedArgument(args{4});
    end
  end
end

function [values, valid] = sequenceArguments(args)
  variable = strtrim(args{2});
  valid = isvarname(variable);
  values = {symbolicExpressionArgument(args{1}), quotedArgument(variable), ...
    quotedArgument(args{3}), quotedArgument(args{4})};
  if numel(args) == 5
    values{5} = quotedArgument(args{5});
  end
end

function valid = validSolveVariables(specification)
  specification = strtrim(specification);
  if isvarname(specification)
    valid = true;
    return
  end
  if ~(startsWith(specification, '{') && endsWith(specification, '}'))
    valid = false;
    return
  end
  items = ti92SplitArguments(specification(2:end - 1));
  valid = ~isempty(items);
  for k = 1:numel(items)
    pieces = ti92SplitArguments(strrep(items{k}, '=', ','));
    valid = valid && ~isempty(pieces) && isvarname(strtrim(pieces{1}));
  end
end

function result = ti92InspectorArgumentIsQuoted(argument)
  argument = strtrim(argument);
  result = ~isempty(argument) && any(argument(1) == ['''' '"']);
end
%=============================================================================
