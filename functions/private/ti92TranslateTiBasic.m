%=============================================================================
function code = ti92TranslateTiBasic(source)
  lines = ti92NormalizeBasicLines(ti92SplitLines(source));
  [lines, subprogramNames] = ti92ExtractSubprograms(lines);
  [usesLabelFlow, code] = ti92TranslateLabelFlow(lines);
  if usesLabelFlow
    return
  end
  lines = ti92ExpandSingleLineIf(lines);
  output = {};
  blocks = {};
  for k = 1:numel(lines)
    line = strtrim(lines{k});
    if isempty(line)
      continue
    end
    lowerLine = lower(line);
    if ~ti92IsBasicComment(line)
      ti92RejectUnsupportedFeatures(line);
    end
    [ioHandled, ioStatements, blocks] = ...
    ti92TranslateIoStatement(line, blocks);
    if ioHandled
      output = [output ioStatements];
      continue
    elseif ti92IsBasicComment(line)
      markerLength = 1;
      if startsWith(line, '//')
        markerLength = 2;
      end
      output{end + 1} = ['% ', strtrim(line(markerLength + 1:end))];
    elseif startsWith(lowerLine, 'elseif ')
      ti92RequireBlock(blocks, 'if', line);
      condition = strtrim(line(8:end));
      if endsWith(lower(condition), ' then')
        condition = strtrim(condition(1:end - 5));
      end
      output{end + 1} = ['elseif ', ti92BasicCondition(condition)];
    elseif startsWith(lowerLine, 'if ')
      condition = strtrim(line(4:end));
      if endsWith(lower(condition), ' then')
        condition = strtrim(condition(1:end - 5));
      end
      output{end + 1} = ['if ', ti92BasicCondition(condition)];
      blocks{end + 1} = 'if';
    elseif strcmp(lowerLine, 'else')
      if isempty(blocks) || ~any(strcmp(blocks{end}, {'if', 'try'}))
        error('calculator:Ti:blockSyntaxElseRequiresOpenIf', 'Else requires an open If or Try block.');
      end
      if ~isempty(blocks) && strcmp(blocks{end}, 'try')
        output{end + 1} = 'catch ti92__caughtError';
        output{end + 1} = ['if any(strcmp(ti92__caughtError.identifier, ', ...
        '{''calculator:Ti:programTransfer'', ', ...
        '''calculator:Ti:subprogramReturn''})); ', ...
        'rethrow(ti92__caughtError); end'];
        output{end + 1} = ['errornum = calculator.ErrorNumber(ti92__caughtError); ', ...
        'assignin(''base'', ''errornum'', errornum);'];
      else
        output{end + 1} = 'else';
      end
    elseif any(strcmp(lowerLine, {'endif', 'endfor', 'endwhile', 'endloop', 'endtry'}))
      expected = strrep(lowerLine, 'end', '');
      ti92RequireBlock(blocks, expected, line);
      output{end + 1} = 'end';
      blocks(end) = [];
    elseif startsWith(lowerLine, 'for ')
      output{end + 1} = ti92ForStatement(strtrim(line(5:end)));
      blocks{end + 1} = 'for';
    elseif startsWith(lowerLine, 'while ')
      output{end + 1} = ['while ', ti92BasicCondition(strtrim(line(7:end)))];
      blocks{end + 1} = 'while';
    elseif strcmp(lowerLine, 'loop')
      output{end + 1} = 'while true';
      blocks{end + 1} = 'loop';
    elseif strcmp(lowerLine, 'try')
      output{end + 1} = 'try';
      blocks{end + 1} = 'try';
    elseif strcmp(lowerLine, 'exit')
      output{end + 1} = 'break';
    elseif strcmp(lowerLine, 'cycle')
      output{end + 1} = 'continue';
    elseif strcmp(lowerLine, 'clrerr')
      output{end + 1} = 'errornum = 0; assignin(''base'', ''errornum'', 0);';
    elseif strcmp(lowerLine, 'passerr')
      output{end + 1} = ['if exist(''errornum'', ''var'') && errornum ~= 0 && ', ...
      'exist(''ti92__caughtError'', ''var''); rethrow(ti92__caughtError); end'];
    elseif startsWith(lowerLine, 'lu ') || startsWith(lowerLine, 'qr ')
      output{end + 1} = ti92FactorizationStatement(line);
    elseif ti92EndsWithDisplayInstruction(line)
      output{end + 1} = ti92BasicDisplayStatement(line);
    elseif contains(line, '->')
      output{end + 1} = ti92Assignment(line, subprogramNames);
    elseif ti92IsBasicApplicationStatement(lowerLine)
      output{end + 1} = ti92BasicSystemStatement(line);
    elseif strcmp(lowerLine, 'newprob')
      output{end + 1} = 'calculator.System(''newprob'');';
    elseif startsWith(lowerLine, 'clrlist ')
      output{end + 1} = ti92ClearListStatement(strtrim(line(9:end)));
    elseif startsWith(lowerLine, 'sorta ')
      output{end + 1} = ti92SortStatement(strtrim(line(7:end)), 'ascend');
    elseif startsWith(lowerLine, 'sortd ')
      output{end + 1} = ti92SortStatement(strtrim(line(7:end)), 'descend');
    elseif startsWith(lowerLine, 'fill ')
      output{end + 1} = ti92FillStatement(strtrim(line(6:end)));
    elseif startsWith(lowerLine, 'define ')
      output{end + 1} = ti92DefineStatement(strtrim(line(8:end)));
    elseif startsWith(lowerLine, 'local ')
      output{end + 1} = ti92LocalStatement(strtrim(line(7:end)));
    elseif startsWith(lowerLine, 'return ')
      expression = ti92BasicExpression(strtrim(line(8:end)));
      output{end + 1} = ['ans = ', expression, '; disp(ans); return;'];
    elseif strcmp(lowerLine, 'return') || strcmp(lowerLine, 'stop')
      output{end + 1} = 'return';
    elseif startsWith(lowerLine, 'pause')
      output = [output ti92PauseStatements(line)];
    elseif strcmp(lowerLine, 'clrhome')
      output{end + 1} = 'calculator.System(''clearhome'');';
    elseif startsWith(lowerLine, 'randseed ')
      output{end + 1} = ['rng(', ti92BasicExpression(strtrim(line(10:end))), ');'];
    elseif startsWith(lowerLine, 'sendcalc ') || startsWith(lowerLine, 'sendchat ')
      name = strtrim(line(10:end));
      if ~isvarname(name)
        error('calculator:Ti:linkVariableInvalidProgramLinkVariable', 'Invalid program link variable.');
      end
      output{end + 1} = ['SendCalc(', name, ');'];
    elseif startsWith(lowerLine, 'getcalc ')
      name = strtrim(line(9:end));
      if ~isvarname(name)
        error('calculator:Ti:linkVariableInvalidProgramLinkVariable', 'Invalid program link variable.');
      end
      output{end + 1} = [name, ' = GetCalc();'];
    elseif any(strcmp(lowerLine, {'prgm', 'endprgm', 'func', 'endfunc'}))
      continue
    else
      output{end + 1} = ti92TerminateStatement(line);
    end
  end
  if ~isempty(blocks)
    error('calculator:Ti:blockSyntaxUnclosedSBlock', 'Unclosed %s block.', blocks{end});
  end
  code = strjoin(output, sprintf('\n'));
end

function result = ti92EndsWithDisplayInstruction(line)
  [unused, operation] = ti92ParseDisplayInstruction(line);
  result = ~isempty(operation);
end

function statement = ti92BasicDisplayStatement(line)
  [expression, operation] = ti92ParseDisplayInstruction(line);
  if contains(expression, '->')
    error('calculator:Ti:displayInstructionDisplayInstructionRequiresExpression', 'A display instruction requires an expression, not an assignment.');
  end
  angleMode = ti92BasicAngleMode();
  expression = ti92BasicExpression(expression, angleMode);
  statement = ['calculator.DisplayInstruction(''', operation, ''', ', ...
    expression, ', ''', angleMode, ''');'];
end

function ti92RequireBlock(blocks, expected, line)
  if isempty(blocks) || ~strcmp(blocks{end}, expected)
    error('calculator:Ti:blockSyntaxUnexpectedBlockStatementS', 'Unexpected block statement: %s', line);
  end
end

function statement = ti92Assignment(line, subprogramNames)
  arrow = strfind(line, '->');
  if numel(arrow) ~= 1
    error('calculator:Ti:assignmentInvalidAssignmentS', 'Invalid assignment: %s', line);
  end
  value = ti92BasicExpression(strtrim(line(1:arrow - 1)));
  target = strtrim(line(arrow + 2:end));
  if startsWith(target, '#')
    nameExpression = ti92IndirectionNameExpression(target);
    statement = ['calculator.Indirect(''set'', ', nameExpression, ', ', value, ');'];
    return
  end
  name = ti92IndexedExpression(target);
  if any(strcmp(ti92GraphSystemNames(), lower(name)))
    statement = ['calculator.System(''setgraphvar'', ''', lower(name), ''', ', ...
    value, ');'];
    return
  end
  guard = ti92BasicAssignmentGuard(name);
  sync = ti92BasicAssignmentSync(name);
  if isvarname(name) && (ti92CallsSubprogram(value, subprogramNames) || ...
    contains(value, 'calculator.Expr('))
    statement = [guard, name, ' = ', value, '; assignin(''base'', ''', name, ...
    ''', ', name, ');', sync];
  else
    statement = [guard, name, ' = ', value, ';', sync];
  end
end

function tf = ti92CallsSubprogram(expression, names)
  tf = false;
  for k = 1:numel(names)
    pattern = ['(?i)(?<![.\w])', names{k}, '\s*\('];
    if ~isempty(regexp(expression, pattern, 'once'))
      tf = true;
      return
    end
  end
end

function statement = ti92LocalStatement(payload)
  names = ti92SplitArguments(payload, ',');
  quoted = cell(1, numel(names));
  for k = 1:numel(names)
    name = strtrim(names{k});
    if ~isvarname(name)
      error('calculator:Ti:localName', 'Invalid Local variable: %s', name);
    end
    quoted{k} = ['''', name, ''''];
  end
  statement = ['clear(', strjoin(quoted, ','), ');'];
end

function statement = ti92ClearListStatement(payload)
  names = ti92SplitArguments(payload, ',');
  quoted = cell(1, numel(names));
  for k = 1:numel(names)
    name = strtrim(names{k});
    if ~isvarname(name)
      error('calculator:Ti:listName', 'Invalid list name: %s', name);
    end
    quoted{k} = ['''', name, ''''];
  end
  statement = ['clear(', strjoin(quoted, ','), ');'];
end

function statement = ti92SortStatement(payload, direction)
  names = ti92SplitArguments(payload, ',');
  if isempty(names)
    error('calculator:Ti:sortSyntax', 'Invalid sort statement: %s', payload);
  end
  guards = cell(size(names));
  assignments = cell(size(names));
  for k = 1:numel(names)
    names{k} = strtrim(names{k});
    if ~isvarname(names{k})
      error('calculator:Ti:sortSyntax', 'Invalid sort statement: %s', payload);
    end
    guards{k} = ti92BasicAssignmentGuard(names{k});
    assignments{k} = [names{k}, ' = ti92__sorted{', num2str(k), '};', ...
      ti92BasicAssignmentSync(names{k})];
  end
  call = ['calculator.Sort(''', direction, ''', ', strjoin(names, ', '), ')'];
  statement = [strjoin(guards, ''), 'ti92__sorted = ', call, '; ', ...
    strjoin(assignments, ' '), ' clear(''ti92__sorted'');'];
end

function statement = ti92FillStatement(payload)
  args = ti92SplitArguments(payload, ',');
  if numel(args) ~= 2 || ~isvarname(strtrim(args{2}))
    error('calculator:Ti:fillSyntax', 'Invalid Fill statement: %s', payload);
  end
  name = strtrim(args{2});
  value = ti92BasicExpression(strtrim(args{1}));
  statement = [name, ' = repmat(', value, ', size(', name, '));'];
end

function statement = ti92FactorizationStatement(line)
  separator = find(isspace(line), 1);
  operation = lower(strtrim(line(1:separator - 1)));
  args = ti92SplitArguments(strtrim(line(separator + 1:end)), ',');
  outputCount = 2 + strcmp(operation, 'lu');
  expected = 1 + outputCount;
  if numel(args) < expected || numel(args) > expected + 1
    error('calculator:Ti:factorizationSyntax', 'Invalid %s statement: %s', upper(operation), line);
  end
  names = cell(1, outputCount);
  for k = 1:outputCount
    names{k} = strtrim(args{k + 1});
    if ~isvarname(names{k})
      error('calculator:Ti:factorizationName', 'Invalid matrix variable name: %s', names{k});
    end
  end
  call = ['calculator.Matrix(''', operation, ''', ', ...
    ti92BasicExpression(strtrim(args{1}))];
  if numel(args) > expected
    call = [call, ', ', ti92BasicExpression(strtrim(args{end}))];
  end
  call = [call, ')'];
  pieces = cell(1, outputCount);
  for k = 1:outputCount
    pieces{k} = [ti92BasicAssignmentGuard(names{k}), names{k}, ...
      ' = ti92__factorization{', num2str(k), '};', ...
      ti92BasicAssignmentSync(names{k})];
  end
  statement = ['ti92__factorization = ', call, '; ', ...
    strjoin(pieces, ' '), ' clear(''ti92__factorization'');'];
end

function statement = ti92ForStatement(payload)
  parts = strsplit(payload, ',');
  if numel(parts) == 3
    statement = ['for ', strtrim(parts{1}), ' = ', strtrim(parts{2}), ':', strtrim(parts{3})];
  elseif numel(parts) == 4
    statement = ['for ', strtrim(parts{1}), ' = ', strtrim(parts{2}), ':', ...
    strtrim(parts{4}), ':', strtrim(parts{3})];
  else
    error('calculator:Ti:forSyntax', 'Invalid For statement: %s', payload);
  end
end

function statement = ti92DefineStatement(payload)
  equal = strfind(payload, '=');
  if isempty(equal)
    error('calculator:Ti:defineSyntaxInvalidDefineStatementS', 'Invalid Define statement: %s', payload);
  end
  signature = strtrim(payload(1:equal(1) - 1));
  expression = strtrim(payload(equal(1) + 1:end));
  open = strfind(signature, '(');
  close = strfind(signature, ')');
  if isempty(open) || isempty(close)
    error('calculator:Ti:defineSyntaxInvalidFunctionSignatureS', 'Invalid function signature: %s', signature);
  end
  name = strtrim(signature(1:open(1) - 1));
  parameterNames = signature(open(1) + 1:close(end) - 1);
  statement = [name, ' = @(', parameterNames, ') ', expression, ';'];
end

function statements = ti92PauseStatements(line)
  payload = strtrim(line(6:end));
  if isempty(payload)
    statements = {'pause;'};
  else
    statements = {['disp(', ti92BasicExpression(payload), ');'], 'pause;'};
  end
end

function statement = ti92TerminateStatement(line)
  if endsWith(line, ';')
    statement = line;
  else
    statement = [line, ';'];
  end
end
%=============================================================================
