%=============================================================================
function ti92PolynomialCommand(source, command)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig . UserData;
  try
    p = eval(state.controls.polyCoefficients.Value);
    if strcmp(command, 'roots')
      result = roots(p);
      titleText = 'roots';
    elseif strcmp(command, 'derivative')
      result = polyder(p);
      titleText = 'derivative coefficients';
    else
      result = polyval(p, state.controls.polyX.Value);
      titleText = ['value at x = ', num2str(state.controls.polyX.Value)];
    end
    state.controls.algebraOutput.Value = ti92SplitLines([titleText, ':', sprintf('\n'), ti92FormatValue(result)]);
    state.controls.status.Text = ti92StatusText(state, 'ALG');
  catch e
    state.controls.algebraOutput.Value = ti92SplitLines(e.message);
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig . UserData = state;
end
%=============================================================================
