%=============================================================================
function ti92ProbabilitySampleCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  [ok, text, sample] = ti92ProbabilitySample(state.controls.probabilityMode.Value, ...
  state.controls.probabilityCount.Value, state.controls.probabilityP1.Value, ...
  state.controls.probabilityP2.Value);
  if ok
    state.controls.dataName.Value = 'probability_sample';
    state.controls.dataType.Value = 'List';
    state.controls.dataTable.Data = sample;
    state.controls.dataTable.ColumnName = {'sample'};
    state.controls.dataTable.ColumnEditable = true;
    state.controls.dataRows.Value = numel(sample);
    state.controls.dataColumns.Value = 1;
    state.controls.dataStatus.Text = 'Sample ready';
    state.controls.probabilityOutput.Text = [text, '. Sent to Data/Matrix.'];
    state.controls.status.Text = ti92StatusText(state, 'PROB');
  else
    state.controls.probabilityOutput.Text = text;
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig . UserData = state;
end
%=============================================================================
