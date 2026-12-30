%=============================================================================
function label = ti92SubprogramEntryLabel(source)
  lines = ti92NormalizeBasicLines(ti92SplitLines(source));
  labels = {};
  for k = 1:numel(lines)
    line = strtrim(lines{k});
    if startsWith(lower(line), 'lbl ')
      labels{end + 1} = lower(strtrim(line(5:end)));
    end
  end
  base = 'ti92InternalSubprogramEntry';
  label = base;
  suffix = 1;
  while any(strcmp(labels, lower(label)))
    label = [base, num2str(suffix)];
    suffix = suffix + 1;
  end
end
%=============================================================================
