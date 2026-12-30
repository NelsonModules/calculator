%=============================================================================
function [expression1, expression2, first, last, hint] = ti92AdvancedModeDefaults(mode)
  first = 0;
  last = 2 * pi;
  if strcmp(mode, 'Parametric')
    expression1 = 'cos(3*t)'; expression2 = 'sin(2*t)';
    hint = 'Parametric: Expression 1 is x(t), Expression 2 is y(t).';
  elseif strcmp(mode, 'Polar')
    expression1 = '1 + 0.5*cos(5*t)'; expression2 = '';
    hint = 'Polar: Expression 1 is r(t).';
  elseif strcmp(mode, 'Sequence')
    expression1 = 'u(n-1) + u(n-2)'; expression2 = '[0 1]'; last = 20;
    hint = 'Sequence: use u(n-k); Expression 2 contains initial values.';
  elseif strcmp(mode, 'ODE')
    expression1 = '-0.5*y + sin(t)'; expression2 = '0'; last = 20;
    hint = 'ODE: Expression 1 is y'', Expression 2 is y(0).';
  elseif strcmp(mode, 'Implicit')
    expression1 = 'x.^2 + y.^2 - 4'; expression2 = ''; first = -3; last = 3;
    hint = 'Implicit: Expression 1 defines f(x,y) = 0.';
  else
    expression1 = 'sin(x).*cos(y)'; expression2 = '18'; first = -pi; last = pi;
    hint = 'Contour: Expression 1 is z=f(x,y); Expression 2 is levels.';
  end
end
%=============================================================================
