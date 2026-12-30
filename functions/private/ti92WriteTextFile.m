%=============================================================================
function ti92WriteTextFile(filename, text)
  fid = fopen(char(filename), 'wt', 'n', 'UTF-8');
  if fid == -1
    error('calculator:Ti:textSave', 'Cannot save file: %s', char(filename));
  end
  try
    fwrite(fid, char(text));
    fclose(fid);
  catch e
    fclose(fid);
    rethrow(e);
  end
end
%=============================================================================
