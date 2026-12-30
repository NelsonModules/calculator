%=============================================================================
function ti92UseGraphExpression(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig . UserData;
  try
    [state, expressions, labels, styles] = ti92PrepareGraphSeries(state);
    state.controls.input.Value = strjoin(expressions, '; ');
  catch e
    ti92SetGraphPreview(state.controls.graphPreview, e.message);
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
    fig.UserData = state;
    return
  end
  state = ti92HideApplications(state);
  state.controls.status.Text = ti92StatusText(state, 'MAIN');
  fig . UserData = state;
end
%=============================================================================
