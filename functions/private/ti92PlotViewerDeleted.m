%=============================================================================
function ti92PlotViewerDeleted(viewer, event)
  data = viewer.UserData;
  if ~isstruct(data) || ~isfield(data, 'MainFigure')
    return
  end
  mainFigure = data.MainFigure;
  if isempty(mainFigure) || ~isgraphics(mainFigure)
    return
  end
  state = mainFigure.UserData;
  kind = data.Kind;
  rendererName = [kind, 'RenderFigure'];
  if isfield(state.controls, rendererName)
    renderer = state.controls.(rendererName);
    if ~isempty(renderer) && isgraphics(renderer)
      delete(renderer);
    end
    state.controls.(rendererName) = [];
  end
  state.controls.([kind, 'Figure']) = [];
  state.controls.([kind, 'ImageControl']) = [];
  state.controls.([kind, 'Axes']) = [];
  if strcmp(kind, 'graph')
    state.controls.graphTraceLabel = [];
  end
  state = ti92RemovePlotRenderFile(state, kind);
  mainFigure.UserData = state;
end

function state = ti92RemovePlotRenderFile(state, kind)
  name = [kind, 'RenderFile'];
  if ~isfield(state, name)
    return
  end
  tempRoot = ti92TempDirectory();
  filename = state.(name);
  if startsWith(filename, tempRoot) && isfile(filename)
    delete(filename);
  end
  state = rmfield(state, name);
end
%=============================================================================
