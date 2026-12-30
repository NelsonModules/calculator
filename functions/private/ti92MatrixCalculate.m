%=============================================================================
function [result, text] = ti92MatrixCalculate(A, B, command)
  ti92ValidateMatrixValue(A, 'Matrix A');
  command = ti92MatrixOperationId(command);
  if any(strcmp(command, {'eigvec', 'lu', 'qr', 'svd', 'hess', 'schur'}))
    [result, names] = ti92MatrixDecomposition(A, command);
    text = ti92MatrixPartsText(names, result);
    return
  end
  result = ti92MatrixCoreOperation(A, B, command);
  text = [command, ':', sprintf('\n'), ti92FormatValue(result)];
end

function text = ti92MatrixPartsText(names, values)
  parts = cell(1, numel(names));
  for k = 1:numel(names)
    parts{k} = [names{k}, ':', sprintf('\n'), ti92FormatValue(values{k})];
  end
  text = strjoin(parts, sprintf('\n'));
end
%=============================================================================
