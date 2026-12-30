%=============================================================================
function text = ti92FormatByteCount(bytes)
  bytes = max(0, double(bytes));
  if bytes < 1024
    text = [num2str(round(bytes)), ' B'];
  elseif bytes < 1024 ^ 2
    text = [num2str(bytes / 1024, '%.1f'), ' KiB'];
  else
    text = [num2str(bytes / (1024 ^ 2), '%.2f'), ' MiB'];
  end
end
%=============================================================================
