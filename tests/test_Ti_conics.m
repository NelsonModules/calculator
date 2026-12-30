%=============================================================================
% <--ADV-CLI MODE-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
circle = ti92ConicAnalyze([1 0 1 0 0 -4]);
assert_isequal(circle.type, 'Circle');
assert_isequal(circle.center, [0 0]);
assert_isapprox(circle.semiAxes, [2 2], 1e-12);
assert_isequal(circle.eccentricity, 0);
assert_isequal(circle.foci, [0 0]);
assert_istrue(isempty(circle.directrices));
%=============================================================================
ellipse = ti92ConicAnalyze([1/9 0 1/4 0 0 -1]);
assert_isequal(ellipse.type, 'Ellipse');
assert_isapprox(ellipse.semiAxes, [3 2], 1e-12);
assert_isapprox(ellipse.eccentricity, sqrt(5) / 3, 1e-12);
assert_isapprox(sort(ellipse.foci(:, 1)), [-sqrt(5); sqrt(5)], 1e-12);
assert_isapprox(ellipse.foci(:, 2), [0; 0], 1e-12);
assert_isequal(size(ellipse.directrices), [2 3]);
%=============================================================================
rotated = ti92ConicAnalyze([5 -6 5 0 0 -8]);
assert_isequal(rotated.type, 'Ellipse');
assert_isapprox(rotated.semiAxes, [2 1], 1e-12);
%=============================================================================
hyperbola = ti92ConicAnalyze([1/4 0 -1/9 0 0 -1]);
assert_isequal(hyperbola.type, 'Hyperbola');
assert_isapprox(hyperbola.semiAxes, [2 3], 1e-12);
assert_isapprox(hyperbola.eccentricity, sqrt(13) / 2, 1e-12);
assert_isapprox(sort(hyperbola.foci(:, 1)), [-sqrt(13); sqrt(13)], 1e-12);
assert_isequal(size(hyperbola.asymptotes), [2 3]);
hyperbolaPoints = ti92ConicSample(hyperbola, 121);
hyperbolaResidual = hyperbolaPoints(:, 1) .^ 2 / 4 - ...
  hyperbolaPoints(:, 2) .^ 2 / 9 - 1;
assert_istrue(max(abs(hyperbolaResidual(isfinite(hyperbolaResidual)))) < 1e-10);
%=============================================================================
parabola = ti92ConicAnalyze([1 0 0 0 -4 0]);
assert_isequal(parabola.type, 'Parabola');
assert_isapprox(parabola.vertex, [0 0], 1e-12);
assert_isapprox(parabola.parameter, 1, 1e-12);
assert_isapprox(parabola.foci, [0 1], 1e-12);
assert_isapprox(parabola.directrices * [0; -1; 1], 0, 1e-12);
%=============================================================================
intersecting = ti92ConicAnalyze([1 0 -1 0 0 0]);
assert_isequal(intersecting.type, 'Intersecting lines');
assert_isequal(size(intersecting.lines), [2 3]);
parallel = ti92ConicAnalyze([1 0 0 0 0 -1]);
assert_isequal(parallel.type, 'Parallel lines');
assert_isequal(size(parallel.lines), [2 3]);
doubleLine = ti92ConicAnalyze([1 0 0 -2 0 1]);
assert_isequal(doubleLine.type, 'Double line');
line = ti92ConicAnalyze([0 0 0 2 -3 1]);
assert_isequal(line.type, 'Line');
assert_isequal(line.lines, [2 -3 1]);
%=============================================================================
[result, analysis] = ti92ConicCalculate([1 0 1 0 0 -4], 'Classify', [2 0]);
assert_isequal(result, 'Circle');
assert_isequal(analysis.type, 'Circle');
[result, analysis] = ti92ConicCalculate([1 0 1 0 0 -4], ...
'Evaluate at point', [2 0]);
assert_isequal(result, 0);
[result, analysis] = ti92ConicCalculate([1 0 1 0 0 -4], ...
'Tangent at point', [2 0]);
assert_isequal(result, [4 0 -8]);
[points, analysis] = ti92ConicCalculate([1 0 1 0 0 -4], ...
'Sample points', [2 0]);
residual = points(:, 1) .^ 2 + points(:, 2) .^ 2 - 4;
assert_istrue(max(abs(residual)) < 1e-10);
[result, analysis] = ti92ConicCalculate([1 0 0 0 -4 0], ...
'Axes / parameter', [0 0]);
assert_isapprox(result.parameter, 1, 1e-12);
%=============================================================================
failed = false;
try
  ti92ConicAnalyze([1 0 1]);
catch
  failed = true;
end
assert_istrue(failed);
failed = false;
try
  ti92ConicCalculate([1 0 1 0 0 -4], 'Tangent at point', [0 0]);
catch
  failed = true;
end
assert_istrue(failed);
%=============================================================================
fig = Ti('Visible', 'off');
state = fig.UserData;
state.controls.conicCoefficients.Value = '[1/4 0 -1/9 0 0 -1]';
fig.UserData = state;
ti92ConicPlotCallback(state.controls.conicOperation, []);
state = fig.UserData;
assert_istrue(isgraphics(state.controls.graphFigure));
assert_istrue(isgraphics(state.controls.graphRenderFigure));
assert_isequal(state.conicResult.type, 'Hyperbola');
assert_istrue(contains(state.controls.conicOutput.Value{1}, 'Hyperbola'));
close(fig);
%=============================================================================
