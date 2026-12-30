%=============================================================================
function ti92CashFlowCommand(source, command)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  [ok, text, result, schedule] = ti92CashFlowCalculate( ...
  state.controls.cashFlowValues.Value, state.controls.cashFlowRate.Value, ...
  state.controls.cashFlowPeriodsPerYear.Value, command);
  state.controls.cashFlowOutput.Text = text;
  if ok
    state.cashFlowSchedule = schedule;
    [tableData, rowNames] = ti92CashFlowTableData(schedule);
    state.controls.cashFlowTable.Data = tableData;
    state.controls.cashFlowTable.RowName = rowNames;
    state.controls.status.Text = ti92StatusText(state, 'CFLOW');
  else
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig . UserData = state;
end
%=============================================================================
