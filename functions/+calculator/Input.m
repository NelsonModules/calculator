%=============================================================================
function value = Input(name, prompt, asString)
  narginchk(2, 3);
  if nargin < 3
    asString = false;
  end
  name = char(name);
  if ~isvarname(name) || ~isscalar(asString)
    error('calculator:Ti:inputArgument', 'A valid variable name is required.');
  end
  hasDefault = evalin('base', ['exist(''', name, ''', ''var'')']) ~= 0;
  if hasDefault
    defaultValue = evalin('base', name);
    defaultText = ti92FormatValue(defaultValue);
  else
    defaultValue = [];
    defaultText = '';
  end
  if ~ti92HasVisibleApp()
    if ~hasDefault
      error('calculator:Ti:missingInput', 'No value is available for program input %s.', name);
    end
    value = ti92ConvertProgramInput(defaultValue, defaultText, asString);
    return
  end
  answer = inputdlg(char(prompt), 'TI-92 Program Input', 1, {defaultText});
  if isempty(answer)
    if hasDefault
      value = ti92ConvertProgramInput(defaultValue, defaultText, asString);
      return
    end
    error('calculator:Ti:inputCancelled', 'Program input was cancelled.');
  end
  value = ti92ConvertProgramInput([], char(answer{1}), asString);
end
%=============================================================================
