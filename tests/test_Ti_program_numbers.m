% <--ADV-CLI MODE-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
assert_isequal(calculator.Number('int', -2.5), -3);
assert_isequal(calculator.Number('int', [-1.234 0 0.37]), [-2 0 0]);
assert_isequal(calculator.Number('ipart', -1.234), -1);
assert_isapprox(calculator.Number('fpart', -1.234), -0.234, 1e-12);
assert_isequal(calculator.Number('intdiv', -7, 2), -3);
assert_isequal(calculator.Number('intdiv', [12 -14 -16], [5 4 -3]), [2 -3 5]);
assert_isequal(calculator.Number('remain', 7, 0), 7);
assert_isequal(calculator.Number('remain', [-7 7 -7], [3 -3 -3]), [-1 1 -1]);
%=============================================================================
assert_isequal(calculator.Number('round', 1.234567, 3), 1.235);
assert_isapprox(calculator.Number('round', 1.23456789012345), ...
1.23456789012, 1e-14);
assert_isapprox(calculator.Number('round', [pi sqrt(2) log(2)], 4), ...
[3.1416 1.4142 0.6931], 1e-12);
assert_isequal(calculator.Number('ncr', [5 4 3], [2 4 2]), [10 1 3]);
assert_isequal(calculator.Number('ncr', [6 5; 4 3], 2), [15 10; 6 3]);
assert_isequal(calculator.Number('npr', [5 4 3], [2 4 2]), [20 24 6]);
assert_isapprox(calculator.Number('npr', 5, -3), 1 / 336, 1e-15);
%=============================================================================
rng(1147);
values = zeros(1, 200);
negativeValues = zeros(1, 200);
for k = 1:numel(values)
  values(k) = calculator.Number('rand', 6);
  negativeValues(k) = calculator.Number('rand', -100);
end
assert_istrue(all(values >= 1 & values <= 6 & values == fix(values)));
assert_istrue(all(negativeValues >= -100 & negativeValues <= -1 & ...
negativeValues == fix(negativeValues)));
assert_isequal(calculator.Number('randnorm', 3, 0), 3);
polynomial = char(calculator.Number('randpoly', 'x', 5));
assert_istrue(~isempty(regexp(polynomial, '^-?[1-9]\*x\^5', 'once')));
matrix = ti92RandMatrix(20, 20);
assert_istrue(all(matrix(:) >= -9 & matrix(:) <= 9 & matrix(:) == fix(matrix(:))));
assert_istrue(any(matrix(:) < 0));
assert_istrue(any(matrix(:) > 0));
%=============================================================================
source = ['int(-2.5) -> floored', newline, ...
'intDiv(-7,2) -> quotient', newline, ...
'remain(-7,3) -> remainder', newline, ...
'round(1.234567,3) -> rounded', newline, ...
'nCr({5,4,3},{2,4,2}) -> combinations', newline, ...
'nPr({5,4,3},{2,4,2}) -> permutations', newline, ...
'isPrime(17) -> primeFlag', newline, ...
'ceiling(1.2) -> upper', newline, ...
'rand() -> uniformValue', newline, ...
'rand(6) -> die', newline, ...
'randPoly(x,5) -> randomExpression', newline, ...
'randMat(5,6) -> randomMatrix'];
[ok, text, translated] = ti92ExecuteProgram(source, 'TI-BASIC');
assert_istrue(ok, text);
assert_isequal(evalin('base', 'floored'), -3);
assert_isequal(evalin('base', 'quotient'), -3);
assert_isequal(evalin('base', 'remainder'), -1);
assert_isequal(evalin('base', 'rounded'), 1.235);
assert_isequal(evalin('base', 'combinations'), [10 1 3]);
assert_isequal(evalin('base', 'permutations'), [20 24 6]);
assert_istrue(evalin('base', 'primeFlag'));
assert_isequal(evalin('base', 'upper'), 2);
assert_istrue(evalin('base', 'uniformValue >= 0 && uniformValue <= 1'));
assert_istrue(evalin('base', 'die >= 1 && die <= 6'));
assert_isequal(size(evalin('base', 'randomMatrix')), [5 6]);
assert_istrue(contains(translated, 'calculator.Number(''intdiv'''));
assert_istrue(contains(translated, 'calculator.Number(''rand'')'));
assert_istrue(contains(translated, 'calculator.Number(''randpoly'', ''x'''));
evalin('base', ['clear(''floored'', ''quotient'', ''remainder'', ''rounded'', ', ...
'''combinations'', ''permutations'', ''primeFlag'', ''upper'', ', ...
'''uniformValue'', ''die'', ''randomExpression'', ''randomMatrix'')']);
%=============================================================================
