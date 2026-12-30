% <--CLI MODE-->
% <--PYTHON ENVIRONMENT REQUIRED-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
[ok, text, value] = ti92EvaluateExpression('i');
assert_istrue(ok, text);
assert_isequal(value, 1i);
[ok, text, value] = ti92EvaluateExpression('2i');
assert_istrue(ok, text);
assert_isequal(value, 2i);
%=============================================================================
expressions = {'i', 'i^2', 'sqrt(-1)', '(1+i)*(1-i)', '2i'};
expected = {'i', '-1', 'i', '2', '2*i'};
for k = 1:numel(expressions)
  [ok, text, value] = ti92EvaluateExpression(expressions{k}, 'EXACT');
  assert_istrue(ok, text);
  assert_isequal(char(value), expected{k});
end
[ok, text] = ti92SymbolicEvaluate('i^3', 'evaluate', 'x', '0');
assert_istrue(ok, text);
assert_isequal(text, '-i');
%=============================================================================
assert_isequal(ti92RewriteSpecialConstants('pi + sin(i)', true), ...
  'pi + sin(I)');
assert_isequal(ti92RewriteSpecialConstants('"i" + item', true), ...
  '"i" + item');
assert_isequal(ti92ConstantCatalogDescription('i'), ...
  'Insert the imaginary unit.');
%=============================================================================
