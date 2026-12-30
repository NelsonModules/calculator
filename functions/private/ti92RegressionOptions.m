%=============================================================================
function options = ti92RegressionOptions(command, value)
  command = ti92RegressionCommandId(command);
  options = struct('iterations', [], 'period', []);
  if nargin >= 2 && ~isempty(value)
    options = value;
  end
  if strcmp(command, 'sinusoidal')
    options.iterations = ti92RegressionOption(options, 'iterations', 8, 1, 16);
    options.period = ti92OptionalPositivePeriod(options);
  elseif strcmp(command, 'logistic')
    options.iterations = ti92RegressionOption(options, 'iterations', 64, 1, 1000);
  end
end

function value = ti92RegressionOption(options, name, fallback, minimum, maximum)
  value = fallback;
  if isfield(options, name) && ~isempty(options.(name))
    value = options.(name);
  end
  if ~isnumeric(value) || ~isscalar(value) || ~isfinite(value) || ...
      value ~= round(value) || value < minimum || value > maximum
    error('calculator:Ti:regressionOptionSIntegerFromS', '%s must be an integer from %s through %s.', name, num2str(minimum), num2str(maximum));
  end
end

function period = ti92OptionalPositivePeriod(options)
  period = [];
  if isfield(options, 'period') && ~isempty(options.period)
    period = options.period;
    if ~isnumeric(period) || ~isscalar(period) || ...
        ~isfinite(period) || period <= 0
      error('calculator:Ti:regressionOptionPeriodPositiveFiniteScalar', 'period must be a positive finite scalar.');
    end
  end
end
%=============================================================================
