%=============================================================================
function [ok, text, value] = ti92EvaluateExpression(expression, resultMode, digits, numberFormat, complexFormat, angleMode, vectorFormat, varLinkEntries, displayFormat, baseMode)
  if nargin < 2
    resultMode = 'AUTO';
  end
  if nargin < 3
    digits = 12;
  end
  if nargin < 4
    numberFormat = 'Normal';
  end
  if nargin < 5
    complexFormat = 'Rectangular';
  end
  if nargin < 6
    angleMode = 'RAD';
  end
  if nargin < 7
    vectorFormat = 'Rectangular';
  end
  if nargin < 8
    varLinkEntries = struct('name', {}, 'locked', {}, 'archived', {});
  end
  if nargin < 9
    displayFormat = 'Float';
  end
  if nargin < 10
    baseMode = 'Dec';
  end
  expression = strtrim(char(expression));
  [expression, displayInstruction, displaySource] = ...
  ti92ParseDisplayInstruction(expression);
  value = [];
  if isempty(expression)
    ok = false;
    text = 'Empty input.';
    return
  end

  try
    indirectName = localIndirectWriteName(expression, angleMode);
    if ~isempty(indirectName)
      [allowed, message] = ti92VariableWriteAllowed(varLinkEntries, indirectName);
      if ~allowed
        error('calculator:Ti:variableProtected', message);
      end
    end
    expression = ti92RewriteHistoryCalls(expression);
    storedExpression = ti92IsAssignment(expression) || contains(expression, '->') || ...
      startsWith(lower(strtrim(expression)), 'define ');
    symbolicMode = strcmpi(resultMode, 'EXACT') && ~storedExpression;
    expression = ti92NormalizeHomeExpression(expression, angleMode, symbolicMode);
    if ti92IsAssignment(expression)
      name = localAssignmentName(expression);
      [allowed, message] = ti92VariableWriteAllowed(varLinkEntries, name);
      if ~allowed
        error('calculator:Ti:variableProtected', message);
      end
    end
    if ~isempty(displayInstruction)
      if ti92IsAssignment(expression)
        error('calculator:Ti:displayInstructionDisplayInstructionRequiresExpression', 'A display instruction requires an expression, not an assignment.');
      end
      [ok, text, value] = ti92EvaluateDisplayInstruction(expression, ...
      displaySource, displayInstruction, numberFormat, digits, angleMode, ...
      displayFormat);
      return
    end
    if strcmpi(resultMode, 'EXACT') && ~ti92IsAssignment(expression)
      if contains(expression, 'calculator.') || contains(expression, 'ti92') || ...
          contains(expression, 'avgRC(')
        value = evalin('base', expression);
        value = ti92NormalizeBaseValue(value, baseMode);
        text = ti92FormatValue(value, numberFormat, digits, complexFormat, ...
        angleMode, vectorFormat, displayFormat, baseMode);
        assignin('base', 'ans', value);
        ok = true;
        return
      end
      [ok, text] = ti92SymbolicEvaluate(expression, 'evaluate', 'x', '0');
      if ok
        value = text;
        [baseMatched, baseValue] = ti92ExactBaseValue(text, baseMode);
        if baseMatched
          value = baseValue;
          text = ti92FormatValue(value, numberFormat, digits, complexFormat, ...
          angleMode, vectorFormat, displayFormat, baseMode);
        end
        assignin('base', 'ans', value);
      end
      return
    end
    if ti92IsAssignment(expression)
      evalin('base', [expression, ';']);
      name = localAssignmentName(expression);
      value = evalin('base', name);
      normalizedValue = ti92NormalizeBaseValue(value, baseMode);
      if isscalar(value) && ~isequaln(value, normalizedValue)
        assignin('base', name, normalizedValue);
      end
      value = normalizedValue;
      text = ti92FormatValue(value, numberFormat, digits, complexFormat, ...
      angleMode, vectorFormat, displayFormat, baseMode);
    else
      value = evalin('base', expression);
      value = ti92NormalizeBaseValue(value, baseMode);
      text = ti92FormatValue(value, numberFormat, digits, complexFormat, ...
      angleMode, vectorFormat, displayFormat, baseMode);
      assignin('base', 'ans', value);
    end
    ok = true;
  catch e
    ok = false;
    text = e.message;
  end
end

