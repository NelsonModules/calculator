%=============================================================================
% <--ADV-CLI MODE-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
testTi92LinkTransfer();
%=============================================================================
function testTi92LinkTransfer()
  names = {'ti92_send_a', 'ti92_send_b', 'ti92_send_f', ...
    'ti92_send_a_2', 'ti92_received'};
  clearLinkVariables(names);
  portFile = ti92LinkPortFile();
  if isfile(portFile)
    delete(portFile);
  end
  assignin('base', 'ti92_send_a', [1 2 3]);
  assignin('base', 'ti92_send_b', 'notes');
  assignin('base', 'ti92_send_f', @(x) x + 1);
  fig = Ti('Visible', 'off');
  state = ti92RefreshLinkControls(fig.UserData, 'Test transfer.');
  fig.UserData = state;
  assert_istrue(contains(state.controls.linkTitle.Text, 'variables'));
  assert_isequal(state.controls.linkConflict.Items, {'Overwrite', 'Skip', 'Rename'});

  feval(state.controls.linkSelectAllButton.ButtonPushedFcn, ...
    state.controls.linkSelectAllButton, []);
  state = fig.UserData;
  selected = ti92SelectedLinkNames(state);
  assert_istrue(all(ismember(names(1:3), selected)));
  feval(state.controls.linkClearButton.ButtonPushedFcn, ...
    state.controls.linkClearButton, []);
  state = fig.UserData;
  assert_istrue(isempty(ti92SelectedLinkNames(state)));

  index = find(strcmp({state.varLinkEntries.name}, 'ti92_send_a'), 1);
  state.varLinkEntries(index).folder = 'work';
  state.varLinkEntries(index).locked = true;
  state.varLinkEntries(index).archived = true;
  state.varLinkFolders{end + 1} = 'work';
  [package, state] = ti92CreateLinkPackage(state, names(1:3), false);
  assert_isequal(package.format, 'N92-LINK');
  assert_isequal(package.kind, 'selection');
  assert_isequal(numel(package.variables), 3);
  assert_isequal(package.variables(1).folder, 'work');
  assert_istrue(package.variables(1).locked && package.variables(1).archived);
  assert_isequal(package.variables(1).value, [1 2 3]);
  assert_isequal(package.variables(3).value.ti92StoredType, 'function_handle');

  root = fileparts(fileparts(nfilename('fullpath')));
  filename = fullfile(tempdir(), 'ti92_link_test.nlnk');
  ti92WriteLinkFile(filename, package);
  loaded = ti92ReadLinkFile(filename);
  assert_isequal(loaded.variables(2).value, 'notes');

  clearLinkVariables(names(1:3));
  [state, report] = ti92ApplyLinkPackage(state, loaded, 'Overwrite', true);
  assert_isequal(report.imported, 3);
  assert_isequal(report.skipped, 0);
  assert_isequal(evalin('base', 'ti92_send_a'), [1 2 3]);
  assert_isequal(evalin('base', 'ti92_send_b'), 'notes');
  assert_isequal(evalin('base', 'ti92_send_f(4)'), 5);
  index = find(strcmp({state.varLinkEntries.name}, 'ti92_send_a'), 1);
  assert_isequal(state.varLinkEntries(index).folder, 'work');
  assert_istrue(state.varLinkEntries(index).archived);

  assignin('base', 'ti92_send_a', 99);
  singlePackage = loaded;
  singlePackage.variables = loaded.variables(1);
  [state, report] = ti92ApplyLinkPackage(state, singlePackage, 'Overwrite', true);
  assert_isequal(report.skipped, 1);
  assert_isequal(evalin('base', 'ti92_send_a'), 99);
  [state, report] = ti92ApplyLinkPackage(state, singlePackage, 'Rename', false);
  assert_isequal(report.imported, 1);
  assert_isequal(report.renamed, 1);
  assert_isequal(evalin('base', 'ti92_send_a_2'), [1 2 3]);
  index = find(strcmp({state.varLinkEntries.name}, 'ti92_send_a_2'), 1);
  assert_isequal(state.varLinkEntries(index).folder, state.currentFolder);

  [command, arguments] = ti92ParseLinkCommand('SendCalc(ti92_send_b)');
  assert_isequal(command, 'sendcalc');
  assert_isequal(arguments, {'ti92_send_b'});
  [handled, state, ok, text, value] = ...
    ti92LinkCommand(state, 'SendCalc(ti92_send_b)');
  assert_istrue(handled && ok, text);
  assert_isequal(value, 'notes');
  assert_istrue(isfile(portFile));
  [handled, state, ok, text, value] = ...
    ti92LinkCommand(state, 'GetCalc(ti92_received)');
  assert_istrue(handled && ok, text);
  assert_isequal(value, 'notes');
  assert_isequal(evalin('base', 'ti92_received'), 'notes');
  assert_isfalse(isfile(portFile));

  program = {'41->msg', 'SendCalc msg', '0->msg', ...
    'GetCalc msg', 'Return msg'};
  [ok, output, translated] = ti92ExecuteProgram(program, 'TI-BASIC');
  assert_istrue(ok, output);
  assert_istrue(contains(translated, 'SendCalc(msg);'));
  assert_istrue(contains(translated, 'msg = GetCalc();'));
  assert_istrue(contains(output, '41'));
  assert_isfalse(isfile(portFile));

  state.angleMode = 'DEG';
  state.controls.modeAngleMode.Value = 'DEG';
  state.controls.toolsAngleMode.Value = 'DEG';
  assignin('base', 'ti92_send_a', [7 8]);
  [backup, state] = ti92CreateLinkPackage(state, names(1:3), true);
  assert_isequal(backup.kind, 'backup');
  assignin('base', 'ti92_send_a', -1);
  state.angleMode = 'RAD';
  state = ti92RestoreLinkPackage(state, backup);
  assert_isequal(state.angleMode, 'DEG');
  assert_isequal(evalin('base', 'ti92_send_a'), [7 8]);

  feval(fig.CloseRequestFcn, fig, []);
  clearLinkVariables(names);
  if isfile(filename)
    delete(filename);
  end
  if isfile(portFile)
    delete(portFile);
  end
end

function clearLinkVariables(names)
  for k = 1:numel(names)
    evalin('base', ['clear(''', names{k}, ''')']);
  end
end
%=============================================================================
