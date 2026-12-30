%=============================================================================
function names = ti92BasicLocalNames(source)
  lines = ti92NormalizeBasicLines(ti92SplitLines(source));
  names = {};
  for k = 1:numel(lines)
    line = strtrim(lines{k});
    if ~startsWith(lower(line), 'local ')
      continue
    end
    declared = ti92SplitArguments(strtrim(line(7:end)), ',');
    for j = 1:numel(declared)
      name = strtrim(declared{j});
      if ~isvarname(name)
        error('calculator:Ti:localName', 'Invalid Local variable: %s', name);
      end
      if ~any(strcmpi(names, name))
        names{end + 1} = name;
      end
    end
  end
end
%=============================================================================