function expression = ti92NormalizeHomeExpression(expression, angleMode, symbolicMode)
  if startsWith(lower(expression), 'define ')
    expression = strtrim(expression(8:end));
  end
  rawArrow = strfind(expression, '->');
  if numel(rawArrow) == 1
    target = strtrim(expression(rawArrow + 2:end));
    if startsWith(target, '#')
      value = ti92BasicExpression(strtrim(expression(1:rawArrow - 1)), ...
      angleMode, symbolicMode);
      nameExpression = ti92IndirectionNameExpression(target, angleMode);
      expression = ['calculator.Indirect(''set'', ', nameExpression, ', ', ...
        value, ')'];
      return
    end
  end
  expression = ti92BasicExpression(expression, angleMode, symbolicMode);
  arrow = strfind(expression, '->');
  if ~isempty(arrow)
    if numel(arrow) ~= 1
      error('calculator:Ti:assignmentAssignmentContainOneStore', 'An assignment must contain one store arrow.');
    end
    value = strtrim(expression(1:arrow(1) - 1));
    target = strtrim(expression(arrow(1) + 2:end));
    if isempty(value) || isempty(target)
      error('calculator:Ti:assignmentStoreAssignmentsRequireValue', 'Store assignments require a value and target.');
    end
    [isFunction, name, parameterNames] = ti92FunctionTarget(target);
    if isFunction
      expression = [name, ' = @(', parameterNames, ') ', value];
      return
    end
    target = regexprep(target, '([A-Za-z][A-Za-z0-9_]*)\[([^\]]+)\]', '$1($2)');
    expression = [target, ' = ', value];
  end
  eq = ti92AssignmentEquals(expression);
  if isempty(eq)
    return
  end
  lhs = strtrim(expression(1:eq - 1));
  rhs = strtrim(expression(eq + 1:end));
  [isFunction, name, parameterNames] = ti92FunctionTarget(lhs);
  if isFunction
    expression = [name, ' = @(', parameterNames, ') ', rhs];
  end
end

function name = localIndirectWriteName(expression, angleMode)
  name = '';
  arrow = strfind(expression, '->');
  if numel(arrow) ~= 1
    return
  end
  target = strtrim(expression(arrow + 2:end));
  if ~startsWith(target, '#')
    return
  end
  nameExpression = ti92IndirectionNameExpression(target, angleMode);
  name = calculator.Indirect('name', evalin('base', nameExpression));
end

function result = ti92IsAssignment(expression)
  result = false;
  eq = ti92AssignmentEquals(expression);
  if isempty(eq)
    return
  end
  lhs = strtrim(expression(1:eq - 1));
  if isvarname(lhs)
    result = true;
    return
  end
  token = regexp(lhs, '^([A-Za-z][A-Za-z0-9_]*)\(.+\)$', 'tokens', 'once');
  result = ~isempty(token) && isvarname(token{1});
end

function name = localAssignmentName(expression)
  eq = ti92AssignmentEquals(expression);
  lhs = strtrim(expression(1:eq - 1));
  paren = strfind(lhs, '(');
  if ~isempty(paren)
    lhs = lhs(1:paren(1) - 1);
  end
  name = strtrim(lhs);
end

function index = ti92AssignmentEquals(expression)
  index = [];
  depth = 0;
  quote = '';
  escapedQuote = 0;
  for position = 1:length(expression)
    current = expression(position);
    if ~isempty(quote)
      if position == escapedQuote
        escapedQuote = 0;
      elseif current == quote
        if quote == '''' && position < length(expression) && ...
            expression(position + 1) == ''''
          escapedQuote = position + 1;
        else
          quote = '';
        end
      end
      continue
    elseif any(current == ['''' '"'])
      quote = current;
      continue
    elseif any(current == '([{')
      depth = depth + 1;
      continue
    elseif any(current == ')]}')
      depth = max(0, depth - 1);
      continue
    elseif current ~= '=' || depth ~= 0
      continue
    end
    previous = '';
    following = '';
    if position > 1
      previous = expression(position - 1);
    end
    if position < length(expression)
      following = expression(position + 1);
    end
    if ~contains('<>~=', previous) && ~strcmp(following, '=')
      index(end + 1) = position;
    end
  end
  if numel(index) ~= 1
    index = [];
  end
end

function [result, name, parameterNames] = ti92FunctionTarget(target)
  result = false;
  name = '';
  parameterNames = '';
  token = regexp(strtrim(target), ...
  '^([A-Za-z][A-Za-z0-9_]*)\(([A-Za-z][A-Za-z0-9_]*(\s*,\s*[A-Za-z][A-Za-z0-9_]*)*)\)$', ...
  'tokens', 'once');
  if isempty(token)
    return
  end
  name = token{1};
  parameterNames = regexprep(token{2}, '\s+', '');
  result = true;
end
%=============================================================================
