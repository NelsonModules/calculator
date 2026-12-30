%=============================================================================
function [x, y, frequency, mask, options] = ...
  ti92ProgramRegressionInputs(command, arguments, label)
  options = struct('iterations', [], 'period', []);
  if strcmp(command, 'logistic')
    ti92RequireVariableArgumentCount(arguments, 2, 6, label);
    options.iterations = ti92OptionalRegressionArgument(arguments, 3);
    statisticsArguments = [{arguments{1}, arguments{2}}, arguments(4:end)];
  elseif strcmp(command, 'sinreg')
    ti92RequireVariableArgumentCount(arguments, 2, 6, label);
    options.iterations = ti92OptionalRegressionArgument(arguments, 3);
    options.period = ti92OptionalRegressionArgument(arguments, 4);
    statisticsArguments = {arguments{1}, arguments{2}, ''};
    if numel(arguments) >= 5
      statisticsArguments{4} = arguments{5};
    end
    if numel(arguments) >= 6
      statisticsArguments{5} = arguments{6};
    end
  else
    ti92RequireVariableArgumentCount(arguments, 2, 5, label);
    statisticsArguments = arguments;
  end
  x = ti92NumericStatArgument(arguments{1}, [label, ' X data']);
  y = ti92NumericStatArgument(arguments{2}, [label, ' Y data']);
  [frequency, mask] = ti92ProgramStatisticsOptions( ...
  statisticsArguments, numel(x), label);
end

function value = ti92OptionalRegressionArgument(arguments, index)
  value = [];
  if numel(arguments) >= index && ~isempty(arguments{index})
    value = ti92DataArgumentValue(arguments{index});
  end
end
%=============================================================================
