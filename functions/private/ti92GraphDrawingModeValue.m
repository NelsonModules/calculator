%=============================================================================
function mode = ti92GraphDrawingModeValue(value)
  if isnumeric(value) && isscalar(value) && any(value == [-1 0 1])
    mode = double(value);
    return
  end
  names = {'Invert', 'Erase', 'Draw'};
  values = [-1 0 1];
  index = find(strcmpi(names, char(value)), 1);
  if isempty(index)
    error('calculator:Ti:graphDrawingMode', 'Invalid drawing mode.');
  end
  mode = values(index);
end
%=============================================================================
