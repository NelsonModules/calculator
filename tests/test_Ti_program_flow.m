%=============================================================================
% <--ADV-CLI MODE-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
source = ['0 -> ti92Short', newline, ...
'If 2 > 1', newline, '7 -> ti92Short', newline, ...
'9 -> ti92After'];
[ok, text, translated] = ti92ExecuteProgram(source, 'TI-BASIC');
assert_istrue(ok, text);
assert_isequal(evalin('base', 'ti92Short'), 7);
assert_isequal(evalin('base', 'ti92After'), 9);
assert_istrue(contains(translated, 'if 2 > 1'));
%=============================================================================
source = [':0 -> ti92Short', newline, ...
':If 2 < 1', newline, ':7 -> ti92Short', newline, ...
':9 -> ti92After'];
[ok, text] = ti92ExecuteProgram(source, 'TI-BASIC');
assert_istrue(ok, text);
assert_isequal(evalin('base', 'ti92Short'), 0);
assert_isequal(evalin('base', 'ti92After'), 9);
%=============================================================================
source = ['0 -> ti92Counter', newline, 'Lbl again', newline, ...
'ti92Counter + 1 -> ti92Counter', newline, ...
'If ti92Counter < 3', newline, 'Goto again', newline, ...
'Return ti92Counter'];
[ok, text, translated] = ti92ExecuteProgram(source, 'TI-BASIC');
assert_istrue(ok, text);
assert_isequal(evalin('base', 'ti92Counter'), 3);
assert_isequal(evalin('base', 'ans'), 3);
assert_istrue(contains(translated, 'switch ti92__programCounter'));
%=============================================================================
source = ['1 -> ti92Skipped', newline, 'Goto done', newline, ...
'99 -> ti92Skipped', newline, 'Lbl done', newline, 'Disp ti92Skipped'];
[ok, text] = ti92ExecuteProgram(source, 'TI-BASIC');
assert_istrue(ok, text);
assert_isequal(evalin('base', 'ti92Skipped'), 1);
%=============================================================================
source = ['0 -> ti92Loop', newline, 'Loop', newline, ...
'ti92Loop + 1 -> ti92Loop', newline, 'If ti92Loop = 3', newline, ...
'Goto finished', newline, 'EndLoop', newline, 'Lbl finished', newline, ...
'Disp ti92Loop'];
[ok, text] = ti92ExecuteProgram(source, 'TI-BASIC');
assert_istrue(ok, text);
assert_isequal(evalin('base', 'ti92Loop'), 3);
%=============================================================================
source = ['0 -> ti92Try', newline, 'Try', newline, 'Goto complete', newline, ...
'Else', newline, '99 -> ti92Try', newline, 'EndTry', newline, ...
'Lbl complete', newline, '1 -> ti92Try'];
[ok, text] = ti92ExecuteProgram(source, 'TI-BASIC');
assert_istrue(ok, text);
assert_isequal(evalin('base', 'ti92Try'), 1);
%=============================================================================
[ok, text] = ti92ExecuteProgram('Goto absent', 'TI-BASIC');
assert_isfalse(ok);
assert_istrue(contains(text, 'Undefined label'));
[ok, text] = ti92ExecuteProgram( ...
['Lbl same', newline, 'Lbl SAME'], 'TI-BASIC');
assert_isfalse(ok);
assert_istrue(contains(text, 'Duplicate label'));
[ok, text] = ti92ExecuteProgram( ...
['Loop', newline, 'Lbl inside', newline, 'EndLoop'], 'TI-BASIC');
assert_isfalse(ok);
assert_istrue(contains(text, 'outside structured blocks'));
%=============================================================================
assert_isequal(evalin('base', 'exist(''ti92__programCounter'', ''var'')'), 0);
assert_isequal(evalin('base', 'exist(''ti92__programRunning'', ''var'')'), 0);
assert_isequal(evalin('base', 'exist(''ti92__programError'', ''var'')'), 0);
assert_isequal(evalin('base', 'exist(''ti92__caughtError'', ''var'')'), 0);
evalin('base', ['clear(''ti92Short'', ''ti92After'', ''ti92Counter'', ', ...
'''ti92Skipped'', ''ti92Loop'', ''ti92Try'')']);
%=============================================================================
