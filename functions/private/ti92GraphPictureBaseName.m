%=============================================================================
function baseName = ti92GraphPictureBaseName(value, stripIndex)
  if nargin < 2
    stripIndex = false;
  end
  baseName = strtrim(char(value));
  if length(baseName) >= 2 && ...
      ((baseName(1) == '"' && baseName(end) == '"') || ...
      (baseName(1) == '''' && baseName(end) == ''''))
    baseName = baseName(2:end - 1);
  end
  if stripIndex
    baseName = regexprep(baseName, '[0-9]+$', '');
  end
  if isempty(baseName) || ~isvarname([baseName, '1'])
    error('calculator:Ti:graphPictureCycleCyclepicBaseNameForm', 'CyclePic base name must form valid numbered variable names.');
  end
end
%=============================================================================
