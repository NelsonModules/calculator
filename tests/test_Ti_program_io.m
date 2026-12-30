% <--ADV-CLI MODE-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
source = ['ClrIO', newline, 'Disp "VALUE",2+3', newline, ...
'Output 4,5,"X"', newline, 'Text "done"'];
[ok, text, translated] = ti92ExecuteProgram(source, 'TI-BASIC');
assert_istrue(ok, text);
assert_istrue(contains(text, 'VALUE'));
assert_istrue(contains(text, '5'));
assert_istrue(contains(text, '    X'));
assert_istrue(contains(text, 'done'));
assert_istrue(contains(translated, 'calculator.IO'));
%=============================================================================
source = ['Prompt x,y', newline, 'Input "Number?",n', newline, ...
'InputStr "Text?",s', newline, 'Request "Label?",label', newline, ...
'Disp x+y,n,s,label'];
[ok, text] = ti92ExecuteProgram(source, 'TI-BASIC', ...
'x=2;y=3;n=7;s="hello";label="Ada"');
assert_istrue(ok, text);
assert_istrue(contains(text, '5'));
assert_istrue(contains(text, '7'));
assert_istrue(contains(text, 'hello'));
assert_istrue(contains(text, 'Ada'));
%=============================================================================
source = ['2 -> choice', newline, ...
'PopUp {"First","Second","Third"},choice', newline, ...
'Disp choice'];
[ok, text] = ti92ExecuteProgram(source, 'TI-BASIC');
assert_istrue(ok, text);
assert_isequal(evalin('base', 'choice'), 2);
assert_istrue(contains(text, '2'));
%=============================================================================
source = ['Dialog', newline, 'Title "Settings"', newline, ...
'Text "Select values"', newline, 'Request "Name",person', newline, ...
'DropDown "Mode",{"Auto","Exact"},mode', newline, 'EndDlog', newline, ...
'Disp ok,person,mode'];
[dialogOk, text] = ti92ExecuteProgram(source, 'TI-BASIC', ...
'person="Nelson";mode=2');
assert_istrue(dialogOk, text);
assert_isequal(calculator.IO('titlevalue'), 'Settings');
assert_isequal(evalin('base', 'ok'), 1);
assert_isequal(evalin('base', 'mode'), 2);
assert_istrue(contains(text, 'Select values'));
assert_istrue(contains(text, 'Nelson'));
%=============================================================================
calculator.GetKey(65);
[ok, text] = ti92ExecuteProgram( ...
['getKey() -> key1', newline, 'getKey() -> key2'], 'TI-BASIC');
assert_istrue(ok, text);
assert_isequal(evalin('base', 'key1'), 65);
assert_isequal(evalin('base', 'key2'), 0);
%=============================================================================
[ok, text] = ti92ExecuteProgram('Input missingValue', 'TI-BASIC');
assert_isfalse(ok);
assert_istrue(contains(text, 'No value is available'));
[ok, text] = ti92ExecuteProgram( ...
'DropDown "Mode",{"A","B"},mode', 'TI-BASIC');
assert_isfalse(ok);
assert_istrue(contains(text, 'requires a Dialog block'));
[ok, text] = ti92ExecuteProgram('Output 0,1,"X"', 'TI-BASIC');
assert_isfalse(ok);
assert_istrue(contains(text, 'row must be an integer'));
%=============================================================================
evalin('base', ['clear(''x'', ''y'', ''n'', ''s'', ''label'', ''person'', ', ...
'''choice'', ''mode'', ''ok'', ''key1'', ''key2'', ''missingValue'')']);
%=============================================================================
