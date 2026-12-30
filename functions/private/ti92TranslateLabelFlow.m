%=============================================================================
function [used, code] = ti92TranslateLabelFlow(lines)
  used = ti92UsesLabelFlow(lines);
  code = '';
  if ~used
    return
  end
  ti92ValidateLabelLocations(lines);
  [segments, names, targets] = ti92CollectSegments(lines);
  translated = cell(1, numel(segments));
  for k = 1:numel(segments)
    rewritten = ti92RewriteTransfers(segments{k}, names, targets);
    body = ti92TranslateTiBasic(strjoin(rewritten, sprintf('\n')));
    translated{k} = ti92LabelCase(k, body, numel(segments));
  end
  code = ti92LabelProgram(translated);
end

function used = ti92UsesLabelFlow(lines)
  used = false;
  for k = 1:numel(lines)
    lowerLine = lower(strtrim(lines{k}));
    if strcmp(lowerLine, 'lbl') || strcmp(lowerLine, 'goto') || ...
        startsWith(lowerLine, 'lbl ') || startsWith(lowerLine, 'goto ')
      used = true;
      return
    end
  end
end

function ti92ValidateLabelLocations(lines)
  blocks = {};
  for k = 1:numel(lines)
    line = strtrim(lines{k});
    lowerLine = lower(line);
    if strcmp(lowerLine, 'lbl') || startsWith(lowerLine, 'lbl ')
      if ~isempty(blocks)
        error('calculator:Ti:labelLocation', 'Lbl commands must be outside structured blocks.');
      end
    elseif startsWith(lowerLine, 'if ') && endsWith(lowerLine, ' then')
      blocks{end + 1} = 'if';
    elseif startsWith(lowerLine, 'for ')
      blocks{end + 1} = 'for';
    elseif startsWith(lowerLine, 'while ')
      blocks{end + 1} = 'while';
    elseif strcmp(lowerLine, 'loop')
      blocks{end + 1} = 'loop';
    elseif strcmp(lowerLine, 'try')
      blocks{end + 1} = 'try';
    elseif any(strcmp(lowerLine, ...
        {'endif', 'endfor', 'endwhile', 'endloop', 'endtry'}))
      if isempty(blocks)
        error('calculator:Ti:blockSyntaxUnexpectedBlockStatementS', 'Unexpected block statement: %s', line);
      end
      blocks(end) = [];
    end
  end
end

function [segments, names, targets] = ti92CollectSegments(lines)
  segments = {};
  current = {};
  hasInstruction = false;
  names = {};
  targets = [];
  for k = 1:numel(lines)
    line = strtrim(lines{k});
    lowerLine = lower(line);
    if strcmp(lowerLine, 'lbl')
      error('calculator:Ti:labelSyntaxLblRequiresLabelName', 'Lbl requires a label name.');
    elseif startsWith(lowerLine, 'lbl ')
      if hasInstruction
        segments{end + 1} = current;
        current = {};
        hasInstruction = false;
      end
      name = strtrim(line(5:end));
      ti92ValidateLabelName(name, names);
      names{end + 1} = lower(name);
      targets(end + 1) = numel(segments) + 1;
    else
      current{end + 1} = line;
      hasInstruction = hasInstruction || ti92ExecutableLine(line);
    end
  end
  segments{end + 1} = current;
end

function ti92ValidateLabelName(name, names)
  if ~isvarname(name)
    error('calculator:Ti:labelSyntaxInvalidLabelNameS', 'Invalid label name: %s', name);
  end
  if any(strcmp(names, lower(name)))
    error('calculator:Ti:duplicateLabel', 'Duplicate label: %s', name);
  end
end

function tf = ti92ExecutableLine(line)
  tf = ~ti92IsBasicComment(line);
end

