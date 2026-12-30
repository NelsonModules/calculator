%=============================================================================
function [ok, text, result, A] = ti92EvaluateMatrixControls(state, operation)
  result = [];
  A = [];
  try
    if nargin < 2
      operation = state.controls.matrixOperation.Value;
    end
    command = ti92MatrixOperationId(operation);
    A = eval(ti92TextAreaText(state.controls.matrixInput.Value));
    if any(strcmp(command, {'solve', 'leastsquares', 'power', 'kron', 'hcat', 'vcat'}))
      B = eval(char(state.controls.matrixRightSide.Value));
    else
      B = [];
    end
    [result, text] = ti92MatrixCalculate(A, B, command);
    ok = true;
  catch e
    text = e.message;
    ok = false;
  end
end
%=============================================================================
