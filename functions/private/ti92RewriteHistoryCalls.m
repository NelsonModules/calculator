%=============================================================================
function expression = ti92RewriteHistoryCalls(expression, answers, entries)
  if nargin < 2
    answers = calculator.History('answers');
  end
  if nargin < 3
    entries = calculator.History('entries');
  end
  calculator.History('set', answers, entries);
  expression = char(expression);
  expression = replaceHistoryCalls(expression, 'ans', answers, true);
  expression = replaceHistoryCalls(expression, 'entry', entries, false);
  if ~isempty(regexp(expression, '(?i)(?<![.\w])(ans|entry)\s*\(', 'once'))
    error('calculator:Ti:historySyntax', 'History calls require a literal integer index from 1 through 99.');
  end
end

function text = replaceHistoryCalls(text, name, history, isAnswer)
  for pass = 1:100
    pattern = ['(?i)(?<![.\w])', name, '\s*\(\s*([0-9]+)\s*\)'];
    [first, last, token] = regexp(text, pattern, 'start', 'end', 'tokens', 'once');
    if isempty(first)
      pattern = ['(?i)(?<![.\w])', name, '\s*\(\s*\)'];
      [first, last] = regexp(text, pattern, 'start', 'end', 'once');
      index = 1;
    else
      index = str2double(token{1});
    end
    if isempty(first)
      return
    end
    replacement = historyReplacement(history, index, isAnswer);
    text = [text(1:first - 1), replacement, text(last + 1:end)];
  end
  error('calculator:Ti:historyRecursion', 'History expansion is too deeply nested.');
end

function replacement = historyReplacement(history, index, isAnswer)
  if isAnswer
    item = calculator.History('answer', index);
    record = history{end - index + 1};
    literal = '';
    if isstruct(record) && isscalar(record) && isfield(record, 'literal')
      literal = char(record.literal);
    end
    if isempty(literal)
      calculator.History('set', history, calculator.History('entries'));
      replacement = ['calculator.History(''answer'',', int2str(index), ')'];
    else
      replacement = ['(', literal, ')'];
    end
    unused = item;
  else
    replacement = ['(', calculator.History('entry', index), ')'];
  end
end
%=============================================================================
