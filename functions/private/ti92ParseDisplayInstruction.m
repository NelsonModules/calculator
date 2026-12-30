%=============================================================================
function [expression, instruction, source] = ti92ParseDisplayInstruction(expression)
  expression = strtrim(char(expression));
  source = expression;
  instruction = '';
  [segments, quoted] = ti92ExpressionSegments(expression);
  for k = 1:numel(segments)
    if quoted(k), continue; end
    segments{k} = strrep(segments{k}, char(9658), ' 4');
    segments{k} = strrep(segments{k}, char(9654), ' 4');
    segments{k} = strrep(segments{k}, char(8594), ' 4');
  end
  normalized = strjoin(segments, '');
  token = regexp(normalized, ...
  '(?i)\s4(dd|dms|polar|rect|cylind|sphere|bin|dec|hex)\s*$', ...
  'tokens', 'once');
  if isempty(token)
    for k = 1:numel(segments)
      if ~quoted(k) && ~isempty(regexp(segments{k}, ...
          '(?i)\s4(dd|dms|polar|rect|cylind|sphere|bin|dec|hex)\>', 'once'))
        error('calculator:Ti:displayInstructionPosition', 'A display instruction is allowed only at the end of an entry.');
      end
    end
    return
  end
  start = regexp(normalized, ...
  '(?i)\s4(dd|dms|polar|rect|cylind|sphere|bin|dec|hex)\s*$', ...
  'start', 'once');
  expression = strtrim(normalized(1:start - 1));
  source = expression;
  instruction = lower(token{1});
  if isempty(expression)
    error('calculator:Ti:displayInstructionDisplayInstructionRequiresExpression2', 'A display instruction requires an expression.');
  end
end
%=============================================================================
