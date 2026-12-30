%=============================================================================
function ti92DrawMatrixResult(ax, A, result, operation)
  if any(strcmp(operation, {'Eigenvalues', 'Eigenvectors', 'Spectral radius'}))
    values = eig(A);
    plot(ax, real(values), imag(values), 'o', 'MarkerSize', 8, ...
    'LineWidth', 1.5, 'Color', [0.08 0.28 0.18]);
    xlabel(ax, 'Real');
    ylabel(ax, 'Imaginary');
    grid(ax, 'on');
    axis(ax, 'equal');
  elseif any(strcmp(operation, {'Singular values', 'SVD decomposition', ...
      'Condition number'}))
    values = svd(A);
    plot(ax, 1:numel(values), values, '-o', 'LineWidth', 1.5, ...
    'Color', [0.08 0.28 0.18]);
    xlabel(ax, 'Index');
    ylabel(ax, 'Singular value');
    grid(ax, 'on');
  elseif isnumeric(result) && isvector(result)
    plot(ax, 1:numel(result), real(result(:)), '-o', 'LineWidth', 1.5, ...
    'Color', [0.08 0.28 0.18]);
    xlabel(ax, 'Index');
    ylabel(ax, 'Value');
    grid(ax, 'on');
  elseif isnumeric(result) && ismatrix(result)
    imagesc(ax, abs(result));
    colorbar(ax);
    xlabel(ax, 'Column');
    ylabel(ax, 'Row');
  else
    error('calculator:Ti:matrixPlot', 'This matrix result cannot be plotted.');
  end
end
%=============================================================================
