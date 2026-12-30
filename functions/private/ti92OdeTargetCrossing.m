%=============================================================================
function crossing = ti92OdeTargetCrossing(tValues, yValues, parameter)
  if numel(parameter) ~= 2
    error('calculator:Ti:odeAnalysisTargetTargetCrossingRequiresComponent', 'Target crossing requires [component target].');
  end
  crossings = ti92OdeCrossings(tValues, yValues, parameter(1), parameter(2));
  if isempty(crossings)
    error('calculator:Ti:odeAnalysisTargetTargetNotCrossedIntegration', 'The target is not crossed in the integration interval.');
  end
  crossing = crossings(1);
end
%=============================================================================
