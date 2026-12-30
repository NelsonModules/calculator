%=============================================================================
% <--ADV-CLI MODE-->
% <--PYTHON ENVIRONMENT REQUIRED-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
[ok, text, result, bins] = ti92TransformCalculate( ...
'[1 2 3 4]', '[1 1]', 'DFT', 8);
assert_istrue(ok, text);
assert_isapprox(result, [10 -2 + 2i -2 -2 - 2i], 1e-12);
assert_isequal(bins, 0:3);
[ok, text] = ti92TransformCalculate('[1 2]', 'undefined_b', 'DFT', 8);
assert_istrue(ok, text);
[ok, text, inverse] = ti92TransformCalculate( ...
mat2str(result, 15), '[1 1]', 'Inverse DFT', 8);
assert_istrue(ok, text);
assert_isapprox(inverse, [1 2 3 4], 1e-12);
%=============================================================================
[ok, text, magnitude] = ti92TransformCalculate( ...
'[1 2 3 4]', '[1 1]', 'Magnitude spectrum', 8);
assert_istrue(ok, text);
assert_isapprox(magnitude, abs([10 -2 + 2i -2 -2 - 2i]), 1e-12);
[ok, text, power] = ti92TransformCalculate( ...
'[1 2 3 4]', '[1 1]', 'Power spectrum', 8);
assert_istrue(ok, text);
assert_isapprox(power, abs([10 -2 + 2i -2 -2 - 2i]).^2 / 4, 1e-12);
[ok, text, phase] = ti92TransformCalculate( ...
'[1 2 3 4]', '[1 1]', 'Phase spectrum', 8);
assert_istrue(ok, text);
assert_isequal(size(phase), [1 4]);
%=============================================================================
[ok, text, spectrum, frequencies] = ti92TransformCalculate( ...
'[0 1 0 -1]', '[1 1]', 'One-sided spectrum', 4);
assert_istrue(ok, text);
assert_isequal(frequencies, [0 1 2]);
assert_isapprox(spectrum, [0 1 0], 1e-12);
[ok, text, windowed, frequencies] = ti92TransformCalculate( ...
'[0 1 0 -1]', '[1 1]', 'Windowed spectrum', 4);
assert_istrue(ok, text);
assert_isequal(frequencies, [0 1 2]);
assert_isequal(size(windowed), [1 3]);
%=============================================================================
[ok, text, result, lags] = ti92TransformCalculate( ...
'[1 2]', '[1 1]', 'Convolution', 2);
assert_istrue(ok, text);
assert_isequal(result, [1 3 2]);
assert_isequal(lags, 0:2);
[ok, text, result, lags] = ti92TransformCalculate( ...
'[1 2]', '[1 1]', 'Cross-correlation', 2);
assert_istrue(ok, text);
assert_isequal(result, [1 3 2]);
assert_isequal(lags, -1:1);
[ok, text, result, lags] = ti92TransformCalculate( ...
'[1 2]', '[1 1]', 'Autocorrelation', 2);
assert_istrue(ok, text);
assert_isequal(result, [2 5 2]);
assert_isequal(lags, -1:1);
%=============================================================================
[ok, text, result] = ti92TransformCalculate( ...
'[1 2]', '[3 4]', 'Circular convolution', 2);
assert_istrue(ok, text);
assert_isapprox(result, [11 10], 1e-12);
[ok, text, result] = ti92TransformCalculate( ...
'[1 2 3 4]', '[1 1]', 'Circular shift', 1);
assert_istrue(ok, text);
assert_isequal(result, [4 1 2 3]);
[ok, text, result] = ti92TransformCalculate( ...
'[1 2 3 4]', '[1 1]', 'Moving average', 3);
assert_istrue(ok, text);
assert_isapprox(result, [1 2 3 7 / 3], 1e-12);
[ok, text, result] = ti92TransformCalculate( ...
'[1 2 3 4]', '[1 1]', 'RMS envelope', 3);
assert_istrue(ok, text);
assert_isapprox(result.^2, [5 / 3 14 / 3 29 / 3 25 / 3], 1e-12);
[ok, text, result] = ti92TransformCalculate( ...
'[1 2 3 4]', '[1 1]', 'Cumulative energy', 3);
assert_istrue(ok, text);
assert_isequal(result, [1 5 14 30]);
%=============================================================================
[ok, text, result] = ti92TransformCalculate( ...
'[0 1 0 -1]', '[1 1]', 'Spectral summary', 4);
assert_istrue(ok, text);
assert_isequal(result.dominantFrequency, 1);
assert_isapprox(result.totalPower, 0.5, 1e-12);
assert_isapprox(result.rms, sqrt(0.5), 1e-12);
assert_isequal(result.peak, 1);
%=============================================================================
[ok, text] = ti92TransformCalculate('[1 NaN]', '[1]', 'DFT', 1);
assert_isfalse(ok);
[ok, text] = ti92TransformCalculate('[1 2]', '[1]', 'One-sided spectrum', 0);
assert_isfalse(ok);
[ok, text] = ti92TransformCalculate('[1 2]', '[1]', 'Moving average', 3);
assert_isfalse(ok);
[ok, text] = ti92TransformCalculate('[1 2]', '[1 2 3]', ...
'Circular convolution', 2);
assert_isfalse(ok);
%=============================================================================
[ok, text, result] = ti92TransformCalculate( ...
'exp(-2*t)', 't', 'Laplace transform', 0);
assert_istrue(ok, text);
assert_isfalse(isempty(strfind(result, 's + 2')));
[ok, text, result] = ti92TransformCalculate( ...
'1/(s+2)', 's', 'Inverse Laplace', 0);
assert_istrue(ok, text);
assert_isfalse(isempty(strfind(result, 'exp(-2*t)')));
[ok, text, result] = ti92TransformCalculate( ...
'exp(-pi*t^2)', 't', 'Fourier transform', 0);
assert_istrue(ok, text);
assert_isfalse(isempty(result));
[ok, text, result] = ti92TransformCalculate( ...
'exp(-pi*w^2)', 'w', 'Inverse Fourier', 0);
assert_istrue(ok, text);
assert_isfalse(isempty(result));
%=============================================================================
fig = Ti('Visible', 'off');
state = fig.UserData;
state.controls.transformOperation.Value = 'One-sided spectrum';
state.controls.transformA.Value = '[0 1 0 -1]';
state.controls.transformParameter.Value = 4;
state.controls = ti92ConfigureTransformOperation(state.controls);
fig.UserData = state;
ti92TransformPlotCallback(state.controls.transformOperation, []);
state = fig.UserData;
assert_istrue(isnumeric(state.transformResult));
assert_istrue(isgraphics(state.controls.graphFigure));
close(state.controls.graphFigure);
close(fig);
%=============================================================================
