%=============================================================================
function ti92ReportCallbackError(source, exception, context)
  message = ti92CallbackErrorMessage(exception);
  mainFigure = ti92CallbackMainFigure(source);
  if ~isempty(mainFigure) && isgraphics(mainFigure)
    try
      state = mainFigure.UserData;
      if isstruct(state) && isfield(state, 'controls')
        if isfield(state.controls, 'status') && ...
            isgraphics(state.controls.status)
          state.controls.status.Text = ti92StatusText(state, 'ERROR');
        end
        if isfield(state, 'history') && isfield(state.controls, 'history')
          state = ti92AppendHistory(state, ['Error [', context, ']'], message);
          if isfield(state.controls, 'homeMirror') && ...
              isgraphics(state.controls.homeMirror)
            ti92SetHistoryControl(state.controls.homeMirror, state.history);
          end
        end
        mainFigure.UserData = state;
        return
      end
    catch
    end
  end
  fprintf(2, 'Calculator error [%s]: %s\n', char(context), message);
end

function message = ti92CallbackErrorMessage(exception)
  message = 'The requested operation failed.';
  try
    if ~isempty(exception.message)
      message = char(exception.message);
    end
  catch
  end
end

function mainFigure = ti92CallbackMainFigure(source)
  mainFigure = [];
  try
    candidate = ancestor(source, 'figure');
    if ~isempty(candidate) && strcmp(candidate.Tag, 'ti92App')
      mainFigure = candidate;
      return
    end
    data = candidate.UserData;
    if isstruct(data) && isfield(data, 'MainFigure') && ...
        isgraphics(data.MainFigure)
      mainFigure = data.MainFigure;
    end
  catch
  end
end
%=============================================================================
