% <--ADV-CLI MODE-->
% <--PYTHON ENVIRONMENT REQUIRED-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
values = [1.3 2.5 -6.4];
frequencies = [3 2 5];
assert_isapprox(calculator.Statistics('stddev', values, frequencies), ...
  4.33344871641257, 1e-12);
assert_isapprox(calculator.Statistics('variance', [1 3 5], [4 6 2]), ...
  68 / 33, 1e-12);
assert_isapprox(calculator.Statistics('variance', [1 2; 3 4; 5 8]), ...
  [4 28 / 3], 1e-12);
assert_checkerror("calculator.Statistics('variance',[1 2],[1 0])", ...
  'Each sample must contain at least two values including frequencies.');
assert_checkerror("calculator.Statistics('variance',[1 2],[1 .5])", ...
  'Frequencies must be nonnegative finite integers.');
%=============================================================================
[ok, text, value] = ti92EvaluateExpression( ...
  'stdDev({1.3,2.5,-6.4},{3,2,5})', 'AUTO');
assert_istrue(ok, text);
assert_isapprox(value, 4.33344871641257, 1e-12);
[ok, text, value] = ti92EvaluateExpression( ...
  'variance({1,3,5},{4,6,2})', 'EXACT');
assert_istrue(ok, text);
assert_isequal(char(value), '68/33');
[ok, text, value] = ti92EvaluateExpression('variance({a,b,c})', 'EXACT');
assert_istrue(ok, text);
assert_istrue(contains(char(value), 'a**2/3'));
assert_istrue(contains(char(value), '- a*b/3'));
[ok, text, value] = ti92EvaluateExpression( ...
  'variance([1,2;3,4;5,8])', 'EXACT');
assert_istrue(ok, text);
assert_isequal(char(value), '[4, 28/3]');
[ok, text, value] = ti92EvaluateExpression( ...
  '1+stdDev({1,2,3})', 'EXACT');
assert_istrue(ok, text);
assert_isequal(char(value), '2');
[ok, text, value] = ti92EvaluateExpression('identity(3)', 'EXACT');
assert_istrue(ok, text);
assert_isequal(char(value), '[1, 0, 0; 0, 1, 0; 0, 0, 1]');
%=============================================================================
assert_isequal(ti92NativeCatalogDescription('stdDev(list)'), ...
  'Return the sample standard deviation with optional frequencies.');
assert_isequal(ti92NativeCatalogDescription('variance(list)'), ...
  'Return the sample variance with optional frequencies.');
fig = Ti('Visible', 'off');
state = fig.UserData;
expectedItems = {'stdDev(list)', 'variance(list)', 'identity(n)', ...
  'intDiv(', 'augment(a,b)', 'unitV(vector)'};
assert_istrue(all(ismember(expectedItems, state.catalogAllItems)));
feval(fig.CloseRequestFcn, fig, []);
%=============================================================================
