%=============================================================================
function ti92ExportAmortizationCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  schedule = state.financeSchedule;
  if isempty(schedule)
    [ok, text, schedule] = ti92FinanceCalculate(state.controls.financePV.Value, ...
    state.controls.financeFV.Value, state.controls.financeRate.Value, ...
    state.controls.financePeriods.Value, state.controls.financePayment.Value, 'amortization', ...
    state.controls.financePaymentsPerYear.Value, state.controls.financeTiming.Value);
    if ~ok
      state.controls.financeOutput.Text = text;
      state.controls.status.Text = ti92StatusText(state, 'ERROR');
      fig . UserData = state;
      return
    end
  end
  [file, path] = uiputfile({'*.csv', 'CSV schedule'}, ...
  'Export amortization schedule', 'amortization.csv');
  if isequal(file, 0)
    return
  end
  try
    ti92WriteLabeledMatrixCsv(fullfile(path, file), ...
    {'period', 'payment', 'interest', 'principal', 'balance'}, schedule);
    state.financeSchedule = schedule;
    state.controls.financeOutput.Text = [char(file), ...
    ' exported. Columns: period, payment, interest, principal, balance.'];
    state.controls.status.Text = ti92StatusText(state, 'FIN');
  catch e
    state.controls.financeOutput.Text = e.message;
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig . UserData = state;
end
%=============================================================================
