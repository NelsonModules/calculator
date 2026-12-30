% <--ADV-CLI MODE-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
evalin('base', 'clear(''ti92_mem_n'', ''ti92_mem_t'')');
assignin('base', 'ti92_mem_n', ones(24, 16));
assignin('base', 'ti92_mem_t', repmat('memory', 1, 20));

fig = Ti('Visible', 'off');
state = fig.UserData;
[state, snapshot] = ti92MemorySnapshot(state);
names = {snapshot.Info.name};
numericIndex = find(strcmp(names, 'ti92_mem_n'), 1);
textIndex = find(strcmp(names, 'ti92_mem_t'), 1);
assert_isfalse(isempty(numericIndex));
assert_isfalse(isempty(textIndex));
assert_isequal(snapshot.Locations{numericIndex}, 'RAM');
assert_istrue(snapshot.RamUsed >= snapshot.Info(numericIndex).bytes);
assert_istrue(snapshot.HistoryBytes > 0);
assert_isequal(snapshot.RamCapacity, 188 * 1024);
assert_isequal(snapshot.ArchiveCapacity, 384 * 1024);

entryIndex = find(strcmp({state.varLinkEntries.name}, 'ti92_mem_t'), 1);
state.varLinkEntries(entryIndex).archived = true;
state.varLinkEntries(entryIndex).locked = true;
[state, snapshot] = ti92MemorySnapshot(state);
textIndex = find(strcmp({snapshot.Info.name}, 'ti92_mem_t'), 1);
assert_isequal(snapshot.Locations{textIndex}, 'Archive');
assert_istrue(snapshot.ArchiveUsed >= snapshot.Info(textIndex).bytes);

state = ti92RefreshMemoryControls(state);
assert_isequal(size(state.controls.memorySummary.Data), [3 4]);
assert_isequal(size(state.controls.memoryCategories.Data), [10 3]);
assert_istrue(contains(state.controls.memoryTitle.Text, 'variable'));
largestNames = state.controls.memoryVariables.Data(:, 1);
assert_istrue(any(strcmp(largestNames, 'ti92_mem_n')));
fig.UserData = state;

ti92KeyPressed(state.controls.input, [], 'MEMORY');
state = fig.UserData;
assert_isequal(state.controls.tabs.SelectedTab, state.controls.memoryTab);
assert_isequal(state.controls.status.Text, ti92StatusText(state, 'MEM'));
feval(state.controls.memoryRefreshButton.ButtonPushedFcn, ...
  state.controls.memoryRefreshButton, []);
state = fig.UserData;
assert_isequal(state.controls.tabs.SelectedTab, state.controls.memoryTab);
feval(state.controls.memoryVariablesButton.ButtonPushedFcn, ...
  state.controls.memoryVariablesButton, []);
state = fig.UserData;
assert_isequal(state.controls.tabs.SelectedTab, state.controls.variablesTab);

close(fig);
evalin('base', 'clear(''ti92_mem_n'', ''ti92_mem_t'')');
%=============================================================================
