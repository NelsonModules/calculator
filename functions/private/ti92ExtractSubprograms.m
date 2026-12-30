%=============================================================================
function [output, subprogramNames] = ti92ExtractSubprograms(lines)
  output = {};
  subprogramNames = {};
  index = 1;
  while index <= numel(lines)
    line = strtrim(lines{index});
    token = ti92DefinitionToken(line);
    if isempty(token)
      output{end + 1} = lines{index};
      index = index + 1;
      continue
    end
    [body, lastIndex] = ti92DefinitionBody(lines, index, token{3});
    output{end + 1} = ti92DefinitionStatement(token, body);
    subprogramNames{end + 1} = token{1};
    index = lastIndex + 1;
  end
  output = output(:);
end

function token = ti92DefinitionToken(line)
  token = regexpi(line, ...
  '^define\s+([A-Za-z][A-Za-z0-9_]*)\s*\(([^)]*)\)\s*=\s*(prgm|func)\s*$', ...
  'tokens', 'once');
end

function [body, lastIndex] = ti92DefinitionBody(lines, firstIndex, kind)
  body = {};
  depth = 1;
  lastIndex = 0;
  endToken = ['end', lower(kind)];
  for k = firstIndex + 1:numel(lines)
    line = strtrim(lines{k});
    nested = ti92DefinitionToken(line);
    if ~isempty(nested) && strcmpi(nested{3}, kind)
      depth = depth + 1;
    elseif strcmpi(line, endToken)
      depth = depth - 1;
      if depth == 0
        lastIndex = k;
        return
      end
    end
    body{end + 1} = lines{k};
  end
  error('calculator:Ti:subprogramSyntax', 'Missing %s for internal subprogram.', endToken);
end

function statement = ti92DefinitionStatement(token, body)
  name = token{1};
  parameterText = strtrim(token{2});
  kind = lower(token{3});
  parameters = ti92DefinitionParameters(parameterText);
  [isPure, expression] = ti92PureFunctionExpression(body, kind);
  parameterList = strjoin(parameters, ',');
  if isPure
    statement = [name, ' = @(', parameterList, ') ', expression, ';'];
    return
  end
  source = strjoin(body, sprintf('\n'));
  sourceCodes = strtrim(sprintf('%d ', double(source)));
  quoted = cell(1, numel(parameters));
  for k = 1:numel(parameters)
    quoted{k} = ['''', parameters{k}, ''''];
  end
  names = ['{', strjoin(quoted, ','), '}'];
  values = ['{', parameterList, '}'];
  statement = [name, ' = @(', parameterList, ') calculator.Run(char([', ...
  sourceCodes, ']), ', names, ', ', values, ', ''', kind, ''');'];
end

function [isPure, expression] = ti92PureFunctionExpression(body, kind)
  isPure = false;
  expression = '';
  if ~strcmp(kind, 'func')
    return
  end
  instructions = {};
  for k = 1:numel(body)
    line = strtrim(body{k});
    if ti92IsBasicComment(line)
      continue
    end
    instructions{end + 1} = line;
  end
  if numel(instructions) == 1 && startsWith(lower(instructions{1}), 'return ')
    expression = ti92BasicExpression(strtrim(instructions{1}(8:end)));
    isPure = true;
  end
end

function parameters = ti92DefinitionParameters(text)
  if isempty(text)
    parameters = {};
    return
  end
  parameters = ti92SplitArguments(text, ',');
  normalized = cell(1, numel(parameters));
  for k = 1:numel(parameters)
    name = strtrim(parameters{k});
    if ~isvarname(name)
      error('calculator:Ti:subprogramParameterInvalidSubprogramParameterS', 'Invalid subprogram parameter: %s', name);
    end
    if any(strcmpi(normalized(1:k - 1), name))
      error('calculator:Ti:subprogramParameterDuplicateSubprogramParameterS', 'Duplicate subprogram parameter: %s', name);
    end
    normalized{k} = name;
  end
  parameters = normalized;
end
%=============================================================================
