% <--ADV-CLI MODE-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
assert_isequal(when(true, 7, 9), 7);
assert_isequal(when(false, 7, 9), 9);
assert_isequal(when(NaN, 7, 9, 11), 11);
assert_istrue(isnan(when(false, 7)));
values = when([true false NaN], [1 2 3], 8, 12);
assert_isequal(values, [1 8 12]);
assert_isequal(when([1 0 1], 5, [2 3 4]), [5 3 5]);
%=============================================================================
rate = avgRC(@(x) x.^2 - x + 2, 2);
assert_isapprox(rate, 3.001, 1e-10);
rate = avgRC(@(x) sin(x), [0 pi / 2], 1e-5);
assert_isapprox(rate, [1 0], 1e-5);
rewritten = ti92RewriteAverageRateCalls('avgRC(sin(x)+x^2,x,.01)');
assert_istrue(contains(rewritten, 'avgRC(@(x) sin(x)+x^2, x, .01)'));
samples = ti92GraphSampleValues('avgRC(x^2,x,.01)', [-2 0 3]);
assert_isapprox(samples, [-3.99 0.01 6.01], 1e-10);
piecewise = ti92GraphSampleValues('when(x<0,-x,5*cos(x))', [-2 0 pi]);
assert_isapprox(piecewise, [2 5 -5], 1e-12);
%=============================================================================
assert_isapprox(tmpCnv(100, 'C', 'F'), 212, 1e-12);
assert_istrue(abs(tmpCnv(32, '_F', '_C')) < 1e-12);
assert_isapprox(tmpCnv(0, 'Celsius', 'K'), 273.15, 1e-12);
assert_isapprox(tmpCnv(100, 'C', 'F', 'range'), 180, 1e-12);
assert_isapprox(tmpCnv(180, 'F', 'C', true), 100, 1e-12);
%=============================================================================
source = ['2 -> x', newline, ...
'avgRC(x^2-x+2,x,.1) -> rate', newline, ...
'when(x<0,-x,5*x^2) -> branch', newline, ...
'tmpCnv(100,"C","F") -> boiling'];
[ok, text, translated] = ti92ExecuteProgram(source, 'TI-BASIC');
assert_istrue(ok, text);
assert_istrue(contains(translated, 'avgRC(@(x) x^2-x+2, x, .1)'));
assert_isapprox(evalin('base', 'rate'), 3.1, 1e-12);
assert_isequal(evalin('base', 'branch'), 20);
assert_isapprox(evalin('base', 'boiling'), 212, 1e-12);
evalin('base', 'clear(''x'', ''rate'', ''branch'', ''boiling'')');
%=============================================================================
