%=============================================================================
function result = ti92OdeStepStatistics(tValues)
  steps = diff(tValues);
  result = struct('pointCount', numel(tValues), 'stepCount', numel(steps), ...
  'minimumStep', min(steps), 'maximumStep', max(steps), ...
  'meanStep', mean(steps), 'standardDeviation', std(steps));
end
%=============================================================================
