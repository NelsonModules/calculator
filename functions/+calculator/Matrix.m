%=============================================================================
function output = Matrix(operation, varargin)
  narginchk(2, 7);
  operation = lower(char(operation));
  shapeOperations = {'augment', 'augmentrows', 'list4mat', 'mat4list', ...
  'newmat', 'coldim', 'rowdim', 'colnorm', 'rownorm', 'norm', 'submat'};
  vectorOperations = {'polyeval', 'unitv', 'crossp', 'dotp', 'sum', 'product'};
  rowOperations = {'mrow', 'mrowadd', 'rowadd', 'rowswap'};
  if any(strcmp(operation, shapeOperations))
    output = ti92BasicMatrixShape(operation, varargin{:});
  elseif any(strcmp(operation, vectorOperations))
    output = ti92BasicMatrixVector(operation, varargin{:});
  elseif any(strcmp(operation, rowOperations))
    output = ti92BasicRowOperation(operation, varargin{:});
  elseif any(strcmp(operation, {'ref', 'rref'}))
    output = ti92BasicEchelon(operation, varargin{:});
  elseif strcmp(operation, 'simult')
    output = ti92BasicSimult(varargin{:});
  elseif any(strcmp(operation, {'eigvl', 'eigvc'}))
    output = ti92BasicEigen(operation, varargin{:});
  elseif any(strcmp(operation, {'lu', 'qr'}))
    output = ti92BasicFactorization(operation, varargin{:});
  else
    error('calculator:Ti:matrixOperation', 'Unknown matrix or list operation.');
  end
end
%=============================================================================
