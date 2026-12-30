% <--ADV-CLI MODE-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
%=============================================================================
[command, arguments] = ...
ti92ParseDataStatisticsCommand('NewData data1,{1,2,3},{4,5,6}');
assert_isequal(command, 'newdata');
assert_isequal(numel(arguments), 3);
[command, arguments] = ti92ParseDataStatisticsCommand('NewPlot 1,1,l1,l2,,,,4');
assert_isequal(command, 'newplot');
assert_isequal(numel(arguments), 8);
[command, arguments] = ti92ParseDataStatisticsCommand('PlotsOff');
assert_isequal(command, 'plotsoff');
assert_istrue(isempty(arguments));
[command, arguments] = ti92ParseDataStatisticsCommand('BldData graphdata');
assert_isequal(command, 'blddata');
assert_isequal(arguments, {'graphdata'});
[command, arguments] = ti92ParseDataStatisticsCommand('QuartReg l1,l2');
assert_isequal(command, 'quartreg');
assert_isequal(arguments, {'l1', 'l2'});
[command, arguments] = ti92ParseDataStatisticsCommand('MedMed(l1,l2)');
assert_isequal(command, 'medmed');
assert_isequal(arguments, {'l1', 'l2'});
[command, arguments] = ti92ParseDataStatisticsCommand('SinReg l1,l2,8,6.28');
assert_isequal(command, 'sinreg');
assert_isequal(numel(arguments), 4);
[command, arguments] = ti92ParseDataStatisticsCommand('Logistic(l1,l2,32)');
assert_isequal(command, 'logistic');
assert_isequal(numel(arguments), 3);
[frequencyText, maskText] = ti92RegressionDisplayOptions( ...
'sinreg', {'x', 'y', '8', 'pi', 'groups', '[1 3]'});
assert_isequal(frequencyText, '[]');
assert_isequal(maskText, 'ismember(groups,[1 3])');
%=============================================================================
fig = Ti('Visible', 'off');
state = fig.UserData;
[handled, state, ok, text, value] = ...
ti92DataStatisticsCommand(state, 'NewData data1,{1,2,3},{4,5,6}');
assert_istrue(handled && ok, text);
assert_isequal(evalin('base', 'data1'), [1 4; 2 5; 3 6]);
assert_isequal(state.controls.dataTable.Data, [1 4; 2 5; 3 6]);
assert_isequal(state.controls.dataName.Value, 'data1');
assignin('base', 'l1', [1 2 3 4]);
assignin('base', 'l2', [2 4 5 8]);
assignin('base', 'llin', [3 5 7 9]);
sinx = linspace(0, 2 * pi, 25);
assignin('base', 'sinx', sinx);
assignin('base', 'siny', 2 * sin(2 * sinx + 0.3) + 1);
logx = linspace(-4, 4, 21);
assignin('base', 'logx', logx);
assignin('base', 'logy', 4 ./ (1 + 2 * exp(-0.7 * logx)) + 0.5);
[unused, state, ok, text, unused] = ...
ti92DataStatisticsCommand(state, 'NewPlot 1,1,l1,l2,,,,4');
assert_istrue(ok, text);
assert_istrue(state.statPlots(1).defined && state.statPlots(1).enabled);
assert_isequal(state.statPlots(1).mark, 4);
[unused, state, ok, text, unused] = ...
ti92DataStatisticsCommand(state, 'PlotsOff 1');
assert_istrue(ok, text);
assert_isfalse(state.statPlots(1).enabled);
[unused, state, ok, text, unused] = ...
ti92DataStatisticsCommand(state, 'PlotsOn 1');
assert_istrue(ok, text);
assert_istrue(state.statPlots(1).enabled);
[unused, state, ok, text, unused] = ...
ti92DataStatisticsCommand(state, 'NewPlot 2,2,l1,l2');
assert_istrue(ok, text);
[unused, state, ok, text, unused] = ...
ti92DataStatisticsCommand(state, 'NewPlot 3,3,l1');
assert_istrue(ok, text);
[unused, state, ok, text, unused] = ...
ti92DataStatisticsCommand(state, 'NewPlot 4,4,l1,,,,,1,.5');
assert_istrue(ok, text);
[unused, state, ok, text, unused] = ...
ti92DataStatisticsCommand(state, 'NewPlot 5,5,l2');
assert_istrue(ok, text);
%=============================================================================
[unused, state, ok, text, unused] = ...
ti92DataStatisticsCommand(state, 'OneVar l1');
assert_istrue(ok, text);
assert_istrue(state.lastStatisticsValid);
assert_istrue(contains(state.lastStatisticsText, 'mean = 2.5'));
[unused, state, ok, text, unused] = ...
ti92DataStatisticsCommand(state, 'TwoVar l1,l2');
assert_istrue(ok, text);
assert_istrue(contains(state.lastStatisticsText, 'mean x = 2.5'));
assert_istrue(contains(state.lastStatisticsText, 'mean y = 4.75'));
[unused, state, ok, text, unused] = ...
ti92DataStatisticsCommand(state, 'LinReg l1,llin');
assert_istrue(ok, text);
assert_isapprox(evalin('base', 'regCoef'), [2 1], 1e-12);
assert_isapprox(evalin('base', 'regeq(5)'), 11, 1e-12);
assert_isapprox(evalin('base', 'corr'), 1, 1e-12);
assert_isapprox(evalin('base', 'r2'), 1, 1e-12);
assert_istrue(max(abs(evalin('base', 'resid'))) < 1e-12);
assert_isequal(evalin('base', 'nStat'), 4);
[unused, state, ok, text, unused] = ...
ti92DataStatisticsCommand(state, ...
'QuartReg [-2 -1 0 1 2],polyval([1 2 3 4 5],[-2 -1 0 1 2])');
assert_istrue(ok, text);
assert_isapprox(evalin('base', 'regCoef'), [1 2 3 4 5], 1e-8);
[unused, state, ok, text, unused] = ...
ti92DataStatisticsCommand(state, 'ExpReg [0 1 2],2*3.^[0 1 2]');
assert_istrue(ok, text);
assert_isapprox(evalin('base', 'regCoef'), [2 3], 1e-10);
[unused, state, ok, text, unused] = ...
ti92DataStatisticsCommand(state, 'MedMed [0 1 2 3 4 5],[1 3 5 7 9 11]');
assert_istrue(ok, text);
assert_isapprox(evalin('base', 'regCoef'), [2 1], 1e-12);
assert_isapprox(evalin('base', '[medx1 medy1 medx2 medy2 medx3 medy3]'), ...
[0.5 2 2.5 6 4.5 10], 1e-12);
fig.UserData = state;
fitButton = findall(state.controls.statisticsTab, 'Text', 'Fit plot');
feval(fitButton(1).ButtonPushedFcn, fitButton(1), []);
state = fig.UserData;
assert_istrue(state.lastStatisticsValid);
assert_isapprox(evalin('base', 'regCoef'), [2 1], 1e-12);
[unused, state, ok, text, unused] = ...
ti92DataStatisticsCommand(state, 'SinReg sinx,siny,8,pi');
assert_istrue(ok, text);
assert_isequal(state.controls.statisticsFitModel.Value, 'Sinusoidal');
assert_istrue(evalin('base', 'r2') > 0.999999);
assert_istrue(max(abs(evalin('base', 'regeq(sinx)-siny'))) < 1e-5);
[unused, state, ok, text, unused] = ...
ti92DataStatisticsCommand(state, 'Logistic logx,logy,16');
assert_istrue(ok, text);
assert_isequal(state.controls.statisticsFitModel.Value, 'Logistic');
assert_isequal(state.controls.statisticsX.Value, 'logx');
assert_isequal(state.controls.statisticsY.Value, 'logy');
assert_isequal(state.controls.statisticsFrequency.Value, '[]');
assert_isequal(state.controls.statisticsMask.Value, '[]');
assert_istrue(evalin('base', 'r2') > 0.999999);
assert_istrue(max(abs(evalin('base', 'regeq(logx)-logy'))) < 1e-4);
[unused, state, ok, text, unused] = ...
ti92DataStatisticsCommand(state, 'ShowStat');
assert_istrue(ok, text);
assert_istrue(state.appOpen);
%=============================================================================
state = ti92SetGraphFunctionsEnabled(state, 'fnoff', {});
state.controls.graphExpression.Value = '';
fig.UserData = state;
ti92Plot2DCallback(state.controls.graphExpression, []);
state = fig.UserData;
assert_istrue(isgraphics(state.controls.graphAxes));
assert_istrue(isempty(state.graphTraceX));
assert_istrue(contains(state.controls.graphPreview.Items{1}, '5 stat plot(s)'));
assert_istrue(~isempty(state.graphSampleData));
[unused, state, ok, text, unused] = ...
ti92DataStatisticsCommand(state, 'BldData graphdata');
assert_istrue(ok, text);
assert_isequal(evalin('base', 'graphdata'), state.graphSampleData);
assert_isequal(state.controls.dataName.Value, 'graphdata');
session = ti92CaptureSession(state);
assert_istrue(session.statistics.plots(1).enabled);
assert_istrue(session.statistics.lastValid);
assert_isequal(session.graph.sampleData, state.graphSampleData);
legacy = rmfield(state, 'statPlots');
legacy = rmfield(legacy, 'lastStatisticsText');
legacy = rmfield(legacy, 'lastStatisticsResult');
legacy = rmfield(legacy, 'lastStatisticsValid');
[unused, legacy, ok, text, unused] = ...
ti92DataStatisticsCommand(legacy, 'OneVar l1');
assert_istrue(ok, text);
assert_istrue(legacy.lastStatisticsValid);
%=============================================================================
source = ['NewData progdata,{1,2,3},{3,5,9}', newline, ...
'NewPlot 2,2,progdata(:,1),progdata(:,2)', newline, ...
'PlotsOff 2', newline, 'PlotsOn 2', newline, ...
'TwoVar progdata(:,1),progdata(:,2)', newline, ...
'LinReg l1,llin', newline, 'ShowStat'];
fig.UserData = state;
assignin('base', 'ti92__programFigure', fig);
[ok, text, translated] = ti92ExecuteProgram(source, 'TI-BASIC');
assert_istrue(ok, text);
assert_istrue(contains(translated, 'calculator.System(''execute'''));
state = fig.UserData;
assert_isequal(evalin('base', 'progdata'), [1 3; 2 5; 3 9]);
assert_istrue(state.statPlots(2).enabled);
assert_istrue(state.lastStatisticsValid);
assert_isapprox(evalin('base', 'regCoef'), [2 1], 1e-12);
evalin('base', ['clear(''data1'', ''l1'', ''l2'', ''llin'', ''sinx'', ''siny'', ', ...
'''logx'', ''logy'', ''graphdata'', ', ...
'''progdata'', ''ti92__programFigure'', ''regCoef'', ''regeq'', ''r2'', ', ...
'''resid'', ''nStat'', ''xbar'', ''ybar'', ''sumx'', ''sumy'', ''sumx2'', ', ...
'''sumy2'', ''sumxy'', ''sx'', ''sy'', ''sigmax'', ''sigmay'', ''minX'', ', ...
'''maxX'', ''minY'', ''maxY'', ''corr'', ''medx1'', ''medy1'', ''medx2'', ', ...
'''medy2'', ''medx3'', ''medy3'')']);
close(fig);
%=============================================================================