function rewritten = ti92RewriteTransfers(lines, names, targets)
  rewritten = lines;
  toolbarLabels = {};
  toolbarTargets = [];
  inToolbar = false;
  for k = 1:numel(lines)
    line = strtrim(lines{k});
    lowerLine = lower(line);
    if strcmp(lowerLine, 'toolbar')
      inToolbar = true;
      toolbarLabels = {};
      toolbarTargets = [];
    elseif inToolbar && startsWith(lowerLine, 'item ')
      args = ti92SplitArguments(strtrim(line(6:end)), ',');
      if numel(args) == 2
        label = strtrim(args{2});
        toolbarLabels{end + 1} = label;
        toolbarTargets(end + 1) = ti92FindLabel(label, names, targets);
      end
    elseif inToolbar && strcmp(lowerLine, 'endtbar')
      rewritten{k} = ti92EncodedToolbarEnd(toolbarLabels, toolbarTargets);
      inToolbar = false;
    elseif strcmp(lowerLine, 'goto')
      error('calculator:Ti:gotoSyntaxGotoRequiresLabelName', 'Goto requires a label name.');
    elseif startsWith(lowerLine, 'goto ')
      target = ti92FindLabel(strtrim(line(6:end)), names, targets);
      rewritten{k} = ti92TransferStatement(target, 'goto');
    elseif startsWith(lowerLine, 'return ')
      expression = ti92BasicExpression(strtrim(line(8:end)));
      rewritten{k} = ['ti92__programHasResult = true; ', ...
      'ti92__programResult = ', expression, '; ', ...
      'ans = ti92__programResult; disp(ans); ', ...
      ti92TransferStatement(0, 'return')];
    elseif strcmp(lowerLine, 'return') || strcmp(lowerLine, 'stop')
      rewritten{k} = ti92TransferStatement(0, 'return');
    end
  end
end

function line = ti92EncodedToolbarEnd(labels, targets)
  values = cell(1, 2 * numel(labels));
  for k = 1:numel(labels)
    values{2 * k - 1} = labels{k};
    values{2 * k} = num2str(targets(k));
  end
  line = ['EndTBarTargets ', strjoin(values, ',')];
end

function target = ti92FindLabel(name, names, targets)
  if ~isvarname(name)
    error('calculator:Ti:gotoSyntaxInvalidGotoLabelS', 'Invalid Goto label: %s', name);
  end
  index = find(strcmp(names, lower(name)), 1);
  if isempty(index)
    error('calculator:Ti:missingLabel', 'Undefined label: %s', name);
  end
  target = targets(index);
end

function statement = ti92TransferStatement(target, reason)
  statement = ['ti92__programCounter = ', num2str(target), '; ', ...
  'error(''calculator:Ti:programTransfer'', ''', reason, ''');'];
end

function code = ti92LabelCase(index, body, segmentCount)
  lines = {['case ', num2str(index)]};
  if ~isempty(body)
    lines{end + 1} = body;
  end
  next = index + 1;
  if next > segmentCount
    next = 0;
  end
  lines{end + 1} = ['ti92__programCounter = ', num2str(next), ';'];
  code = strjoin(lines, sprintf('\n'));
end

function code = ti92LabelProgram(cases)
  lines = {'ti92__programCounter = 1;', 'ti92__programRunning = true;', ...
  'ti92__programHasResult = false;', ...
  'while ti92__programRunning', 'try', 'switch ti92__programCounter'};
  lines = [lines cases {'otherwise', 'ti92__programCounter = 0;', ...
  'end', 'catch ti92__programError', ...
  ['if ~strcmp(ti92__programError.identifier, ', ...
  '''calculator:Ti:programTransfer'')'], ...
  ['clear(''ti92__programCounter'', ''ti92__programRunning''); ', ...
  'rethrow(ti92__programError);'], 'end', 'end', ...
  'ti92__programRunning = ti92__programCounter ~= 0;', 'end', ...
  ['clear(''ti92__programCounter'', ''ti92__programRunning'', ', ...
  '''ti92__programError'', ''ti92__caughtError'');']}];
  code = strjoin(lines, sprintf('\n'));
end
%=============================================================================
