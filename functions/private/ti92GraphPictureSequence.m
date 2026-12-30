%=============================================================================
function names = ti92GraphPictureSequence(baseName, count)
  names = cell(1, count);
  for k = 1:count
    names{k} = [baseName, int2str(k)];
  end
end
%=============================================================================
