%=============================================================================
% <--ADV-CLI MODE-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
assignin('base', 'x', 99);
assignin('base', 'y', 88);
source = ['Prgm', newline, 'Local twice', newline, ...
'Define twice(x)=Prgm', newline, '  Local y', newline, ...
'  2 * x -> y', newline, '  Disp y', newline, 'EndPrgm', newline, ...
'twice(6)', newline, 'EndPrgm'];
[ok, text, translated] = ti92ExecuteProgram(source, 'TI-BASIC');
assert_istrue(ok, text);
assert_istrue(contains(text, '12'));
assert_isequal(evalin('base', 'x'), 99);
assert_isequal(evalin('base', 'y'), 88);
assert_istrue(contains(translated, 'calculator.Run'));
%=============================================================================
source = ['Define square(x)=Func', newline, ...
'  Return x^2', newline, 'EndFunc', newline, ...
'square(4) -> ti92Square'];
[ok, text] = ti92ExecuteProgram(source, 'TI-BASIC');
assert_istrue(ok, text);
assert_isequal(evalin('base', 'ti92Square'), 16);
assert_isequal(evalin('base', 'x'), 99);
%=============================================================================
assignin('base', 'ti92Global', 10);
source = ['Define bump(x)=Prgm', newline, ...
'  ti92Global + x -> ti92Global', newline, 'EndPrgm', newline, ...
'bump(5)'];
[ok, text] = ti92ExecuteProgram(source, 'TI-BASIC');
assert_istrue(ok, text);
assert_isequal(evalin('base', 'ti92Global'), 15);
%=============================================================================
source = ['Define countTo(n)=Func', newline, '  Local i', newline, ...
'  0 -> i', newline, '  Lbl again', newline, '  i + 1 -> i', newline, ...
'  If i < n', newline, '    Goto again', newline, ...
'  Return i', newline, 'EndFunc', newline, ...
'countTo(4) -> ti92Count'];
[ok, text] = ti92ExecuteProgram(source, 'TI-BASIC');
assert_istrue(ok, text);
assert_isequal(evalin('base', 'ti92Count'), 4);
assert_isequal(evalin('base', 'exist(''i'', ''var'')'), 0);
%=============================================================================
source = ['Define outer(x)=Func', newline, '  Local inner', newline, ...
'  Define inner(y)=Func', newline, '    Return y + 1', newline, ...
'  EndFunc', newline, '  Return inner(x)', newline, 'EndFunc', newline, ...
'outer(5) -> ti92Nested'];
[ok, text] = ti92ExecuteProgram(source, 'TI-BASIC');
assert_istrue(ok, text);
assert_isequal(evalin('base', 'ti92Nested'), 6);
assert_isequal(evalin('base', 'exist(''inner'', ''var'')'), 0);
%=============================================================================
[ok, text] = ti92ExecuteProgram( ...
['Define broken(x)=Func', newline, 'Return x'], 'TI-BASIC');
assert_isfalse(ok);
assert_istrue(contains(text, 'Missing endfunc'));
[ok, text] = ti92ExecuteProgram( ...
['Define broken(x,x)=Func', newline, 'Return x', newline, 'EndFunc'], ...
'TI-BASIC');
assert_isfalse(ok);
assert_istrue(contains(text, 'Duplicate subprogram parameter'));
[ok, text] = ti92ExecuteProgram( ...
['Define empty(x)=Func', newline, 'Disp x', newline, 'EndFunc', newline, ...
'empty(1)'], 'TI-BASIC');
assert_isfalse(ok);
assert_istrue(contains(text, 'must execute Return'));
%=============================================================================
assert_isequal(evalin('base', 'exist(''ti92__programCounter'', ''var'')'), 0);
assert_isequal(evalin('base', 'exist(''ti92__programHasResult'', ''var'')'), 0);
%=============================================================================
fig = Ti('Visible', 'off');
state = fig.UserData;
state.controls.programInput.Value = {'Define square(x)=Func'; ...
'Return x^2'; 'EndFunc'; 'Define show(x)=Prgm'; ...
'Disp x'; 'EndPrgm'; 'show(square(4))'};
fig.UserData = state;
ti92RunProgramCallback(state.controls.programInput, []);
state = fig.UserData;
assert_istrue(any(contains(state.controls.programOutput.Value, '16')));
assert_istrue(contains(state.controls.status.Text, 'PRG'));
close(fig);
%=============================================================================
evalin('base', ['clear(''x'', ''y'', ''twice'', ''square'', ''bump'', ', ...
'''countTo'', ''outer'', ''empty'', ''ti92Square'', ''ti92Global'', ', ...
'''ti92Count'', ''ti92Nested'')']);
%=============================================================================
