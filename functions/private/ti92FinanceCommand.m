%=============================================================================
function ti92FinanceCommand(source, command)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  [ok, text, result] = ti92FinanceCalculate(state.controls.financePV.Value, ...
  state.controls.financeFV.Value, state.controls.financeRate.Value, ...
  state.controls.financePeriods.Value, state.controls.financePayment.Value, command, ...
  state.controls.financePaymentsPerYear.Value, state.controls.financeTiming.Value);
  if ok && strcmp(command, 'amortization')
    state.controls.financeOutput.Text = sprintf( ...
    '%d periods generated. Total interest: %.12g. Export CSV for the full schedule.', ...
    size(result, 1), sum(result(:, 3)));
  else
    state.controls.financeOutput.Text = text;
  end
  if ok
    if strcmp(command, 'present')
      state.controls.financePV.Value = result;
    elseif strcmp(command, 'future')
      state.controls.financeFV.Value = result;
    elseif strcmp(command, 'payment')
      state.controls.financePayment.Value = result;
    elseif strcmp(command, 'rate')
      state.controls.financeRate.Value = result;
    elseif strcmp(command, 'periods')
      state.controls.financePeriods.Value = result;
    elseif strcmp(command, 'amortization')
      state.financeSchedule = result;
    end
    state.controls.status.Text = ti92StatusText(state, 'FIN');
  else
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig . UserData = state;
end
%=============================================================================
