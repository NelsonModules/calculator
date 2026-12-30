%=============================================================================
function roots = ti92OdeEquilibria(expression, time, range)
  if numel(range) ~= 2 || range(2) <= range(1)
    error('calculator:Ti:odeAnalysisRange', 'Equilibrium range must be [minimum maximum].');
  end
  samples = linspace(range(1), range(2), 801);
  values = zeros(size(samples));
  for k = 1:numel(samples)
    values(k) = ti92OdeEvaluateSlope(time, samples(k), expression);
  end
  roots = samples(abs(values) <= 1e-10);
  for k = 1:numel(samples) - 1
    if values(k) * values(k + 1) < 0
      roots(end + 1) = ti92OdeBisection(expression, time, ...
      samples(k), samples(k + 1), values(k));
    end
  end
  if isempty(roots)
    roots = zeros(0, 1);
  else
    roots = unique(round(roots * 1e10) / 1e10).';
  end
end

function root = ti92OdeBisection(expression, time, left, right, leftValue)
  for iteration = 1:60
    middle = (left + right) / 2;
    middleValue = ti92OdeEvaluateSlope(time, middle, expression);
    if abs(middleValue) <= 1e-12
      left = middle;
      right = middle;
      break
    elseif leftValue * middleValue <= 0
      right = middle;
    else
      left = middle;
      leftValue = middleValue;
    end
  end
  root = (left + right) / 2;
end
%=============================================================================
