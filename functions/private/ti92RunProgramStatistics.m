%=============================================================================
function state = ti92RunProgramStatistics(state, command, arguments)
  if strcmp(command, 'onevar')
    ti92RequireVariableArgumentCount(arguments, 1, 2, 'OneVar');
    y = ti92NumericStatArgument(arguments{1}, 'OneVar data');
    frequency = ones(size(y));
    if numel(arguments) == 2
      frequency = ti92NumericStatArgument(arguments{2}, 'OneVar frequency');
    end
    xText = '[]';
    yText = mat2str(y(:)', 17);
    frequencyText = mat2str(frequency(:)');
    maskText = '[]';
    [ok, text, result] = ti92StatisticsCalculate( ...
    xText, yText, 'summary', frequencyText, maskText);
  else
    ti92RequireVariableArgumentCount(arguments, 2, 5, 'TwoVar');
    x = ti92NumericStatArgument(arguments{1}, 'TwoVar X data');
    y = ti92NumericStatArgument(arguments{2}, 'TwoVar Y data');
    [frequency, mask] = ti92ProgramStatisticsOptions(arguments, numel(x), 'TwoVar');
    xText = mat2str(x(:)', 17);
    yText = mat2str(y(:)', 17);
    frequencyText = mat2str(frequency(:)');
    maskText = mat2str(mask(:)');
    [ok, text, result] = ti92TwoVariableStatistics( ...
    xText, yText, frequencyText, maskText);
  end
  if ~ok
    error('calculator:Ti:statisticsData', text);
  end
  state.controls.statisticsX.Value = xText;
  state.controls.statisticsY.Value = yText;
  state.controls.statisticsFrequency.Value = frequencyText;
  state.controls.statisticsMask.Value = maskText;
  state.controls.statisticsOutput.Text = text;
  state.lastStatisticsText = text;
  state.lastStatisticsResult = result;
  state.lastStatisticsValid = true;
end
%=============================================================================
