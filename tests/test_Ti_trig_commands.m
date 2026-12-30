% <--ADV-CLI MODE-->
% <--PYTHON ENVIRONMENT REQUIRED-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
assert_isapprox(calculator.Trig('sin', 30, 'DEG'), 0.5, 1e-12);
assert_isapprox(calculator.Trig('cos', 200, 'GRAD'), -1, 1e-12);
assert_isapprox(calculator.Trig('tan', pi / 4, 'RAD'), 1, 1e-12);
assert_isapprox(calculator.Trig('asin', 0.5, 'DEG'), 30, 1e-12);
assert_isapprox(calculator.Trig('acos', 0, 'GRAD'), 100, 1e-12);
assert_isapprox(calculator.Trig('atan', 1, 'RAD'), pi / 4, 1e-12);
assert_isapprox(calculator.Trig('sin', 1i, 'RAD'), 1i * sinh(1), 1e-12);
assert_isapprox(calculator.Trig('sin', [0 30 90], 'DEG'), [0 0.5 1], 1e-12);
assert_checkerror("calculator.Trig('sin',Inf,'RAD')", ...
  'Trigonometric input must contain finite numeric values.');
%=============================================================================
translated = ti92BasicExpression('sin(30)+cos(60)', 'DEG');
assert_istrue(contains(translated, 'calculator.Trig(''sin'', ''30'', ''DEG'')'));
assert_istrue(contains(translated, 'calculator.Trig(''cos'', ''60'', ''DEG'')'));
translated = ti92BasicExpression('sin(acos(0))', 'DEG');
assert_istrue(contains(translated, 'calculator.Trig(''sin'''));
assert_istrue(contains(translated, 'acos'));
assert_isequal(numel(strfind(translated, 'calculator.Trig')), 2);
[ok, text, value] = ti92EvaluateExpression('sin(30)', ...
  'AUTO', 12, 'Normal', 'Rectangular', 'DEG');
assert_istrue(ok, text);
assert_isapprox(value, 0.5, 1e-12);
[ok, text, value] = ti92EvaluateExpression('sin(acos(0))', ...
  'AUTO', 12, 'Normal', 'Rectangular', 'DEG');
assert_istrue(ok, text);
assert_isapprox(value, 1, 1e-12);
[ok, text, value] = ti92EvaluateExpression('sin(P4Rx(2,60))', ...
  'AUTO', 12, 'Normal', 'Rectangular', 'DEG');
assert_istrue(ok, text);
assert_isapprox(value, sind(1), 1e-12);
[ok, text, value] = ti92EvaluateExpression('P4Rx(2,asin(.5))', ...
  'AUTO', 12, 'Normal', 'Rectangular', 'DEG');
assert_istrue(ok, text);
assert_isapprox(value, sqrt(3), 1e-12);
%=============================================================================
assert_isequal(calculator.Trig('sin', 'x', 'DEG'), 'sin(pi*x/180)');
assert_isequal(calculator.Trig('asin', 'x', 'DEG'), '180*asin(x)/pi');
[ok, text, value] = ti92EvaluateExpression('sin(x)', ...
  'EXACT', 12, 'Normal', 'Rectangular', 'DEG');
assert_istrue(ok, text);
assert_isequal(value, 'sin(pi*x/180)');
%=============================================================================
