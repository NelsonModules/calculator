% <--CLI MODE-->
% <--PYTHON ENVIRONMENT REQUIRED-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
expressions = {'real(3+4i)', 'imag(3+4i)', 'conj(3+4i)', ...
  'angle(1+i)', 'abs(3+4i)'};
expected = {'3', '4', '3 - 4*i', 'pi/4', '5'};
for k = 1:numel(expressions)
  [ok, text, value] = ti92EvaluateExpression(expressions{k}, 'EXACT');
  assert_istrue(ok, text);
  assert_isequal(char(value), expected{k});
end
%=============================================================================
[ok, text, value] = ti92EvaluateExpression('real(x+i*y)', 'EXACT');
assert_istrue(ok, text);
assert_isequal(char(value), 'real(x) - imag(y)');
[ok, text, value] = ti92EvaluateExpression('imag(x+i*y)', 'EXACT');
assert_istrue(ok, text);
assert_isequal(char(value), 'real(y) + imag(x)');
[ok, text, value] = ti92EvaluateExpression('conj(x+i*y)', 'EXACT');
assert_istrue(ok, text);
assert_istrue(contains(char(value), 'conj(x)'));
assert_istrue(contains(char(value), 'conj(y)'));
%=============================================================================
[ok, text] = ti92SymbolicEvaluate('angle(1+i)', 'evaluate', 'x', '0');
assert_istrue(ok, text);
assert_isequal(text, 'pi/4');
assert_isequal(ti92RewriteComplexCalls( ...
  '"real(x)" + real(y) + IMAG(z) + Conj(w) + Angle(q)'), ...
  '"real(x)" + re(y) + im(z) + conjugate(w) + arg(q)');
assert_isequal(ti92NormalizeSymbolicText( ...
  're(x) + im(y) + conjugate(z) + arg(w)'), ...
  'real(x) + imag(y) + conj(z) + angle(w)');
%=============================================================================
assert_isequal(ti92ComplexCatalogDescription('real(z)'), ...
  'Return the real part of a number or exact expression.');
assert_isequal(ti92ComplexCatalogDescription('imag(z)'), ...
  'Return the imaginary part of a number or exact expression.');
assert_isequal(ti92ComplexCatalogDescription('conj(z)'), ...
  'Return the complex conjugate of a number or exact expression.');
assert_isequal(ti92ComplexCatalogDescription('angle(z)'), ...
  'Return the phase angle using the selected angle mode.');
%=============================================================================
