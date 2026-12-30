%=============================================================================
function [state, ok, message] = ti92RunHomeScript(fig, document)
  state = fig . UserData;
  originalInput = state.controls.input.Value;
  lines = ti92SplitLines(document);
  ok = true;
  executed = 0;
  for k = 1:numel(lines)
    line = strtrim(char(lines{k}));
    if isempty(line) || ti92HomeScriptComment(line)
      continue
    end
    state.controls.input.Value = line;
    fig . UserData = state;
    ti92EvaluateCallback(state.controls.input, []);
    state = fig . UserData;
    executed = executed + 1;
    if endsWith(char(state.controls.status.Text), 'ERROR')
      ok = false;
      message = ['Stopped at line ', int2str(k), ': ', ...
      char(state.history{end})];
      break
    end
  end
  state.controls.input.Value = originalInput;
  if ok
    message = ['Executed ', int2str(executed), ' Home entries.'];
  end
  fig . UserData = state;
end

function result = ti92HomeScriptComment(line)
  result = ti92IsBasicComment(line);
end
%=============================================================================
