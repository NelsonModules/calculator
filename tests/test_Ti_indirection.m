% <--ADV-CLI MODE-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
names = {'ti92_pointer', 'ti92_indirect_value', 'ti92_constructed', ...
'ti92_program_pointer', 'ti92_program_value', 'ti92_program_result'};
evalin('base', ['clear(', strjoin(strcat('''', names, ''''), ','), ')']);
assignin('base', 'ti92_pointer', 'ti92_indirect_value');

[ok, text, value] = ti92EvaluateExpression('41 -> #ti92_pointer');
assert_istrue(ok, text);
assert_isequal(value, 41);
assert_isequal(evalin('base', 'ti92_indirect_value'), 41);
[ok, text, value] = ti92EvaluateExpression('#ti92_pointer + 1');
assert_istrue(ok, text);
assert_isequal(value, 42);

[ok, text, value] = ...
ti92EvaluateExpression('7 -> #("ti92_" & "constructed")');
assert_istrue(ok, text);
assert_isequal(value, 7);
assert_isequal(evalin('base', 'ti92_constructed'), 7);
assert_isequal(ti92RewriteIndirection('"#ti92_pointer"'), '"#ti92_pointer"');

source = ['"ti92_program_value" -> ti92_program_pointer', newline, ...
'99 -> #ti92_program_pointer', newline, ...
'#ti92_program_pointer + 1 -> ti92_program_result', newline, ...
'# comment kept for scripts'];
[ok, text, translated] = ti92ExecuteProgram(source, 'TI-BASIC');
assert_istrue(ok, text);
assert_isequal(evalin('base', 'ti92_program_value'), 99);
assert_isequal(evalin('base', 'ti92_program_result'), 100);
assert_istrue(contains(translated, 'calculator.Indirect(''set'''));
assert_istrue(contains(translated, 'calculator.Indirect(''get'''));
assert_istrue(contains(translated, '% comment kept for scripts'));

entries = struct('name', 'ti92_indirect_value', ...
'locked', true, 'archived', true);
[ok, text] = ti92EvaluateExpression('5 -> #ti92_pointer', ...
'AUTO', 12, 'Normal', 'Rectangular', 'RAD', 'Rectangular', entries);
assert_isfalse(ok);
assert_istrue(contains(lower(text), 'unarchive'));

assignin('base', 'ti92_pointer', 'invalid name');
[ok, text] = ti92EvaluateExpression('#ti92_pointer');
assert_isfalse(ok);
assert_istrue(contains(lower(text), 'invalid indirect variable name'));
evalin('base', ['clear(', strjoin(strcat('''', names, ''''), ','), ')']);
%=============================================================================
