%=============================================================================
function [ok, text, sample] = ti92ProbabilitySample(mode, count, p1, p2)
  sample = [];
  try
    count = round(count);
    if ~isscalar(count) || ~isfinite(count) || count < 1 || count > 1000
      error('calculator:Ti:probabilityCount', 'Sample count must be an integer from 1 through 1000.');
    end
    [distribution, operation] = ti92ProbabilityModeSpec(mode);
    [prefix, parameters] = ti92ProbabilitySpec(distribution, p1, p2);
    ti92EnsureRandomEngine();
    sample = feval([prefix, 'rnd'], parameters{:}, count, 1);
    sample = sample(:);
    text = [char(distribution), ' sample: n=', num2str(count), ...
    ', mean=', num2str(mean(sample), 8), ', min=', num2str(min(sample), 8), ...
    ', max=', num2str(max(sample), 8)];
    ok = true;
  catch e
    text = e.message;
    ok = false;
  end
end

function ti92EnsureRandomEngine()
  try
    rng();
  catch e
    if contains(e.message, 'not initialized')
      rng('shuffle');
    else
      rethrow(e);
    end
  end
end
%=============================================================================
