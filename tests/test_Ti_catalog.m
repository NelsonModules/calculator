% <--ADV-CLI MODE-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
fig = Ti('Visible', 'off');
state = fig.UserData;
items = {'diag({1,2,3})', 'dim({1,2,3})', 'expr("2+3")', ...
  'Fill value,list', 'format(pi,"f4")', 'inString("Hello","ll")', ...
  'mid("Hello",2,3)', 'ord("A")', 'polyEval({1,2,3},{2,-7})', ...
  'ref(matrix)', 'rotate({1,2,3},1)'};
assert_istrue(all(ismember(items, state.catalogAllItems)));
for k = 1:numel(items)
  description = ti92CatalogDescription(items{k});
  assert_istrue(~startsWith(description, 'Insert '));
end

homeButton = findall(state.controls.catalogTab, 'Text', 'Insert in Home');
programButton = findall(state.controls.catalogTab, 'Text', 'Insert in Program');
assert_isequal(numel(homeButton), 1);
assert_isequal(numel(programButton), 1);

state.controls.input.Value = '';
state.controls.catalog.Value = 'diag({1,2,3})';
fig.UserData = state;
feval(homeButton.ButtonPushedFcn, homeButton, []);
state = fig.UserData;
assert_isequal(state.controls.input.Value, 'diag({1,2,3})');
assert_isequal(char(state.controls.tabs.Visible), 'off');
evaluate = findall(state.controls.homeTab, 'Text', 'Evaluate');
feval(evaluate(1).ButtonPushedFcn, evaluate(1), []);
state = fig.UserData;
assert_isequal(state.lastAnswer, diag([1 2 3]));

state.controls.programInput.Value = {'newList(4) -> values'};
state.controls.catalog.Value = 'Fill value,list';
fig.UserData = state;
feval(programButton.ButtonPushedFcn, programButton, []);
state = fig.UserData;
assert_isequal(state.controls.tabs.SelectedTab, state.controls.programTab);
program = ti92TextAreaText(state.controls.programInput.Value);
assert_istrue(contains(program, sprintf('\n')));
assert_istrue(endsWith(program, 'Fill value,list'));

state.controls.programInput.Value = {'newList(4) -> values'; 'Fill 3,values'};
fig.UserData = state;
runButton = findall(state.controls.programTab, 'Text', 'Run');
feval(runButton(1).ButtonPushedFcn, runButton(1), []);
assert_isequal(evalin('base', 'values'), [3 3 3 3]);
evalin('base', 'clear(''values'')');
feval(fig.CloseRequestFcn, fig, []);
%=============================================================================
