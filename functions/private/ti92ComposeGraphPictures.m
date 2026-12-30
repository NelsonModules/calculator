%=============================================================================
function image = ti92ComposeGraphPictures(current, stored, mode, position)
  current = ti92GraphPictureBytes(current);
  stored = ti92GraphPictureBytes(stored);
  mode = upper(strtrim(char(mode)));
  row = position(1) + 1;
  column = position(2) + 1;
  rows = row:row + size(stored, 1) - 1;
  columns = column:column + size(stored, 2) - 1;
  target = current(rows, columns, :);
  if strcmp(mode, 'REPLACE')
    target = stored;
  elseif strcmp(mode, 'OR')
    target = bitor(target, stored);
  elseif strcmp(mode, 'AND')
    target = bitand(target, stored);
  elseif strcmp(mode, 'XOR')
    target = bitxor(target, stored);
  else
    error('calculator:Ti:graphPictureMode', 'Graph picture mode must be OR, Replace, AND, or XOR.');
  end
  image = current;
  image(rows, columns, :) = target;
end
%=============================================================================
