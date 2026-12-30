%=============================================================================
function [ok, text, result, schedule] = ti92CashFlowCalculate( ...
  flowsText, ratePercent, periodsPerYear, command)
  result = [];
  schedule = [];
  try
    flows = eval(char(flowsText));
    if ~isnumeric(flows) || ~isvector(flows) || numel(flows) < 2 || any(~isfinite(flows))
      error('calculator:Ti:cashFlows', 'Cash flows must be a finite numeric vector with at least two values.');
    end
    if ~isscalar(periodsPerYear) || periodsPerYear < 1 || ...
      periodsPerYear ~= fix(periodsPerYear)
      error('calculator:Ti:cashFlowPeriodsPerYear', 'Periods per year must be a positive integer.');
    end
    flows = flows(:);
    periodicRate = ratePercent / (100 * periodsPerYear);
    if periodicRate <= -1
      error('calculator:Ti:cashFlowRate', 'Periodic rate must be greater than -100%.');
    end
    if strcmp(command, 'irr')
      periodicRate = ti92CashFlowIrr(flows, periodicRate);
      result = 100 * periodsPerYear * periodicRate;
      text = ['IRR = ', num2str(result, 12), ' %'];
    else
      schedule = ti92CashFlowSchedule(flows, periodicRate);
      if strcmp(command, 'npv')
        result = sum(schedule(:, 4));
        text = ['NPV = ', num2str(result, 12)];
      elseif strcmp(command, 'payback')
        result = ti92PaybackPeriod(flows);
        text = ['Payback = ', num2str(result, 12), ' periods'];
      elseif strcmp(command, 'discounted')
        result = ti92PaybackPeriod(schedule(:, 4));
        text = ['Discounted payback = ', num2str(result, 12), ' periods'];
      else
        error('calculator:Ti:cashFlowCommand', 'Unknown cash flow command: %s', command);
      end
    end
    if isempty(schedule)
      schedule = ti92CashFlowSchedule(flows, periodicRate);
    end
    ok = true;
  catch e
    text = e.message;
    ok = false;
  end
end

function schedule = ti92CashFlowSchedule(flows, rate)
  periods = (0:numel(flows) - 1)';
  factors = (1 + rate) .^ (-periods);
  present = flows .* factors;
  schedule = [periods flows factors present cumsum(present)];
end

function period = ti92PaybackPeriod(flows)
  cumulative = cumsum(flows);
  index = find(cumulative >= 0, 1);
  if isempty(index)
    error('calculator:Ti:cashFlowPayback', 'Cash flows do not reach payback.');
  elseif index == 1
    period = 0;
  else
    previous = cumulative(index - 1);
    currentFlow = flows(index);
    if currentFlow <= 0
      period = index - 1;
    else
      period = index - 2 + (-previous / currentFlow);
    end
  end
end

function rate = ti92CashFlowIrr(flows, guess)
  equation = @(r) ti92CashFlowNpvAtRate(flows, r);
  grid = [-0.999, linspace(-0.99, 1, 300), logspace(log10(1.05), 4, 180)];
  values = zeros(size(grid));
  for k = 1:numel(grid)
    values(k) = equation(grid(k));
  end
  brackets = find(isfinite(values(1:end - 1)) & isfinite(values(2:end)) & ...
  values(1:end - 1) .* values(2:end) <= 0);
  if isempty(brackets)
    error('calculator:Ti:cashFlowIrr', 'Cash flows do not have an IRR in the supported rate range.');
  end
  rootsFound = zeros(size(brackets));
  for k = 1:numel(brackets)
    rootsFound(k) = ti92CashFlowBisection( ...
    equation, grid(brackets(k)), grid(brackets(k) + 1));
  end
  [~, index] = min(abs(rootsFound - guess));
  rate = rootsFound(index);
end

function root = ti92CashFlowBisection(equation, lower, upper)
  lowerValue = equation(lower);
  for iteration = 1:80
    root = (lower + upper) / 2;
    rootValue = equation(root);
    if abs(rootValue) < 1e-12
      return
    end
    if lowerValue * rootValue <= 0
      upper = root;
    else
      lower = root;
      lowerValue = rootValue;
    end
  end
end

function value = ti92CashFlowNpvAtRate(flows, rate)
  value = 0;
  discount = 1;
  for k = 1:numel(flows)
    value = value + flows(k) / discount;
    discount = discount * (1 + rate);
  end
end
%=============================================================================
