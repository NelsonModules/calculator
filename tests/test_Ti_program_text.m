% <--ADV-CLI MODE-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
assert_isequal(char(calculator.Text('left', "Hello", 2)), 'He');
assert_isequal(char(calculator.Text('right', "Hello", 2)), 'lo');
assert_isequal(char(calculator.Text('mid', "Hello there", 2)), 'ello there');
assert_isequal(char(calculator.Text('mid', "Hello there", 7, 3)), 'the');
assert_isequal(char(calculator.Text('mid', "Hello", 1, 0)), '');
assert_isequal(calculator.Text('inString', "Hello there", "the"), 7);
assert_isequal(calculator.Text('inString', "Hello", "z"), 0);
assert_isequal(calculator.Text('inString', "Hello there", "the", 8), 0);
assert_isequal(char(calculator.Text('char', 65)), 'A');
assert_isequal(calculator.Text('ord', "hello"), 104);
assert_isequal(calculator.Text('ord', ["alpha" "beta"]), [97 98]);
%=============================================================================
list = [1 3 -2 4];
assert_isequal(calculator.Text('left', list, 3), [1 3 -2]);
assert_isequal(calculator.Text('right', list, 3), [3 -2 4]);
assert_isequal(calculator.Text('mid', list, 2, 2), [3 -2]);
assert_isequal(char(calculator.Text('rotate', "abcd")), 'dabc');
assert_isequal(char(calculator.Text('rotate', "abcd", -2)), 'cdab');
assert_isequal(char(calculator.Text('rotate', "abcd", 1)), 'bcda');
assert_isequal(calculator.Text('rotate', [1 2 3 4]), [4 1 2 3]);
assert_isequal(calculator.Text('rotate', [1 2 3 4], 1), [2 3 4 1]);
assert_isequal(calculator.Text('rotate', hex2dec('78E')), hex2dec('3C7'));
assert_isequal(calculator.Text('rotate', 256, 1), 512);
assert_isequal(char(calculator.Text('shift', "abcd")), ' abc');
assert_isequal(char(calculator.Text('shift', "abcd", -2)), '  ab');
assert_isequal(char(calculator.Text('shift', "abcd", 1)), 'bcd ');
shifted = calculator.Text('shift', [1 2 3 4]);
assert_istrue(isnan(shifted(1)));
assert_isequal(shifted(2:4), [1 2 3]);
assert_isequal(calculator.Text('shift', hex2dec('78E')), hex2dec('3C7'));
%=============================================================================
source = ['ClrIO', newline, ...
'Disp left("Hello",2),right("Hello",2)', newline, ...
'Disp mid("Hello there",7,3),inString("Hello there","the")', newline, ...
'Disp ord("hello"),char(65)', newline, ...
'Disp rotate("abcd"),shift("abcd")', newline, ...
'Disp "format(1) & {x}"', newline, ...
'Disp "A"&string(2)'];
[ok, text, translated] = ti92ExecuteProgram(source, 'TI-BASIC');
assert_istrue(ok, text);
expected = ['the', newline, '7', newline, '104', newline, 'A', newline, ...
'dabc', newline, ' abc', newline, ...
'format(1) & {x}', newline, 'A2'];
assert_isequal(strtrim(text), expected);
assert_istrue(contains(translated, 'calculator.Text(''left'''));
assert_istrue(contains(translated, 'calculator.Text(''instring'''));
assert_istrue(contains(translated, '"format(1) & {x}"'));
assert_isfalse(contains(translated, '"calculator.Format(1)'));
%=============================================================================
source = ['left({1,3,-2,4},3) -> a', newline, ...
'right({1,3,-2,4},3) -> b', newline, ...
'mid({1,3,-2,4},2,2) -> c', newline, ...
'shift({1,2,3,4}) -> d'];
[ok, text] = ti92ExecuteProgram(source, 'TI-BASIC');
assert_istrue(ok, text);
assert_isequal(evalin('base', 'a'), [1 3 -2]);
assert_isequal(evalin('base', 'b'), [3 -2 4]);
assert_isequal(evalin('base', 'c'), [3 -2]);
d = evalin('base', 'd');
assert_istrue(isnan(d(1)));
assert_isequal(d(2:4), [1 2 3]);
assert_isequal(ti92FormatValue(d), '[undef 1 2 3]');
evalin('base', 'clear(''a'', ''b'', ''c'', ''d'')');
%=============================================================================
