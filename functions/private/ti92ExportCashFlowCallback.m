%=============================================================================
function ti92ExportCashFlowCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  schedule = state.cashFlowSchedule;
  if isempty(schedule)
    [ok, text, result, schedule] = ti92CashFlowCalculate( ...
    state.controls.cashFlowValues.Value, state.controls.cashFlowRate.Value, ...
    state.controls.cashFlowPeriodsPerYear.Value, 'npv');
    if ~ok
      state.controls.cashFlowOutput.Text = text;
      state.controls.status.Text = ti92StatusText(state, 'ERROR');
      fig . UserData = state;
      return
    end
  end
  [file, path] = uiputfile({'*.csv', 'CSV schedule'}, ...
  'Export cash flow schedule', 'cash-flow.csv');
  if isequal(file, 0)
    return
  end
  try
    ti92WriteLabeledMatrixCsv(fullfile(path, file), ...
    {'period', 'cash_flow', 'discount_factor', 'present_value', 'cumulative_value'}, ...
    schedule);
    state.cashFlowSchedule = schedule;
    state.controls.cashFlowOutput.Text = [char(file), ' exported.'];
    state.controls.status.Text = ti92StatusText(state, 'CFLOW');
  catch e
    state.controls.cashFlowOutput.Text = e.message;
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig . UserData = state;
end
%=============================================================================
