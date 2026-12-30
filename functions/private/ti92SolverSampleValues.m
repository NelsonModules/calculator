%=============================================================================
function values = ti92SolverSampleValues(fn, samples)
  values = zeros(size(samples));
  for k = 1:numel(samples)
    values(k) = fn(samples(k));
  end
  if ~isreal(values)
    error('calculator:Ti:solverSamples', 'Sampled Solver expressions must return real values.');
  end
end
%=============================================================================
