% <--ADV-CLI MODE-->
% <--PYTHON ENVIRONMENT REQUIRED-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
[source, instruction] = ti92ParseDisplayInstruction('[2,2,3] 4Cylind');
assert_isequal(source, '[2,2,3]');
assert_isequal(instruction, 'cylind');
[source, instruction] = ti92ParseDisplayInstruction('[1,2,3] 4Sphere');
assert_isequal(source, '[1,2,3]');
assert_isequal(instruction, 'sphere');
%=============================================================================
assignin('base', 'ans', 123);
[ok, text, value] = ti92EvaluateExpression('[2,2,3] 4Cylind');
assert_istrue(ok, text);
assert_istrue(isempty(value));
assert_istrue(contains(text, '2.828427'));
assert_istrue(contains(text, '0.785398'));
assert_isequal(evalin('base', 'ans'), 123);
[ok, text, value] = ti92EvaluateExpression( ...
  '[1,2,3] 4Sphere', 'AUTO', 12, 'Normal', 'Rectangular', 'DEG');
assert_istrue(ok, text);
assert_istrue(isempty(value));
assert_istrue(contains(text, '3.741657'));
assert_istrue(contains(text, '63.434948'));
assert_istrue(contains(text, '36.699225'));
assert_isequal(evalin('base', 'ans'), 123);
%=============================================================================
[ok, text, value] = ti92EvaluateExpression('[x,y,z] 4Cylind', 'EXACT');
assert_istrue(ok, text);
assert_istrue(isempty(value));
assert_istrue(contains(text, 'sqrt'));
assert_istrue(contains(text, 'atan2'));
assert_istrue(contains(text, 'z'));
[ok, text, value] = ti92EvaluateExpression('[x,y,z] 4Sphere', 'EXACT');
assert_istrue(ok, text);
assert_istrue(isempty(value));
assert_istrue(contains(text, 'sqrt'));
assert_istrue(contains(text, 'atan2'));
[ok, text] = ti92EvaluateExpression('[1,2] 4Sphere');
assert_isfalse(ok);
%=============================================================================
[ok, text] = ti92ExecuteProgram(sprintf( ...
  '[2,2,3] 4Cylind\n[1,2,3] 4Sphere'), 'TI-BASIC');
assert_istrue(ok, text);
assert_istrue(contains(text, '2.828427'));
assert_istrue(contains(text, '3.741657'));
evalin('base', 'clear(''ans'')');
%=============================================================================
assert_isequal(ti92CatalogDescription('[2,2,3] 4Cylind'), ...
  'Display a three-value Cartesian vector in cylindrical coordinates.');
assert_isequal(ti92CatalogDescription('[1,2,3] 4Sphere'), ...
  'Display a three-value Cartesian vector in spherical coordinates.');
%=============================================================================
