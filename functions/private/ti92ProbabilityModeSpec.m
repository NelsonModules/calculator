%=============================================================================
function [distribution, operation] = ti92ProbabilityModeSpec(mode)
  mode = char(mode);
  if endsWith(mode, ' PDF')
    distribution = mode(1:end - 4);
    operation = 'pdf';
  elseif endsWith(mode, ' CDF')
    distribution = mode(1:end - 4);
    operation = 'cdf';
  elseif endsWith(mode, ' Inverse')
    distribution = mode(1:end - 8);
    operation = 'inv';
  else
    error('calculator:Ti:probabilityModeUnknownProbabilityModeS', 'Unknown probability mode: %s', mode);
  end
end
%=============================================================================
