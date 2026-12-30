%=============================================================================
function text = ti92CatalogDescription(value)
  text = ti92SyntaxCatalogDescription(value);
  if ~isempty(text)
    return
  end
  text = ti92CatalogDetailDescription(value);
  if ~isempty(text)
    return
  end
  if startsWith(value, '#')
    text = 'Read or write a variable whose name is supplied by a text expression.';
  elseif startsWith(value, 'ans(')
    text = 'Recall a previous Home result; index 1 is the most recent.';
  elseif startsWith(value, 'entry(')
    text = 'Insert a previous Home entry expression; index 1 is the most recent.';
  elseif startsWith(value, 'when(')
    text = 'Select a result from a true, false, or unknown condition.';
  elseif startsWith(value, 'avgRC(')
    text = 'Compute a forward-difference average rate of change.';
  elseif startsWith(value, 'tmpCnv(')
    text = 'Convert an absolute temperature or temperature range.';
  elseif startsWith(value, 'part(')
    text = 'Inspect the operator and top-level operands of an expression.';
  elseif startsWith(value, 'exp4list(')
    text = 'Extract solution values from equations or a solve expression.';
  elseif startsWith(value, 'approx(')
    text = 'Force a decimal approximation independently of the current result mode.';
  elseif startsWith(value, 'exact(')
    text = 'Recover exact rational values with an optional conversion tolerance.';
  elseif startsWith(value, 'left(') || startsWith(value, 'right(')
    text = 'Extract an equation side, or slice a string or list.';
  elseif startsWith(value, 'factor(') && contains(value, ',')
    text = 'Factor an expression over the real domain using the selected variable.';
  elseif startsWith(value, 'expand(')
    text = 'Expand products and powers in an exact symbolic expression.';
  elseif startsWith(value, 'integrate(')
    text = 'Integrate symbolically, optionally between two bounds.';
  elseif startsWith(value, 'sum(') && numel(strfind(value, ',')) >= 3
    text = 'Evaluate a finite or symbolic indexed sum.';
  elseif startsWith(value, 'product(') && numel(strfind(value, ',')) >= 3
    text = 'Evaluate a finite or symbolic indexed product.';
  elseif startsWith(value, 'seq(')
    text = 'Generate a finite sequence without changing the index variable.';
  elseif startsWith(value, 'solve(')
    text = 'Solve real equations, inequalities, or equation systems.';
  elseif startsWith(value, 'zeros(') && contains(value, ',')
    text = 'Return the real zeros of an expression or expression system.';
  elseif startsWith(value, 'getNum(') || startsWith(value, 'getDenom(')
    text = 'Extract the reduced numerator or denominator of an expression.';
  elseif startsWith(value, 'comDenom(') || startsWith(value, 'propFrac(')
    text = 'Rewrite a rational expression using a common or proper fraction form.';
  elseif startsWith(value, 'tCollect(') || startsWith(value, 'tExpand(')
    text = 'Collect or expand trigonometric products and multiple angles.';
  elseif startsWith(value, 'cFactor(') || startsWith(value, 'cSolve(') || ...
      startsWith(value, 'cZeros(')
    text = 'Factor or solve an expression over complex values.';
  elseif startsWith(value, 'nSolve(')
    text = 'Find one approximate real solution from an optional starting guess.';
  elseif startsWith(value, 'limit(')
    text = 'Find a two-sided or directional symbolic limit.';
  elseif startsWith(value, 'taylor(')
    text = 'Build a Taylor polynomial through the requested degree.';
  elseif startsWith(value, 'arcLen(')
    text = 'Approximate a function graph arc length over an interval.';
  elseif startsWith(value, 'nDeriv(')
    text = 'Build a central-difference numerical derivative expression.';
  elseif startsWith(value, 'nInt(')
    text = 'Numerically integrate an expression over an interval.';
  elseif startsWith(value, 'd(')
    text = 'Differentiate, or integrate for a negative order, symbolically.';
  elseif startsWith(value, 'deSolve(')
    text = 'Solve a first- or second-order differential equation symbolically.';
  elseif startsWith(value, 'fMin(') || startsWith(value, 'fMax(')
    text = 'Find global minimizing or maximizing variable candidates.';
  elseif startsWith(value, 'P4Rx(') || startsWith(value, 'P4Ry(')
    text = 'Convert polar radius and angle to a rectangular coordinate.';
  elseif startsWith(value, 'R4Pr(') || startsWith(value, 'R4Pq(')
    text = 'Convert rectangular coordinates to polar radius or angle.';
  elseif startsWith(value, 'deg(') || startsWith(value, 'rad(') || ...
      startsWith(value, 'dms(')
    text = 'Interpret an angle using an explicit unit independently of MODE.';
  elseif endsWith(value, '!')
    text = 'Return the factorial of a nonnegative integer expression or each array element.';
  elseif endsWith(value, '%')
    text = 'Divide the preceding value, list, matrix, or expression by 100.';
  elseif contains(value, '|')
    text = 'Apply temporary substitutions or symbolic domain constraints.';
  elseif startsWith(lower(value), 'pt') && ~startsWith(lower(value), 'pxl')
    text = 'Draw, erase, invert, test, or label graph-window points.';
  elseif startsWith(lower(value), 'pxl')
    text = 'Draw, erase, invert, test, or label physical screen pixels.';
  elseif startsWith(value, 'BldData')
    text = 'Create a data variable from the samples used by the current graph.';
  elseif startsWith(value, 'NewData')
    text = 'Create a data variable and load it in the Data/Matrix editor.';
  elseif startsWith(value, 'NewPlot')
    text = 'Define one of nine statistical plots for the graph screen.';
  elseif startsWith(value, 'PlotsOn') || startsWith(value, 'PlotsOff')
    text = 'Enable or disable statistical plot definitions.';
  elseif startsWith(value, 'OneVar') || startsWith(value, 'TwoVar')
    text = 'Compute and retain descriptive statistics.';
  elseif contains(value, 'Reg ') || startsWith(value, 'MedMed') || ...
      startsWith(value, 'Logistic')
    text = 'Fit a regression and update the statistics system variables.';
  elseif startsWith(value, 'ShowStat')
    text = 'Open the Statistics application with the last valid results.';
  elseif startsWith(value, 'roots')
    text = 'Find polynomial roots from coefficient vectors.';
  elseif startsWith(value, 'polyfit')
    text = 'Fit a polynomial of degree n to x and y data.';
  elseif startsWith(value, 'det')
    text = 'Compute the determinant of a square matrix.';
  elseif startsWith(value, 'inv')
    text = 'Compute the inverse of a nonsingular square matrix.';
  elseif startsWith(value, 'simult(')
    text = 'Solve one or more linear systems with a shared coefficient matrix.';
  elseif startsWith(value, 'list4mat(')
    text = 'Convert a list to a row-major matrix and pad the last row with zeros.';
  elseif startsWith(value, 'remain(')
    text = 'Return a signed remainder with the sign of the first argument.';
  elseif startsWith(value, 'eig')
    text = 'Compute eigenvalues, and optionally eigenvectors.';
  elseif startsWith(value, 'LU ')
    text = 'Store lower, upper, and permutation matrices from an LU factorization.';
  elseif startsWith(value, 'QR ')
    text = 'Store orthogonal and upper-triangular matrices from a QR factorization.';
  elseif startsWith(value, 'fft')
    text = 'Compute the discrete Fourier transform.';
  elseif startsWith(value, 'ode45')
    text = 'Solve a nonstiff ordinary differential equation.';
  elseif contains(value, 'pdf(')
    text = 'Evaluate a probability density or probability mass function.';
  elseif contains(value, 'cdf(')
    text = 'Evaluate a cumulative probability distribution.';
  elseif contains(value, 'inv(p')
    text = 'Evaluate an inverse cumulative probability distribution.';
  elseif startsWith(value, 'ttest') || startsWith(value, 'vartest')
    text = 'Run a statistical hypothesis test.';
  elseif startsWith(value, 'isprime') || startsWith(value, 'factor(')
    text = 'Analyze an integer using number theory.';
  elseif startsWith(value, 'integral')
    text = 'Numerically integrate a function over an interval.';
  elseif startsWith(value, 'plot')
    text = 'Create a 2D line plot.';
  elseif startsWith(value, 'surf')
    text = 'Create a 3D surface plot.';
  else
    text = ['Insert ', value, ' in the Home expression field.'];
  end
end
%=============================================================================
