%=============================================================================
function state = ti92RunProgramRegression(state, command, arguments)
  label = ti92RegressionInstructionName(command);
  [x, y, frequency, mask, options] = ...
  ti92ProgramRegressionInputs(command, arguments, label);
  xText = mat2str(x(:)', 17);
  yText = mat2str(y(:)', 17);
  frequencyText = mat2str(frequency(:)');
  maskText = mat2str(mask(:)');
  model = ti92RegressionCommandId(command);
  [ok, text, result] = ti92StatisticsCalculate( ...
  xText, yText, model, frequencyText, maskText, options);
  if ~ok
    error('calculator:Ti:statisticsData', text);
  end
  state.controls.statisticsX.Value = char(arguments{1});
  state.controls.statisticsY.Value = char(arguments{2});
  [displayFrequency, displayMask] = ...
  ti92RegressionDisplayOptions(command, arguments);
  state.controls.statisticsFrequency.Value = displayFrequency;
  state.controls.statisticsMask.Value = displayMask;
  state.controls.statisticsFitModel.Value = ti92RegressionUiName(model);
  state.controls.statisticsOutput.Text = text;
  state.lastStatisticsText = text;
  state.lastStatisticsResult = result;
  state.lastStatisticsValid = true;
  state = ti92StoreRegressionVariables(state, model, result, ...
  xText, yText, frequencyText, maskText);
end

function name = ti92RegressionInstructionName(command)
  names = {'linreg', 'quadreg', 'cubicreg', 'quartreg', ...
  'lnreg', 'logreg', 'powerreg', 'expreg', 'medmed', 'sinreg', 'logistic'};
  labels = {'LinReg', 'QuadReg', 'CubicReg', 'QuartReg', ...
  'LnReg', 'LogReg', 'PowerReg', 'ExpReg', 'MedMed', 'SinReg', 'Logistic'};
  index = find(strcmp(names, lower(command)), 1);
  name = labels{index};
end

function name = ti92RegressionUiName(command)
  commands = {'linear', 'quadratic', 'cubic', 'quartic', ...
  'logarithmic', 'power', 'exponential', 'medianmedian', ...
  'sinusoidal', 'logistic'};
  names = {'Linear', 'Quadratic', 'Cubic', 'Quartic', ...
  'Logarithmic', 'Power', 'Exponential', 'Median-Median', ...
  'Sinusoidal', 'Logistic'};
  name = names{strcmp(commands, command)};
end
%=============================================================================
