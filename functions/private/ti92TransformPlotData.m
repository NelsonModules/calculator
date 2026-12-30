%=============================================================================
function [xValues, yValues, label] = ti92TransformPlotData(result, xValues, operation)
  label = lower(char(operation));
  if isstruct(result)
    error('calculator:Ti:transformPlotSummarySymbolicResultsCannot', 'Summary and symbolic results cannot be plotted directly.');
  end
  if ~(isnumeric(result) && isvector(result) && ~isempty(result))
    error('calculator:Ti:transformPlotOnlyNumericVectorsCan', 'Only numeric vectors can be plotted.');
  end
  yValues = result(:);
  if ~isreal(yValues)
    yValues = abs(yValues);
    label = [label, ' magnitude'];
  end
  if isempty(xValues)
    xValues = (0:numel(yValues) - 1).';
  else
    xValues = xValues(:);
  end
  if numel(xValues) ~= numel(yValues)
    error('calculator:Ti:transformPlotPlotAxesDoNot', 'Plot axes do not match the result.');
  end
  if strcmpi(operation, 'Phase spectrum')
    label = 'Phase (rad)';
  elseif strcmpi(operation, 'Power spectrum')
    label = 'Power';
  else
    label = 'Amplitude';
  end
end
%=============================================================================
