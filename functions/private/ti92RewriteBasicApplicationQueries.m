%=============================================================================
function expression = ti92RewriteBasicApplicationQueries(expression)
  names = ['getConfg|getMode|getUnits|setGraph|setMode|setTable|', ...
  'setUnits|switch'];
  pattern = ['(?i)(?<![.\w])(', names, ')\s*\([^()]*\)'];
  expression = regexprep(expression, pattern, ...
  'calculator.System(''query'', ''$0'')');
end
%=============================================================================
