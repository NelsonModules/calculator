%=============================================================================
function [handled, statements, blocks] = ti92TranslateIoStatement(line, blocks)
  handled = true;
  statements = {};
  lowerLine = lower(strtrim(line));
  if strcmp(lowerLine, 'disp')
    statements = {'calculator.IO(''render'');'};
  elseif startsWith(lowerLine, 'disp ')
    statements = ti92IoDisplayStatements(strtrim(line(6:end)));
  elseif startsWith(lowerLine, 'prompt ')
    statements = ti92IoPromptStatements(strtrim(line(8:end)));
  elseif startsWith(lowerLine, 'inputstr ')
    statements = {ti92IoInputStatement(line, 'inputstr', true)};
  elseif startsWith(lowerLine, 'input ')
    statements = {ti92IoInputStatement(line, 'input', false)};
  elseif startsWith(lowerLine, 'request ')
    statements = {ti92IoInputStatement(line, 'request', true)};
  elseif startsWith(lowerLine, 'popup ')
    statements = {ti92IoPopupStatement(line, 'popup', false)};
  elseif startsWith(lowerLine, 'output ')
    statements = {ti92IoOutputStatement(line)};
  elseif startsWith(lowerLine, 'text ')
    expression = ti92BasicExpression(strtrim(line(6:end)));
    statements = {['calculator.IO(''text'', ', expression, ');']};
  elseif strcmp(lowerLine, 'clrio') || strcmp(lowerLine, 'clrzo')
    statements = {'calculator.IO(''clear'');'};
  elseif any(strcmp(lowerLine, {'disphome', 'dispg', 'disptbl'}))
    screen = strrep(lowerLine, 'disp', '');
    statements = {['calculator.Display(''', screen, ''');']};
  elseif strcmp(lowerLine, 'dialog')
    blocks{end + 1} = 'dialog';
    statements = {'calculator.IO(''dialog'', ''TI-92 Program'');'};
  elseif strcmp(lowerLine, 'toolbar')
    blocks{end + 1} = 'toolbar';
    statements = {'calculator.Menu(''begin'', ''toolbar'');'};
  elseif strcmp(lowerLine, 'custom')
    blocks{end + 1} = 'custom';
    statements = {'calculator.Menu(''begin'', ''custom'');'};
  elseif strcmp(lowerLine, 'enddlog')
    ti92RequireIoBlock(blocks, 'dialog', line);
    blocks(end) = [];
    statements = {'assignin(''base'', ''ok'', 1);'};
  elseif strcmp(lowerLine, 'endtbar')
    ti92RequireIoBlock(blocks, 'toolbar', line);
    blocks(end) = [];
    statements = {'calculator.Menu(''finish'');'};
  elseif startsWith(lowerLine, 'endtbartargets ')
    ti92RequireIoBlock(blocks, 'toolbar', line);
    blocks(end) = [];
    statements = {ti92ToolbarTransferStatement(strtrim(line(16:end)))};
  elseif strcmp(lowerLine, 'endcustm')
    ti92RequireIoBlock(blocks, 'custom', line);
    blocks(end) = [];
    statements = {'calculator.Menu(''finish'');'};
  elseif strcmp(lowerLine, 'custmon') || strcmp(lowerLine, 'custmoff')
    enabled = strcmp(lowerLine, 'custmon');
    statements = {['calculator.Menu(''enable'', ', lower(mat2str(enabled)), ');']};
  elseif startsWith(lowerLine, 'title ')
    statements = {ti92IoTitleStatement(line, blocks)};
  elseif startsWith(lowerLine, 'item ')
    statements = {ti92IoItemStatement(line, blocks)};
  elseif startsWith(lowerLine, 'dropdown ')
    ti92RequireContainingIoBlock(blocks, 'dialog', line);
    statements = {ti92IoPopupStatement(line, 'dropdown', true)};
  else
    handled = false;
  end
end

function statement = ti92IoTitleStatement(line, blocks)
  block = ti92CurrentIoBlock(blocks, line);
  args = ti92SplitArguments(strtrim(line(7:end)), ',');
  if strcmp(block, 'dialog')
    if numel(args) ~= 1
      error('calculator:Ti:titleSyntaxDialogTitleRequiresOne', 'Dialog Title requires one value.');
    end
    statement = ['calculator.IO(''title'', ', ti92BasicExpression(args{1}), ');'];
  else
    if numel(args) < 1 || numel(args) > 2
      error('calculator:Ti:titleSyntaxMenuTitleAcceptsText', 'Menu Title accepts text and an optional label.');
    end
    statement = ['calculator.Menu(''title'', ', ti92BasicExpression(args{1})];
    if numel(args) == 2
      statement = [statement, ', ''', ti92MenuLabel(args{2}, 'Title'), ''''];
    end
    statement = [statement, ');'];
  end
end

function statement = ti92IoItemStatement(line, blocks)
  block = ti92CurrentIoBlock(blocks, line);
  if strcmp(block, 'dialog')
    error('calculator:Ti:itemBlock', 'Item requires a Toolbar or Custom block.');
  end
  args = ti92SplitArguments(strtrim(line(6:end)), ',');
  if strcmp(block, 'toolbar') && numel(args) ~= 2
    error('calculator:Ti:itemSyntaxToolbarItemRequiresText', 'Toolbar Item requires text and a label.');
  elseif strcmp(block, 'custom') && numel(args) ~= 1
    error('calculator:Ti:itemSyntaxCustomItemAcceptsText', 'Custom Item accepts text without a label.');
  end
  statement = ['calculator.Menu(''item'', ', ti92BasicExpression(args{1})];
  if numel(args) == 2
    statement = [statement, ', ''', ti92MenuLabel(args{2}, 'Item'), ''''];
  end
  statement = [statement, ');'];
end

function block = ti92CurrentIoBlock(blocks, line)
  candidates = {'dialog', 'toolbar', 'custom'};
  indices = find(ismember(blocks, candidates));
  if isempty(indices)
    error('calculator:Ti:blockSyntaxSRequiresDialogToolbar', '%s requires a Dialog, Toolbar, or Custom block.', strtrim(line));
  end
  block = blocks{indices(end)};
end

function label = ti92MenuLabel(value, command)
  label = strtrim(value);
  if ~isvarname(label)
    error('calculator:Ti:menuLabel', 'Invalid %s label: %s', command, label);
  end
end

function statement = ti92ToolbarTransferStatement(payload)
  args = ti92SplitArguments(payload, ',');
  if mod(numel(args), 2) ~= 0
    error('calculator:Ti:toolbarTargets', 'Invalid Toolbar target list.');
  end
  parts = {'ti92__menuTarget = calculator.Menu(''finish'');'};
  for k = 1:2:numel(args)
    prefix = 'if';
    if k > 1
      prefix = 'elseif';
    end
    parts{end + 1} = [prefix, ' strcmpi(ti92__menuTarget, ''', ...
    args{k}, '''); ti92__programCounter = ', args{k + 1}, '; ', ...
    'error(''calculator:Ti:programTransfer'', ''toolbar'');'];
  end
  parts{end + 1} = 'end';
  statement = strjoin(parts, ' ');
end

function statements = ti92IoDisplayStatements(payload)
  values = ti92SplitArguments(payload, ',');
  statements = cell(1, numel(values));
  for k = 1:numel(values)
    expression = ti92BasicExpression(strtrim(values{k}));
    statements{k} = ['calculator.IO(''disp'', ', expression, ');'];
  end
end

function statements = ti92IoPromptStatements(payload)
  names = ti92SplitArguments(payload, ',');
  statements = cell(1, numel(names));
  for k = 1:numel(names)
    name = strtrim(names{k});
    ti92ValidateIoName(name, 'Prompt');
    statements{k} = [name, ' = calculator.Input(''', name, ''', ''', name, ''', false);'];
  end
end

function statement = ti92IoInputStatement(line, command, asString)
  payload = strtrim(line(length(command) + 2:end));
  args = ti92SplitArguments(payload, ',');
  if isempty(args) || numel(args) > 2
    error('calculator:Ti:inputSyntax', 'Invalid %s statement.', command);
  end
  name = strtrim(args{end});
  ti92ValidateIoName(name, command);
  prompt = ['''', name, ''''];
  if numel(args) == 2
    prompt = ti92BasicExpression(strtrim(args{1}));
  end
  stringFlag = lower(mat2str(logical(asString)));
  statement = [name, ' = calculator.Input(''', name, ''', ', prompt, ...
  ', ', stringFlag, ');'];
end

function statement = ti92IoPopupStatement(line, command, hasTitle)
  payload = strtrim(line(length(command) + 2:end));
  args = ti92SplitArguments(payload, ',');
  expected = 2 + double(hasTitle);
  if numel(args) ~= expected
    error('calculator:Ti:popupSyntax', 'Invalid %s statement.', command);
  end
  offset = double(hasTitle);
  title = '''Select item''';
  if hasTitle
    title = ti92BasicExpression(strtrim(args{1}));
  end
  items = ti92BasicExpression(strtrim(args{1 + offset}));
  name = strtrim(args{2 + offset});
  ti92ValidateIoName(name, command);
  statement = [name, ' = calculator.Popup(', items, ', ''', name, ''', ', title, ');'];
end

function statement = ti92IoOutputStatement(line)
  args = ti92SplitArguments(strtrim(line(8:end)), ',');
  if numel(args) < 3
    error('calculator:Ti:outputSyntax', 'Invalid output statement: %s', line);
  end
  row = ti92BasicExpression(strtrim(args{1}));
  column = ti92BasicExpression(strtrim(args{2}));
  value = ti92BasicExpression(strtrim(args{3}));
  statement = ['calculator.IO(''output'', ', row, ', ', column, ', ', value, ');'];
end

function ti92ValidateIoName(name, command)
  if ~isvarname(name)
    error('calculator:Ti:inputName', 'Invalid %s variable: %s', command, name);
  end
end

function ti92RequireIoBlock(blocks, expected, line)
  if isempty(blocks) || ~strcmp(blocks{end}, expected)
    error('calculator:Ti:blockSyntaxUnexpectedBlockStatementS', 'Unexpected block statement: %s', line);
  end
end

function ti92RequireContainingIoBlock(blocks, expected, line)
  if ~any(strcmp(blocks, expected))
    error('calculator:Ti:blockSyntaxSRequiresDialogBlock', '%s requires a Dialog block.', strtrim(line));
  end
end
%=============================================================================
