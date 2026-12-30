%=============================================================================
function command = ti92RegressionCommandId(value)
  key = lower(regexprep(char(value), '[ _-]', ''));
  if any(strcmp(key, {'linear', 'linreg'}))
    command = 'linear';
  elseif any(strcmp(key, {'quadratic', 'quadreg'}))
    command = 'quadratic';
  elseif any(strcmp(key, {'cubic', 'cubicreg'}))
    command = 'cubic';
  elseif any(strcmp(key, {'quartic', 'quartreg'}))
    command = 'quartic';
  elseif any(strcmp(key, {'logarithmic', 'logreg', 'lnreg'}))
    command = 'logarithmic';
  elseif any(strcmp(key, {'power', 'powerreg'}))
    command = 'power';
  elseif any(strcmp(key, {'exponential', 'expreg'}))
    command = 'exponential';
  elseif any(strcmp(key, {'medianmedian', 'medmed'}))
    command = 'medianmedian';
  elseif any(strcmp(key, {'sinusoidal', 'sinreg'}))
    command = 'sinusoidal';
  elseif strcmp(key, 'logistic')
    command = 'logistic';
  else
    error('calculator:Ti:statisticsCommand', 'Unknown regression command: %s', char(value));
  end
end
%=============================================================================
