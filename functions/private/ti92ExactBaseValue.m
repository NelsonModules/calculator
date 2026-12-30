%=============================================================================
function [matched, value] = ti92ExactBaseValue(text, baseMode)
  matched = false;
  value = [];
  if strcmpi(baseMode, 'Dec')
    return
  end
  token = regexp(strtrim(char(text)), '^([+-]?)([0-9]+)$', 'tokens', 'once');
  if isempty(token)
    return
  end
  unsigned = 0;
  for k = 1:length(token{2})
    unsigned = mod(unsigned * 10 + double(token{2}(k) - '0'), 4294967296);
  end
  if strcmp(token{1}, '-')
    unsigned = mod(-unsigned, 4294967296);
  end
  value = unsigned;
  if value >= 2147483648
    value = value - 4294967296;
  end
  matched = true;
end
%=============================================================================
