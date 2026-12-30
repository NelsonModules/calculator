%=============================================================================
function ti92GraphDrawingCallback(source, event, action)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig.UserData;
  try
    if strcmp(action, 'plot')
      ti92Plot2DCallback(source, event);
      return
    elseif strcmp(action, 'add') || strcmp(action, 'replace')
      [object, unused] = ti92CreateGraphDrawing( ...
      state.controls.graphDrawType.Value, state.controls.graphDrawPrimary.Value, ...
      state.controls.graphDrawSecondary.Value, state.controls.graphDrawColor.Value, ...
      state.controls.graphDrawStyle.Value, ...
      ti92GraphDrawingModeValue(state.controls.graphDrawMode.Value));
      if strcmp(action, 'replace') && ~isempty(state.graphDrawObjects)
        index = ti92SelectedGraphDrawing(state);
        state.graphDrawObjects(index) = object;
        message = ['Drawing ', num2str(index), ' replaced.'];
      else
        state.graphDrawObjects(end + 1) = object;
        message = ['Drawing ', num2str(numel(state.graphDrawObjects)), ' added.'];
      end
    elseif strcmp(action, 'delete')
      if isempty(state.graphDrawObjects)
        state.controls.graphDrawStatus.Text = 'No drawing to delete.';
        fig.UserData = state;
        return
      end
      index = ti92SelectedGraphDrawing(state);
      state.graphDrawObjects(index) = [];
      message = 'Drawing deleted.';
    elseif strcmp(action, 'clear')
      state.graphDrawObjects = struct('type', {}, 'primary', {}, ...
      'secondary', {}, 'color', {}, 'style', {}, 'mode', {});
      message = 'All drawings cleared.';
    else
      error('calculator:Ti:graphDrawingAction', 'Unknown graph drawing action.');
    end
    state.controls.graphDrawList.Items = ...
    ti92GraphDrawingObjectItems(state.graphDrawObjects);
    state.controls.graphDrawList.Value = state.controls.graphDrawList.Items{1};
    state.controls.graphDrawStatus.Text = message;
    state.controls.status.Text = ti92StatusText(state, 'DRAW');
    fig.UserData = state;
    if isfield(state.controls, 'graphAxes') && isgraphics(state.controls.graphAxes)
      ti92Plot2DCallback(source, event);
    end
  catch e
    state.controls.graphDrawStatus.Text = e.message;
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
    fig.UserData = state;
  end
end

function index = ti92SelectedGraphDrawing(state)
  items = state.controls.graphDrawList.Items;
  selected = state.controls.graphDrawList.Value;
  index = find(strcmp(items, selected), 1);
  if isempty(index) || index > numel(state.graphDrawObjects)
    index = 1;
  end
end
%=============================================================================
