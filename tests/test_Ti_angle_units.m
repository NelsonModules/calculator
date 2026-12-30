% <--ADV-CLI MODE-->
% <--PYTHON ENVIRONMENT REQUIRED-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
assert_isapprox(calculator.AngleUnit('deg', 60, 'RAD'), pi / 3, 1e-12);
assert_isapprox(calculator.AngleUnit('rad', pi / 3, 'DEG'), 60, 1e-12);
assert_isapprox(calculator.AngleUnit('deg', 100, 'GRAD'), 1000 / 9, 1e-12);
assert_isapprox(calculator.AngleUnit('dms', [45 22 14.3], 'DEG'), ...
  45 + 22 / 60 + 14.3 / 3600, 1e-12);
assert_checkerror("calculator.AngleUnit('dms',[45 60 0],'DEG')", ...
  'DMS minutes and seconds must be from zero through 60.');
%=============================================================================
degreeExpression = ['sin(60', char(176), ')'];
[ok, text, value] = ti92EvaluateExpression(degreeExpression, ...
  'AUTO', 12, 'Normal', 'Rectangular', 'RAD');
assert_istrue(ok, text);
assert_isapprox(value, sqrt(3) / 2, 1e-12);
[ok, text, value] = ti92EvaluateExpression('sin(deg(60))', ...
  'AUTO', 12, 'Normal', 'Rectangular', 'RAD');
assert_istrue(ok, text);
assert_isapprox(value, sqrt(3) / 2, 1e-12);
[ok, text, value] = ti92EvaluateExpression('sin(rad(pi/6))', ...
  'AUTO', 12, 'Normal', 'Rectangular', 'DEG');
assert_istrue(ok, text);
assert_isapprox(value, 0.5, 1e-12);
[ok, text, value] = ti92EvaluateExpression('P4Rx(4,deg(60))', ...
  'AUTO', 12, 'Normal', 'Rectangular', 'RAD');
assert_istrue(ok, text);
assert_isapprox(value, 2, 1e-12);
[ok, text, value] = ti92EvaluateExpression('dms(45,22,14.3) 4DD', ...
  'AUTO', 12, 'Normal', 'Rectangular', 'RAD');
assert_istrue(ok, text);
assert_isapprox(value, 45 + 22 / 60 + 14.3 / 3600, 1e-12);
%=============================================================================
dmsLiteral = ['25', char(176), '13', char(39), '17.5', char(34)];
[ok, text, value] = ti92EvaluateExpression(dmsLiteral, ...
  'AUTO', 12, 'Normal', 'Rectangular', 'DEG');
assert_istrue(ok, text);
assert_isapprox(value, 25 + 13 / 60 + 17.5 / 3600, 1e-12);
minuteLiteral = ['25', char(176), '30', char(39)];
[ok, text, value] = ti92EvaluateExpression(minuteLiteral, ...
  'AUTO', 12, 'Normal', 'Rectangular', 'RAD');
assert_istrue(ok, text);
assert_isapprox(value, 25.5 * pi / 180, 1e-12);
[ok, text, value] = ti92EvaluateExpression(['sin(', minuteLiteral, ')'], ...
  'AUTO', 12, 'Normal', 'Rectangular', 'RAD');
assert_istrue(ok, text);
assert_isapprox(value, sin(25.5 * pi / 180), 1e-12);
assert_isequal(ti92RewriteDmsLiterals(['"', dmsLiteral, '"'], 'DEG'), ...
  ['"', dmsLiteral, '"']);
[ok, text] = ti92EvaluateExpression( ...
  ['12', char(176), '60', char(39)], 'AUTO', 12, ...
  'Normal', 'Rectangular', 'DEG');
assert_isfalse(ok);
assert_istrue(contains(text, 'zero through 60'));
source = [dmsLiteral, ' -> ti92_dms_value', newline, ...
'Disp ti92_dms_value'];
[ok, text, translated] = ti92ExecuteProgram(source, 'TI-BASIC');
assert_istrue(ok, text);
assert_isapprox(evalin('base', 'ti92_dms_value'), ...
  (25 + 13 / 60 + 17.5 / 3600) * pi / 180, 1e-12);
assert_istrue(contains(translated, 'calculator.AngleUnit(''dms'''));
evalin('base', 'clear(''ti92_dms_value'')');
%=============================================================================
assert_isequal(calculator.AngleUnit('deg', 'x', 'RAD'), 'pi*x/180');
assert_isequal(calculator.AngleUnit('rad', 'x', 'DEG'), '180*x/pi');
[ok, text, value] = ti92EvaluateExpression('sin(deg(x))', ...
  'EXACT', 12, 'Normal', 'Rectangular', 'RAD');
assert_istrue(ok, text);
assert_isequal(value, 'sin(pi*x/180)');
%=============================================================================
