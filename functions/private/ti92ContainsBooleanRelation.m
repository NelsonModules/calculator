%=============================================================================
function result = ti92ContainsBooleanRelation(expression)
  result = false;
  [segments, quoted] = ti92ExpressionSegments(char(expression));
  for k = 1:numel(segments)
    if quoted(k)
      continue
    end
    text = segments{k};
    hasLogic = ~isempty(regexp(text, '(?i)\<(and|or|xor|not)\>', 'once'));
    hasRelation = ~isempty(regexp(text, '<=|>=|~=|!=|=|<|>', 'once'));
    if hasLogic && hasRelation
      result = true;
      return
    end
  end
end
%=============================================================================
