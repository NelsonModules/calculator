%=============================================================================
function [ok, text, x, y, discrete] = ti92ProbabilityPlotData(mode, p1, p2)
  x = [];
  y = [];
  discrete = false;
  try
    [distribution, operation] = ti92ProbabilityModeSpec(mode);
    [prefix, parameters, discrete] = ti92ProbabilitySpec(distribution, p1, p2);
    if strcmp(operation, 'inv')
      x = linspace(0.001, 0.999, 500);
      y = feval([prefix, operation], x, parameters{:});
      discrete = false;
      text = [char(distribution), ' inverse plotted'];
      ok = true;
      return
    end
    limits = feval([prefix, 'inv'], [0.001 0.999], parameters{:});
    if any(~isfinite(limits)) || ~isreal(limits) || limits(1) == limits(2)
      limits = ti92ProbabilityFallbackLimits(distribution, p1, p2);
    end
    if discrete
      first = floor(min(limits));
      last = ceil(max(limits));
      if last - first > 500
        last = first + 500;
      end
      x = first:last;
    else
      x = linspace(min(limits), max(limits), 500);
    end
    y = feval([prefix, operation], x, parameters{:});
    text = [char(distribution), ' ', upper(operation), ' plotted'];
    ok = true;
  catch e
    text = e.message;
    ok = false;
  end
end

function limits = ti92ProbabilityFallbackLimits(distribution, p1, p2)
  if strcmp(distribution, 'Beta')
    limits = [0 1];
  elseif strcmp(distribution, 'Uniform')
    limits = sort([p1 p2]);
  elseif any(strcmp(distribution, {'Exponential', 'Gamma', 'Lognormal', ...
      'Weibull', 'Rayleigh', 'Chi-square', 'F'}))
    limits = [0 max(10, 8 * abs(p1))];
  elseif strcmp(distribution, 'Normal')
    limits = p1 + [-4 4] * abs(p2);
  else
    limits = [-5 20];
  end
end
%=============================================================================
