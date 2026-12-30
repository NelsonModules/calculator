%=============================================================================
function lines = ti92NormalizeBasicLines(lines)
  for k = 1:numel(lines)
    line = char(lines{k});
    trimmed = strtrim(line);
    if startsWith(trimmed, ':')
      trimmed = strtrim(trimmed(2:end));
    end
    lines{k} = trimmed;
  end
end
%=============================================================================
