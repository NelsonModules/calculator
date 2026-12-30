%=============================================================================
function text = ti92RewriteDmsLiterals(text, angleMode)
  text = char(text);
  output = '';
  position = 1;
  patterns = localPatterns();
  while position <= length(text)
    if localStartsQuote(text, position)
      [token, position] = localQuotedToken(text, position);
      output = [output, token];
      continue
    end
    [token, count] = localDmsToken(text, position, patterns);
    if count > 0
      seconds = '0';
      if numel(token) >= 3 && ~isempty(token{3})
        seconds = token{3};
      end
      source = ['[', token{1}, ',', token{2}, ',', seconds, ']'];
      output = [output, 'calculator.AngleUnit(''dms'', ''', source, ''', ''', ...
        upper(char(angleMode)), ''')'];
      position = position + count;
    else
      output = [output, text(position)];
      position = position + 1;
    end
  end
  text = output;
end

function patterns = localPatterns()
  number = '(?:\d+(?:\.\d*)?|\.\d+)';
  degree = regexptranslate('escape', char(176));
  minute = regexptranslate('escape', char(39));
  second = regexptranslate('escape', char(34));
  prefix = ['^(', number, ')\s*', degree, '\s*(', number, ')\s*', minute];
  patterns = {[prefix, '\s*(', number, ')\s*', second], prefix};
end

function [token, count] = localDmsToken(text, position, patterns)
  token = {};
  count = 0;
  current = text(position);
  if ~(isstrprop(current, 'digit') || current == '.')
    return
  elseif position > 1 && ...
      (isstrprop(text(position - 1), 'alphanum') || ...
      any(text(position - 1) == ['_' '.']))
    return
  end
  for k = 1:numel(patterns)
    [ending, candidate] = regexp(text(position:end), patterns{k}, ...
    'end', 'tokens', 'once');
    if ~isempty(ending)
      token = candidate;
      count = ending;
      return
    end
  end
end

function result = localStartsQuote(text, position)
  if text(position) == '"'
    result = true;
    return
  elseif text(position) ~= ''''
    result = false;
    return
  end
  previous = find(~isspace(text(1:position - 1)), 1, 'last');
  result = isempty(previous) || ...
  contains('([,{=:+-*/^&|<>~;', text(previous));
end

function [token, next] = localQuotedToken(text, first)
  quote = text(first);
  position = first + 1;
  while position <= length(text)
    if text(position) ~= quote
      position = position + 1;
    elseif position < length(text) && text(position + 1) == quote
      position = position + 2;
    else
      token = text(first:position);
      next = position + 1;
      return
    end
  end
  token = text(first:end);
  next = length(text) + 1;
end
%=============================================================================
