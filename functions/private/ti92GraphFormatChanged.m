%=============================================================================
function ti92GraphFormatChanged(source, event)
  fig = ancestor(source, 'figure');
  state = fig.UserData;
  kinds = {'graph', 'surface'};
  for k = 1:numel(kinds)
    axesName = [kinds{k}, 'Axes'];
    hasAxes = isfield(state.controls, axesName) && ...
    ~isempty(state.controls.(axesName));
    if hasAxes && isgraphics(state.controls.(axesName))
      ti92ApplyGraphFormat(state.controls.(axesName), state, false);
      ti92RefreshPlotViewer(state, kinds{k});
    end
  end
  state.controls.status.Text = ti92StatusText(state, 'FORMAT');
  fig.UserData = state;
end
%=============================================================================
