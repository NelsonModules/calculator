%=============================================================================
function [hint, usesParameters] = ti92InferenceHint(mode)
  mode = char(mode);
  usesParameters = false;
  if strcmp(mode, 'One-sample z')
    hint = 'Params = [mean0 sigma]. X contains the sample.';
    usesParameters = true;
  elseif strcmp(mode, 'Two-sample z')
    hint = 'Params = [sigmaX sigmaY]. X and Y contain samples.';
    usesParameters = true;
  elseif strcmp(mode, 'One-proportion z')
    hint = 'X = [successes trials], Params = tested proportion.';
    usesParameters = true;
  elseif strcmp(mode, 'Two-proportion z')
    hint = 'X and Y each contain [successes trials].';
  elseif strcmp(mode, 'Mean t interval')
    hint = 'X contains the sample; Y is ignored.';
  elseif strcmp(mode, 'Chi-square GOF')
    hint = 'X = observed; Y = expected counts or probabilities.';
  elseif strcmp(mode, 'Chi-square independence')
    hint = 'X is a contingency matrix; Y is ignored.';
  else
    hint = 'X and Y define the selected analysis.';
  end
end
%=============================================================================
