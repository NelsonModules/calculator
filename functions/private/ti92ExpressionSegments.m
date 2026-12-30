%=============================================================================
function [segments, quoted] = ti92ExpressionSegments(expression)
  segments = {};
  quoted = false(1, 0);
  first = 1;
  count = length(expression);
  while first <= count
    opening = ti92NextOpeningQuote(expression, first);
    if isempty(opening)
      segments{end + 1} = expression(first:end);
      quoted(end + 1) = false;
      break
    end
    if opening > first
      segments{end + 1} = expression(first:opening - 1);
      quoted(end + 1) = false;
    end
    closing = ti92ClosingQuote(expression, opening + 1, expression(opening));
    segments{end + 1} = expression(opening:closing);
    quoted(end + 1) = true;
    first = closing + 1;
  end
  if isempty(segments)
    segments = {''};
    quoted = false;
  end
end

function opening = ti92NextOpeningQuote(expression, first)
  opening = [];
  for k = first:length(expression)
    if expression(k) == char(34) || ...
        (expression(k) == '''' && ti92StartsSingleQuotedText(expression, k))
      opening = k;
      return
    end
  end
end

function result = ti92StartsSingleQuotedText(expression, position)
  previous = find(~isspace(expression(1:position - 1)), 1, 'last');
  if isempty(previous)
    result = true;
    return
  end
  result = contains('([,{=:+-*/^&|<>~;', expression(previous));
end

function closing = ti92ClosingQuote(expression, first, quote)
  closing = length(expression);
  k = first;
  while k <= length(expression)
    if expression(k) ~= quote
      k = k + 1;
    elseif k < length(expression) && expression(k + 1) == quote
      k = k + 2;
    else
      closing = k;
      return
    end
  end
end
%=============================================================================
