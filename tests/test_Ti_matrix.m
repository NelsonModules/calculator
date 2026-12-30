%=============================================================================
% <--ADV-CLI MODE-->
addpath([fileparts(nfilename('fullpath')), '/../functions']);
addpath([fileparts(nfilename('fullpath')), '/../functions/private']);
A = [4 1; 1 3];
B = [1; 2];
%=============================================================================
[result, text] = ti92MatrixCalculate(A, B, 'Determinant');
assert_isequal(result, 11);
[result, text] = ti92MatrixCalculate(A, B, 'Inverse');
assert_isapprox(result, [3 -1; -1 4] / 11, 1e-12);
[values, text] = ti92MatrixCalculate(A, B, 'Eigenvalues');
assert_isapprox(sort(values), sort(eig(A)), 1e-12);
[result, text] = ti92MatrixCalculate(A, B, 'Eigenvectors');
assert_isapprox(A * result{1}, result{1} * result{2}, 1e-12);
[result, text] = ti92MatrixCalculate(A, B, 'Rank');
assert_isequal(result, 2);
[result, text] = ti92MatrixCalculate(A, B, 'Trace');
assert_isequal(result, 7);
[result, text] = ti92MatrixCalculate(A, B, 'Frobenius norm');
assert_isapprox(result, sqrt(27), 1e-12);
[result, text] = ti92MatrixCalculate(A, B, 'RREF');
assert_isapprox(result, eye(2), 1e-12);
%=============================================================================
C = [1 + 2i 3; 4 5 - i];
[result, text] = ti92MatrixCalculate(C, [], 'Transpose');
assert_isequal(result, C.');
[result, text] = ti92MatrixCalculate(C, [], 'Conjugate transpose');
assert_isequal(result, C');
[result, text] = ti92MatrixCalculate(A, B, 'Solve A\B');
assert_isapprox(result, [1; 7] / 11, 1e-12);
[result, text] = ti92MatrixCalculate([1 0; 0 1; 1 1], [1; 2; 3], ...
'Least squares');
assert_isapprox(result, [1; 2], 1e-12);
%=============================================================================
[result, text] = ti92MatrixCalculate(A, [], 'LU decomposition');
assert_isapprox(result{3} * A, result{1} * result{2}, 1e-12);
[result, text] = ti92MatrixCalculate(A, [], 'QR decomposition');
assert_isapprox(result{1} * result{2}, A, 1e-12);
[result, text] = ti92MatrixCalculate(A, [], 'SVD decomposition');
assert_isapprox(result{1} * result{2} * result{3}', A, 1e-12);
[result, text] = ti92MatrixCalculate(A, [], 'Singular values');
assert_isapprox(result, svd(A), 1e-12);
[result, text] = ti92MatrixCalculate(A, [], 'Pseudoinverse');
assert_isapprox(A * result, eye(2), 1e-12);
[result, text] = ti92MatrixCalculate(A, [], 'Condition number');
assert_istrue(result >= 1);
[result, text] = ti92MatrixCalculate([1 1], [], 'Null space');
assert_istrue(abs([1 1] * result) < 1e-12);
[result, text] = ti92MatrixCalculate([1 0; 0 1; 1 1], [], 'Column space');
assert_isapprox(result' * result, eye(2), 1e-12);
[result, text] = ti92MatrixCalculate(A, [], 'Cholesky');
assert_isapprox(result' * result, A, 1e-12);
%=============================================================================
[result, text] = ti92MatrixCalculate(A, [], 'Hessenberg');
assert_isequal(size(result{2}), [2 2]);
[result, text] = ti92MatrixCalculate(A, [], 'Schur');
assert_isapprox(result{1} * result{2} * result{1}', A, 1e-12);
[result, text] = ti92MatrixCalculate(A, [], 'Characteristic polynomial');
assert_isapprox(result, [1 -7 11], 1e-12);
D = diag([2 3]);
[result, text] = ti92MatrixCalculate(D, [], 'Matrix exponential');
assert_isapprox(result, diag(exp([2 3])), 1e-12);
[result, text] = ti92MatrixCalculate(D, [], 'Matrix logarithm');
assert_isapprox(result, diag(log([2 3])), 1e-12);
[result, text] = ti92MatrixCalculate(D, [], 'Matrix square root');
assert_isapprox(result, diag(sqrt([2 3])), 1e-12);
[result, text] = ti92MatrixCalculate(A, 2, 'Integer power');
assert_isequal(result, A * A);
%=============================================================================
[result, text] = ti92MatrixCalculate([1 2], [3 4], 'Kronecker product');
assert_isequal(result, [3 4 6 8]);
[result, text] = ti92MatrixCalculate(A, [], 'Diagonal');
assert_isequal(result, [4; 3]);
[result, text] = ti92MatrixCalculate(A, [], 'Upper triangular');
assert_isequal(result, [4 1; 0 3]);
[result, text] = ti92MatrixCalculate(A, [], 'Lower triangular');
assert_isequal(result, [4 0; 1 3]);
[result, text] = ti92MatrixCalculate(A, [], 'Row sums');
assert_isequal(result, [5; 4]);
[result, text] = ti92MatrixCalculate(A, [], 'Column sums');
assert_isequal(result, [5 4]);
[result, text] = ti92MatrixCalculate(A, [], 'Spectral radius');
assert_isapprox(result, max(abs(eig(A))), 1e-12);
[result, text] = ti92MatrixCalculate(A, [], 'Symmetry test');
assert_istrue(result.isSymmetric);
[result, text] = ti92MatrixCalculate(A, [], 'Positive definite test');
assert_istrue(result.isPositiveDefinite);
[result, text] = ti92MatrixCalculate(A, [], 'Dimensions');
assert_isequal(result, [2 2]);
[result, text] = ti92MatrixCalculate(A, eye(2), 'Horizontal concatenate');
assert_isequal(result, [A eye(2)]);
[result, text] = ti92MatrixCalculate(A, eye(2), 'Vertical concatenate');
assert_isequal(result, [A; eye(2)]);
%=============================================================================
assert_isequal(ti92MatrixOperationId('det'), 'det');
assert_isequal(ti92MatrixOperationId('Eigenvectors'), 'eigvec');
assert_isequal(ti92MatrixOperationId('Vertical concatenate'), 'vcat');
assert_checkerror('ti92MatrixCalculate([1 2], [], ''Inverse'')', ...
'inv requires a square matrix.');
assert_checkerror('ti92MatrixCalculate(A, [1; 2; 3], ''Solve A\B'')', ...
'Matrix B must have the same row count as matrix A.');
assert_checkerror('ti92MatrixCalculate(A, 1.5, ''Integer power'')', ...
'Matrix exponent must be an integer.');
assert_checkerror('ti92MatrixCalculate([1 NaN], [], ''Rank'')', ...
'Matrix A must be a nonempty finite numeric matrix.');
assert_checkerror('ti92MatrixCalculate(A, [], ''Unknown'')', ...
'Unknown matrix command: Unknown');
%=============================================================================
fig = Ti('Visible', 'off');
state = fig.UserData;
state.controls.matrixInput.Value = {'[0 -1; 1 0]'};
state.controls.matrixOperation.Value = 'Eigenvalues';
state.controls = ti92ConfigureMatrixOperation(state.controls);
fig.UserData = state;
ti92MatrixPlotCallback(state.controls.matrixOperation, []);
state = fig.UserData;
assert_istrue(iscell(state.matrixResult) == false);
assert_istrue(isgraphics(state.controls.graphFigure));
close(state.controls.graphFigure);
close(fig);
%=============================================================================
