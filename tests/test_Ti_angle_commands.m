% <--ADV-CLI MODE-->
% <--PYTHON ENVIRONMENT REQUIRED-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
assert_isapprox(calculator.Angle('p4rx', '4', 'pi/3', 'RAD'), 2, 1e-12);
assert_isapprox(calculator.Angle('p4ry', '4', '60', 'DEG'), 2 * sqrt(3), 1e-12);
assert_isequal(calculator.Angle('r4pr', '3', '4', 'RAD'), 5);
assert_isapprox(calculator.Angle('r4pq', '0', '1', 'DEG'), 90, 1e-12);
assert_isapprox(calculator.Angle('r4pq', '0', '1', 'GRAD'), 100, 1e-12);
values = calculator.Angle('p4rx', '{-3,10,1.3}', '{pi/3,-pi/4,0}', 'RAD');
assert_isapprox(values, [-1.5 5 * sqrt(2) 1.3], 1e-12);
assert_checkerror("calculator.Angle('p4rx',[1 2],[1 2 3])", ...
  'Coordinate arguments must have equal dimensions.');
assert_checkerror("calculator.Angle('r4pr',1,1i)", ...
  'Coordinate arguments must contain finite real values.');
assert_checkerror("calculator.Angle('r4pr',Inf,1)", ...
  'Coordinate arguments must contain finite real values.');
%=============================================================================
assert_isequal(calculator.Angle('p4rx', 'r', 'q', 'RAD'), 'r*cos(q)');
assert_isequal(calculator.Angle('p4ry', 'r', 'q', 'RAD'), 'r*sin(q)');
assert_istrue(contains(calculator.Angle('r4pr', 'x', 'y', 'RAD'), 'sqrt'));
assert_istrue(contains(calculator.Angle('r4pq', 'x', 'y', 'RAD'), 'atan2'));
translated = ti92BasicExpression('P4Rx(r,q)+R4Pr(x,y)', 'DEG');
assert_istrue(contains(translated, 'calculator.Angle(''p4rx'''));
assert_istrue(contains(translated, '''DEG'''));
assert_istrue(contains(translated, 'calculator.Angle(''r4pr'''));
%=============================================================================
[source, instruction] = ti92ParseDisplayInstruction('pi/2 4DD');
assert_isequal(source, 'pi/2');
assert_isequal(instruction, 'dd');
[source, instruction] = ti92ParseDisplayInstruction( ...
  ['[1,3]', char(9658), 'Polar']);
assert_isequal(source, '[1,3]');
assert_isequal(instruction, 'polar');
[source, instruction] = ti92ParseDisplayInstruction('x4DD');
assert_isequal(source, 'x4DD');
assert_istrue(isempty(instruction));
[source, instruction] = ti92ParseDisplayInstruction('"value 4DD"');
assert_isequal(source, '"value 4DD"');
assert_istrue(isempty(instruction));
assert_checkerror("ti92ParseDisplayInstruction('1 4DD + 2')", ...
  'A display instruction is allowed only at the end of an entry.');
[ok, text, value] = ti92EvaluateExpression('pi/2 4DD', ...
  'AUTO', 12, 'Normal', 'Rectangular', 'RAD');
assert_istrue(ok, text);
assert_isapprox(value, 90, 1e-12);
assert_istrue(contains(text, '90'));
[ok, text, value] = ti92EvaluateExpression('45.371 4DMS', ...
  'AUTO', 12, 'Normal', 'Rectangular', 'DEG');
assert_istrue(ok, text);
assert_isapprox(value, 45.371, 1e-12);
assert_istrue(contains(text, [char(176), '22''15.6"']));
assignin('base', 'ans', 123);
[ok, text, value] = ti92EvaluateExpression('[1,3] 4Polar', ...
  'AUTO', 12, 'Normal', 'Rectangular', 'RAD');
assert_istrue(ok, text);
assert_istrue(isempty(value));
assert_isequal(evalin('base', 'ans'), 123);
assert_istrue(contains(text, '3.162'));
[ok, text, value] = ti92EvaluateExpression('[3,pi/4,pi/6] 4Rect', ...
  'AUTO', 12, 'Normal', 'Rectangular', 'RAD');
