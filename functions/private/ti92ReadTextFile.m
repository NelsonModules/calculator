%=============================================================================
function text = ti92ReadTextFile(filename)
  fid = fopen(char(filename), 'rt', 'n', 'UTF-8');
  if fid == -1
    error('calculator:Ti:textOpen', 'Cannot open file: %s', char(filename));
  end
  try
    text = fread(fid, '*char').';
    fclose(fid);
  catch e
    fclose(fid);
    rethrow(e);
  end
end
%=============================================================================
