%=============================================================================
function ti92EvaluateCallback(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig . UserData;
  expression = state.controls.input.Value;
  try
    executionExpression = ti92RewriteHistoryCalls(expression, ...
    state.answerHistory, state.entryHistory);
    [handled, state, ok, text, value] = ...
    ti92ApplicationCommand(state, executionExpression);
  catch e
    executionExpression = char(expression);
    handled = true;
    ok = false;
    text = e.message;
    value = [];
  end
  if ~handled
    [ok, text, value] = ti92EvaluateExpression(executionExpression, state.resultMode, ...
    state.displayDigits, state.numberFormat, state.complexFormat, state.angleMode, ...
    state.vectorFormat, state.varLinkEntries, state.displayFormat, state.baseMode);
  end
  if ~isempty(strtrim(char(expression)))
    state.entryHistory{end + 1} = char(expression);
    if numel(state.entryHistory) > 99
      state.entryHistory = state.entryHistory(end - 98:end);
    end
    state.entryIndex = numel(state.entryHistory) + 1;
  end
  if ok
    if ~isempty(value)
      state.lastAnswer = value;
      state.answerHistory{end + 1} = ...
      ti92MakeAnswerRecord(value, text, state.resultMode);
      if numel(state.answerHistory) > 99
        state.answerHistory = state.answerHistory(end - 98:end);
      end
    end
    state.controls.status.Text = ti92StatusText(state, 'DONE');
  else
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  state = ti92AppendHistory(state, ['> ', char(expression)], text);
  ti92SetHistoryControl(state.controls.homeMirror, state.history);
  fig . UserData = state;
  ti92ApplyPendingGraphCommand(source, event);
end
%=============================================================================
