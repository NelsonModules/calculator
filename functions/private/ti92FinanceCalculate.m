%=============================================================================
function [ok, text, result] = ti92FinanceCalculate( ...
  pv, fv, ratePercent, periods, payment, command, paymentsPerYear, timing)
  result = [];
  if nargin < 7
    paymentsPerYear = 1;
  end
  if nargin < 8
    timing = 'End';
  end
  try
    if ~strcmp(command, 'periods') && ...
      (~isscalar(periods) || periods <= 0 || periods ~= fix(periods))
      error('calculator:Ti:periods', 'Periods must be a positive integer.');
    end
    if ~isscalar(paymentsPerYear) || paymentsPerYear <= 0 || ...
      paymentsPerYear ~= fix(paymentsPerYear)
      error('calculator:Ti:paymentsPerYear', 'Payments per year must be a positive integer.');
    end
    due = strcmpi(char(timing), 'Beginning');
    if ~due && ~strcmpi(char(timing), 'End')
      error('calculator:Ti:paymentTiming', 'Payment timing must be End or Beginning.');
    end
    rate = ratePercent / (100 * paymentsPerYear);
    if strcmp(command, 'payment')
      if rate == 0
        result = -(fv + pv) / periods;
      else
        growth = (1 + rate)^periods;
        result = -(fv + pv * growth) * rate / ((growth - 1) * (1 + rate * due));
      end
      text = ['payment = ', num2str(result, 15)];
    elseif strcmp(command, 'future')
      if rate == 0
        result = -(pv + payment * periods);
      else
        growth = (1 + rate)^periods;
        result = -(pv * growth + payment * (1 + rate * due) * (growth - 1) / rate);
      end
      text = ['future value = ', num2str(result, 15)];
    elseif strcmp(command, 'present')
      if rate == 0
        result = -(fv + payment * periods);
      else
        growth = (1 + rate)^periods;
        result = -(fv + payment * (1 + rate * due) * (growth - 1) / rate) / growth;
      end
      text = ['present value = ', num2str(result, 15)];
    elseif strcmp(command, 'periods')
      if rate == 0
        if payment == 0
          error('calculator:Ti:financePeriodsPaymentCannotZeroAt', 'Payment cannot be zero at zero rate.');
        end
        result = -(fv + pv) / payment;
      else
        effectivePayment = payment * (1 + rate * due);
        growth = (effectivePayment / rate - fv) / (pv + effectivePayment / rate);
        if growth <= 0 || rate <= -1
          error('calculator:Ti:financePeriodsCashFlowsDoNot', 'Cash flows do not yield real periods.');
        end
        result = log(growth) / log(1 + rate);
      end
      text = ['periods = ', num2str(result, 15)];
    elseif strcmp(command, 'rate')
      equation = @(r) ti92FinanceResidual(r, pv, fv, periods, payment, due);
      guess = rate;
      if guess <= -0.99
        guess = 0.05;
      end
      result = 100 * paymentsPerYear * fzero(equation, guess);
      text = ['rate = ', num2str(result, 15), ' %'];
    elseif strcmp(command, 'amortization')
      if payment == 0
        [paymentOk, message, payment] = ti92FinanceCalculate(pv, fv, ratePercent, ...
        periods, 0, 'payment', paymentsPerYear, timing);
        if ~paymentOk
          error('calculator:Ti:financeSchedule', message);
        end
      end
      [result, text] = ti92FinanceAmortization(pv, fv, rate, periods, payment, due);
    else
      error('calculator:Ti:financeCommand', 'Unknown finance command: %s', command);
    end
    ok = true;
  catch e
    text = e.message;
    ok = false;
  end
end

function [schedule, text] = ti92FinanceAmortization(pv, fv, rate, periods, payment, due)
  balance = abs(pv);
  periodicPayment = abs(payment);
  schedule = zeros(periods, 5);
  lines = {'period  payment  interest  principal  balance'};
  for k = 1:periods
    if due && k == 1
      interest = 0;
    else
      interest = balance * rate;
    end
    principal = periodicPayment - interest;
    if principal <= 0
      error('calculator:Ti:negativeAmortization', 'Payment is too small to reduce the principal.');
    end
    principal = min(principal, balance);
    actualPayment = principal + interest;
    balance = max(0, balance - principal);
    schedule(k, :) = [k actualPayment interest principal balance];
    lines{end + 1} = sprintf('%d  %.8g  %.8g  %.8g  %.8g', schedule(k, :));
  end
  text = strjoin(lines, sprintf('\n'));
end

function value = ti92FinanceResidual(rate, pv, fv, periods, payment, due)
  if abs(rate) < eps
    value = fv + pv + payment * periods;
  else
    growth = (1 + rate)^periods;
    value = fv + pv * growth + payment * (1 + rate * due) * (growth - 1) / rate;
  end
end
%=============================================================================
