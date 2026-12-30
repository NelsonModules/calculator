%=============================================================================
function [state, text, value] = ...
    ti92ExecuteDataStatisticsCommand(state, command, arguments)
  value = [];
  if strcmp(command, 'blddata')
    state = ti92BuildGraphDataVariable(state, arguments);
    text = 'Done';
  elseif strcmp(command, 'newdata')
    state = ti92CreateDataVariable(state, arguments);
    text = 'Done';
  elseif strcmp(command, 'newplot')
    state = ti92DefineStatPlot(state, arguments);
    text = 'Done';
  elseif any(strcmp(command, {'plotson', 'plotsoff'}))
    state = ti92SetStatPlotsEnabled(state, command, arguments);
    text = 'Done';
  elseif any(strcmp(command, {'onevar', 'twovar'}))
    state = ti92RunProgramStatistics(state, command, arguments);
    text = 'Done';
  elseif any(strcmp(command, {'linreg', 'quadreg', 'cubicreg', ...
      'quartreg', 'lnreg', 'logreg', 'powerreg', 'expreg', 'medmed', ...
      'sinreg', 'logistic'}))
    state = ti92RunProgramRegression(state, command, arguments);
    text = 'Done';
  else
    ti92RequireVariableArgumentCount(arguments, 0, 0, 'ShowStat');
    if ~state.lastStatisticsValid
      error('calculator:Ti:statisticsUnavailable', 'No valid statistics results are available.');
    end
    state.controls.statisticsOutput.Text = state.lastStatisticsText;
    state = ti92ShowApplication(state, state.controls.statisticsTab, 'DATA');
    text = state.lastStatisticsText;
  end
end
%=============================================================================
