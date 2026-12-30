% <--CLI MODE-->
% <--PYTHON ENVIRONMENT REQUIRED-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
[ok, text, value] = ti92EvaluateExpression('0b10+0hF+10');
assert_istrue(ok, text);
assert_isequal(value, 27);
[ok, text, value] = ti92EvaluateExpression('0hFFFFFFFF');
assert_istrue(ok, text);
assert_isequal(value, -1);
[ok, text, value] = ti92EvaluateExpression( ...
  '0b11111111111111111111111111111111');
assert_istrue(ok, text);
assert_isequal(value, -1);
assert_isequal(ti92BasicExpression('"0h1F"'), '"0h1F"');
%=============================================================================
[ok, text, value] = ti92EvaluateExpression('256 4Bin');
assert_istrue(ok, text);
assert_isequal(text, '0b100000000');
assert_isequal(value, 256);
[ok, text, value] = ti92EvaluateExpression('0h1F 4Dec');
assert_istrue(ok, text);
assert_isequal(text, '31');
assert_isequal(value, 31);
[ok, text, value] = ti92EvaluateExpression('0b111100001111 4Hex');
assert_istrue(ok, text);
assert_isequal(text, '0hF0F');
assert_isequal(value, 3855);
[ok, text, value] = ti92EvaluateExpression('-1 4Bin');
assert_istrue(ok, text);
assert_isequal(text, ['0b', repmat('1', 1, 32)]);
assert_isequal(value, -1);
%=============================================================================
args = {'AUTO', 12, 'Normal', 'Rectangular', 'RAD', 'Rectangular', ...
  struct('name', {}, 'locked', {}, 'archived', {}), 'Float'};
[ok, text, value] = ti92EvaluateExpression('27', args{:}, 'Hex');
assert_istrue(ok, text);
assert_isequal(text, '0h1B');
assert_isequal(value, 27);
[ok, text, value] = ti92EvaluateExpression('27', args{:}, 'Bin');
assert_istrue(ok, text);
assert_isequal(text, '0b11011');
assert_isequal(value, 27);
[ok, text, value] = ti92EvaluateExpression('27/2', args{:}, 'Hex');
assert_istrue(ok, text);
assert_isequal(text, '13.5');
assert_isequal(value, 13.5);
[ok, text, value] = ti92EvaluateExpression('2147483648', args{:}, 'Hex');
assert_istrue(ok, text);
assert_isequal(text, '0h80000000');
assert_isequal(value, -2147483648);
[ok, text, value] = ti92EvaluateExpression( ...
  '2^80+1', 'EXACT', args{2:end}, 'Hex');
assert_istrue(ok, text);
assert_isequal(text, '0h1');
assert_isequal(value, 1);
[ok, text, value] = ti92EvaluateExpression( ...
  'ti92_base_store = 2147483648', args{:}, 'Hex');
assert_istrue(ok, text);
assert_isequal(text, '0h80000000');
assert_isequal(value, -2147483648);
assert_isequal(evalin('base', 'ti92_base_store'), -2147483648);
%=============================================================================
[ok, text] = ti92EvaluateExpression('0b102');
assert_isfalse(ok);
[ok, text] = ti92EvaluateExpression('0h1G');
assert_isfalse(ok);
[ok, text] = ti92EvaluateExpression('0b');
assert_isfalse(ok);
[ok, text] = ti92EvaluateExpression( ...
  '0b111111111111111111111111111111111');
assert_isfalse(ok);
[ok, text] = ti92EvaluateExpression('1.5 4Hex');
assert_isfalse(ok);
%=============================================================================
[ok, text] = ti92ExecuteProgram('0b10+0hF+10 -> ti92_base_value', 'TI-BASIC');
assert_istrue(ok, text);
assert_isequal(evalin('base', 'ti92_base_value'), 27);
[ok, text] = ti92ExecuteProgram('256 4Hex', 'TI-BASIC');
assert_istrue(ok, text);
assert_isequal(evalin('base', 'ans'), 256);
evalin('base', 'clear(''ti92_base_value'',''ti92_base_store'')');
%=============================================================================
assert_isequal(ti92CatalogDescription('256 4Hex'), ...
  'Display a finite integer in signed 32-bit hexadecimal form.');
assert_isequal(ti92CatalogDescription('0b10+0hF+10'), ...
  'Enter a signed 32-bit binary or hexadecimal integer literal.');
%=============================================================================
