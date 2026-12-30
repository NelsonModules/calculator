%=============================================================================
function [command, arguments] = ti92SystemOperation(operation, values)
  if ~any(strcmp(operation, {'getfold', 'gettype', 'setfold'}))
    error('calculator:Ti:systemOperationUnknownSystemOperation', 'Unknown system operation.');
  end
  command = operation;
  arguments = values;
end
%=============================================================================
