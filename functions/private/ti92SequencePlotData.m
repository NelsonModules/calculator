%=============================================================================
function [xValues, yValues, label] = ti92SequencePlotData( ...
  result, operation, nValues, terms)
  xValues = nValues(:);
  yValues = terms(:);
  label = 'terms';
  if isnumeric(result) && size(result, 2) == 2
    xValues = result(:, 1);
    yValues = result(:, 2);
    label = lower(char(operation));
  elseif strcmp(operation, 'Polynomial model') && isstruct(result) && ...
    isfield(result, 'coefficients')
    xValues = nValues(:);
    yValues = polyval(result.coefficients, xValues);
    label = 'polynomial model';
  elseif strcmp(operation, 'Arithmetic model') && isstruct(result) && ...
    isfield(result, 'difference')
    xValues = nValues(:);
    yValues = result.difference * xValues + result.intercept;
    label = 'arithmetic model';
  elseif strcmp(operation, 'Geometric model') && isstruct(result) && ...
    isfield(result, 'ratio')
    xValues = nValues(:);
    yValues = result.firstValue * result.ratio .^ (xValues - result.firstIndex);
    label = 'geometric model';
  end
end
%=============================================================================