assert_istrue(ok, text);
assert_istrue(isempty(value));
assert_istrue(contains(text, '1.06066'));
[ok, text, value] = ti92EvaluateExpression('[x,y] 4Polar', 'EXACT');
assert_istrue(ok, text);
assert_istrue(isempty(value));
assert_istrue(contains(text, 'sqrt'));
assert_istrue(contains(text, 'atan2'));
[ok, text, value] = ti92EvaluateExpression('[r,q] 4Rect', 'EXACT');
assert_istrue(ok, text);
assert_istrue(isempty(value));
assert_istrue(contains(text, 'cos'));
assert_istrue(contains(text, 'sin'));
evalin('base', 'clear(''ans'')');
%=============================================================================
translated = ti92TranslateTiBasic(sprintf( ...
  'pi/2 4DD\n[1,3] 4Polar\n45.371 4DMS'));
assert_istrue(contains(translated, ...
  'calculator.DisplayInstruction(''dd'', pi/2, ''RAD'')'));
assert_istrue(contains(translated, ...
  'calculator.DisplayInstruction(''polar'', [1,3], ''RAD'')'));
[ok, text] = ti92ExecuteProgram(sprintf( ...
  'pi/2 4DD\n[1,3] 4Polar\n45.371 4DMS'), 'TI-BASIC');
assert_istrue(ok, text);
assert_istrue(contains(text, '90'));
assert_istrue(contains(text, '3.162'));
assert_istrue(contains(text, char(176)));
assert_isapprox(evalin('base', 'ans'), 45.371 * 180 / pi, 1e-10);
evalin('base', 'clear(''ans'')');
%=============================================================================
[ok, text, value] = ti92EvaluateExpression('P4Rx(4,60)', ...
  'AUTO', 12, 'Normal', 'Rectangular', 'DEG');
assert_istrue(ok, text);
assert_isapprox(value, 2, 1e-12);
[ok, text, value] = ti92EvaluateExpression('P4Ry(4,100)', ...
  'AUTO', 12, 'Normal', 'Rectangular', 'GRAD');
assert_istrue(ok, text);
assert_isapprox(value, 4, 1e-12);
[ok, text, value] = ti92EvaluateExpression('R4Pr(3,4)', 'EXACT');
assert_istrue(ok, text);
assert_isequal(value, 5);
[ok, text, value] = ti92EvaluateExpression('P4Rx(r,q)', 'EXACT');
assert_istrue(ok, text);
assert_isequal(value, 'r*cos(q)');
%=============================================================================
fig = Ti('Visible', 'off');
cleanup = onCleanup(@() closeAngle(fig));
state = fig.UserData;
state.angleMode = 'DEG';
state.controls.modeAngleMode.Value = 'DEG';
state.controls.toolsAngleMode.Value = 'DEG';
fig.UserData = state;
evaluate = findall(state.controls.homeTab, 'Text', 'Evaluate');
state.controls.input.Value = 'P4Rx(4,60)';
fig.UserData = state;
feval(evaluate(1).ButtonPushedFcn, evaluate(1), []);
state = fig.UserData;
assert_istrue(~contains(state.controls.status.Text, 'ERROR'));
assert_isapprox(state.lastAnswer, 2, 1e-12);
state.controls.input.Value = '[1,3] 4Polar';
fig.UserData = state;
feval(evaluate(1).ButtonPushedFcn, evaluate(1), []);
state = fig.UserData;
assert_istrue(~contains(state.controls.status.Text, 'ERROR'));
assert_isapprox(state.lastAnswer, 2, 1e-12);
assignin('base', 'ti92__programFigure', fig);
[ok, text, translated] = ti92ExecuteProgram( ...
  sprintf('P4Rx(4,60) -> ti92_angle_x\nsin(30) -> ti92_angle_sin'), ...
  'TI-BASIC');
assert_istrue(ok, text);
assert_isapprox(evalin('base', 'ti92_angle_x'), 2, 1e-12);
assert_isapprox(evalin('base', 'ti92_angle_sin'), 0.5, 1e-12);
assert_istrue(contains(translated, '''DEG'''));
evalin('base', ...
  'clear(''ti92_angle_x'', ''ti92_angle_sin'', ''ti92__programFigure'')');

function closeAngle(fig)
  if isgraphics(fig)
    feval(fig.CloseRequestFcn, fig, []);
  end
end
