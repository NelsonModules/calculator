%=============================================================================
function expanded = ti92ExpandSingleLineIf(lines)
  expanded = {};
  index = 1;
  while index <= numel(lines)
    line = strtrim(lines{index});
    if ~ti92IsShortIf(line)
      expanded{end + 1} = lines{index};
      index = index + 1;
      continue
    end
    target = ti92NextInstruction(lines, index + 1);
    if target == 0
      error('calculator:Ti:ifSyntaxSingleLineIfRequires', 'A single-line If requires a following instruction.');
    end
    ti92ValidateSingleInstruction(lines{target});
    expanded{end + 1} = [line, ' Then'];
    for k = index + 1:target
      expanded{end + 1} = lines{k};
    end
    expanded{end + 1} = 'EndIf';
    index = target + 1;
  end
  expanded = expanded(:);
end

function tf = ti92IsShortIf(line)
  lowerLine = lower(strtrim(line));
  tf = startsWith(lowerLine, 'if ') && ~endsWith(lowerLine, ' then');
end

function index = ti92NextInstruction(lines, startIndex)
  index = 0;
  for k = startIndex:numel(lines)
    line = strtrim(lines{k});
    if ~ti92IsBasicComment(line)
      index = k;
      return
    end
  end
end

function ti92ValidateSingleInstruction(line)
  lowerLine = lower(strtrim(line));
  structural = {'if ', 'elseif ', 'else', 'endif', 'for ', 'endfor', ...
  'while ', 'endwhile', 'loop', 'endloop', 'try', 'endtry', 'lbl '};
  for k = 1:numel(structural)
    token = structural{k};
    if strcmp(lowerLine, token) || startsWith(lowerLine, token)
      error('calculator:Ti:ifSyntaxSingleLineIfCannot', 'A single-line If cannot directly control: %s', strtrim(line));
    end
  end
end
%=============================================================================
