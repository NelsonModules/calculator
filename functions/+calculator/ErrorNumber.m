%=============================================================================
function number = ErrorNumber(errorValue)
  narginchk(1, 1);
  identifier = '';
  message = '';
  try
    identifier = lower(char(errorValue.identifier));
    message = lower(char(errorValue.message));
  catch
    error('calculator:Ti:errorValue', 'An exception value is required.');
  end
  description = [identifier, ' ', message];
  number = 410;
  if contains(description, 'undefined') || contains(description, 'nonexistent')
    number = 960;
  elseif contains(description, 'divide') && contains(description, 'zero')
    number = 250;
  elseif contains(description, 'dimension mismatch') || contains(description, 'size mismatch')
    number = 240;
  elseif contains(description, 'dimension') || contains(description, 'index')
    number = 230;
  elseif contains(description, 'non-real') || contains(description, 'complexresult')
    number = 800;
  elseif contains(description, 'domain') || contains(description, 'range')
    number = 260;
  elseif contains(description, 'singular')
    number = 890;
  elseif contains(description, 'memory')
    number = 670;
  elseif contains(description, 'locked') || contains(description, 'archiv')
    number = 980;
  elseif contains(description, 'too few') || contains(description, 'notenoughinput')
    number = 930;
  elseif contains(description, 'too many')
    number = 940;
  elseif contains(description, 'syntax') || contains(description, 'parse')
    number = 910;
  elseif contains(description, 'label')
    number = 500;
  elseif contains(description, 'argument') || contains(description, 'input')
    number = 40;
  end
end
%=============================================================================
