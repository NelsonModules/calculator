%=============================================================================
% <--ADV-CLI MODE-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
evalin('base', ['clear(''a'', ''b'', ''c'', ''d'', ''e'', ''foldname'', ', ...
'''typename'', ''oldfold'', ''currentname'')']);

ti92__fig = Ti('Visible', 'off');
assignin('base', 'ti92__programFigure', ti92__fig);
ti92__source = ['NewFold work', newline, '7 -> a', newline, 'CopyVar a,b', newline, ...
'Lock b', newline, 'NewFold data', newline, '9 -> c', newline, ...
'CopyVar c,d', newline, 'Lock d', newline, 'getFold() -> foldname', newline, ...
'getType(c) -> typename', newline, 'NewProb'];
[ti92__ok, ti92__text, ti92__translated] = ...
ti92ExecuteProgram(ti92__source, 'TI-BASIC');
assert_istrue(ti92__ok, ti92__text);
assert_istrue(contains(ti92__translated, 'calculator.System(''execute'''));
assert_istrue(contains(ti92__translated, 'calculator.System(''getfold'''));
assert_isequal(evalin('base', 'foldname'), 'data');
assert_isequal(evalin('base', 'typename'), 'EXPR');
assert_isequal(evalin('base', 'exist(''c'', ''var'')'), 0);
assert_isequal(evalin('base', 'a'), 7);
assert_isequal(evalin('base', 'b'), 7);
assert_isequal(evalin('base', 'd'), 9);

ti92__source = ['setFold(work) -> oldfold', newline, 'Archive a', newline, '8 -> a'];
[ti92__ok, ti92__text] = ti92ExecuteProgram(ti92__source, 'TI-BASIC');
assert_isfalse(ti92__ok);
assert_istrue(contains(lower(ti92__text), 'unarchive'));
assert_isequal(evalin('base', 'a'), 7);

ti92__source = ['Unarchiv a', newline, 'Unlock b', newline, 'Rename a,e', newline, ...
'MoveVar e,work,store', newline, 'CopyVar b,a', newline, 'DelVar a,b', newline, ...
'setFold(store) -> oldfold', newline, 'getFold() -> currentname'];

[ti92__ok, ti92__text] = ti92ExecuteProgram(ti92__source, 'TI-BASIC');
assert_istrue(ti92__ok, ti92__text);
assert_isequal(evalin('base', 'currentname'), 'store');
assert_isequal(evalin('base', 'e'), 7);
assert_isequal(evalin('base', 'exist(''a'', ''var'')'), 0);
assert_isequal(evalin('base', 'exist(''b'', ''var'')'), 0);

ti92__source = ['setFold(main) -> oldfold', newline, 'Unlock d', newline, ...
'DelVar d,e,foldname,typename,oldfold,currentname', newline, ...
'DelFold work,data,store'];
[ti92__ok, ti92__text] = ti92ExecuteProgram(ti92__source, 'TI-BASIC');
assert_istrue(ti92__ok, ti92__text);
ti92__state = ti92__fig.UserData;
assert_isequal(ti92__state.currentFolder, 'main');
assert_isequal(ti92__state.varLinkFolders, {'main'});

evalin('base', 'clear(''ti92__programFigure'', ''errornum'')');
close(ti92__fig);
%=============================================================================
