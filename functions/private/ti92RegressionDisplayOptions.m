%=============================================================================
function [frequencyText, maskText] = ti92RegressionDisplayOptions(command, arguments)
  frequencyText = '[]';
  maskText = '[]';
  command = lower(char(command));
  if strcmp(command, 'logistic')
    frequencyIndex = 4;
    categoryIndex = 5;
    includeIndex = 6;
  elseif strcmp(command, 'sinreg')
    frequencyIndex = 0;
    categoryIndex = 5;
    includeIndex = 6;
  else
    frequencyIndex = 3;
    categoryIndex = 4;
    includeIndex = 5;
  end
  if frequencyIndex > 0 && numel(arguments) >= frequencyIndex && ...
      ~isempty(arguments{frequencyIndex})
    frequencyText = char(arguments{frequencyIndex});
  end
  if numel(arguments) >= includeIndex && ...
      ~isempty(arguments{categoryIndex}) && ~isempty(arguments{includeIndex})
    maskText = ['ismember(', char(arguments{categoryIndex}), ...
    ',', char(arguments{includeIndex}), ')'];
  end
end
%=============================================================================
