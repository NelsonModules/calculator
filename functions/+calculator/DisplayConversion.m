%=============================================================================
function [text, value, updatesAnswer] = DisplayConversion( ...
    operation, input, angleMode, numberFormat, digits, displayFormat, source)
  narginchk(2, 7);
  mode = 'RAD';
  formatName = 'Normal';
  precision = 12;
  decimalFormat = 'Float';
  sourceText = '';
  if nargin >= 3, mode = upper(char(angleMode)); end
  if nargin >= 4, formatName = char(numberFormat); end
  if nargin >= 5, precision = digits; end
  if nargin >= 6, decimalFormat = char(displayFormat); end
  if nargin >= 7, sourceText = char(source); end
  operationName = lower(char(operation));
  baseOperations = {'bin', 'dec', 'hex'};
  if ~any(strcmp(operationName, ...
      {'dd', 'dms', 'polar', 'rect', 'cylind', 'sphere', baseOperations{:}}))
    error('calculator:Ti:displayOperationUnknownDisplayConversion', 'Unknown display conversion.');
  elseif ~any(strcmp(operationName, baseOperations)) && ...
      ~any(strcmp(mode, {'RAD', 'DEG', 'GRAD'}))
    error('calculator:Ti:angleMode', 'Unknown angle mode.');
  end
  if any(strcmp(operationName, baseOperations))
    [text, value] = ti92DisplayBaseValue(input, operationName);
    updatesAnswer = true;
  elseif any(strcmp(operationName, {'dd', 'dms'}))
    [text, value] = ti92DisplayAngleValue(operationName, input, mode, ...
    formatName, precision, decimalFormat, sourceText);
    updatesAnswer = true;
  else
    text = ti92DisplayCoordinateValue(operationName, input, mode, ...
    formatName, precision, decimalFormat);
    value = [];
    updatesAnswer = false;
  end
end
%=============================================================================
