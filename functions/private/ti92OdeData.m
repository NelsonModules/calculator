%=============================================================================
function [ok, text, tValues, yValues] = ...
  ti92OdeData(expression, initialText, first, last, method, steps)
  tValues = [];
  yValues = [];
  try
    if nargin < 5
      method = 'Adaptive RK';
    end
    if nargin < 6
      steps = 200;
    end
    if ~isscalar(first) || ~isscalar(last) || ~isfinite(first) || ...
      ~isfinite(last) || last <= first
      error('calculator:Ti:odeRange', 'ODE end time must be greater than start time.');
    end
    initial = eval(char(initialText));
    if ~isnumeric(initial) || ~isvector(initial) || isempty(initial) || ...
      any(~isfinite(initial))
      error('calculator:Ti:odeInitial', 'Initial ODE values must be a finite numeric vector.');
    end
    ode = @(t, y) ti92OdeEvaluateSlope(t, y, expression);
    if strcmp(method, 'Adaptive RK')
      [tValues, yValues] = ode45(ode, [first last], initial(:));
    else
      steps = ti92ValidateOdeSteps(steps);
      [tValues, yValues] = ti92FixedStepOde(ode, initial, first, last, method, steps);
    end
    text = [method, ': ', num2str(numel(tValues)), ' time points.'];
    ok = true;
  catch e
    text = e.message;
    ok = false;
  end
end

function steps = ti92ValidateOdeSteps(steps)
  if ~isscalar(steps) || ~isfinite(steps) || steps < 10 || steps > 10000
    error('calculator:Ti:odeSteps', 'ODE steps must be between 10 and 10000.');
  end
  steps = round(steps);
end

function [tValues, yValues] = ti92FixedStepOde(ode, initial, first, last, method, steps)
  if ~strcmp(method, 'Euler') && ~strcmp(method, 'RK4')
    error('calculator:Ti:odeMethod', 'Unknown ODE solver method.');
  end
  tValues = linspace(first, last, steps + 1)';
  stepSize = (last - first) / steps;
  stateCount = numel(initial);
  yValues = zeros(steps + 1, stateCount);
  yValues(1, :) = reshape(initial, 1, []);
  for k = 1:steps
    t = tValues(k);
    y = reshape(yValues(k, :), [], 1);
    k1 = ode(t, y);
    if strcmp(method, 'Euler')
      next = y + stepSize * k1;
    else
      k2 = ode(t + stepSize / 2, y + stepSize * k1 / 2);
      k3 = ode(t + stepSize / 2, y + stepSize * k2 / 2);
      k4 = ode(t + stepSize, y + stepSize * k3);
      next = y + stepSize * (k1 + 2 * k2 + 2 * k3 + k4) / 6;
    end
    yValues(k + 1, :) = reshape(next, 1, []);
  end
end
%=============================================================================
