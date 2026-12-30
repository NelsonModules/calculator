%=============================================================================
function ti92StopTimer(value)
  if isempty(value)
    return
  end
  try
    if isvalid(value)
      stop(value);
    end
  catch
  end
  try
    if isvalid(value)
      delete(value);
    end
  catch
  end
end
%=============================================================================
