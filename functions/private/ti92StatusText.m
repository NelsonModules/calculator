%=============================================================================
function text = ti92StatusText(state, context)
  complexMode = upper(state.complexFormat(1:min(4, length(state.complexFormat))));
  vectorMode = upper(state.vectorFormat(1:min(3, length(state.vectorFormat))));
  text = [state.angleMode, '  ', state.resultMode, '  ', complexMode, '  ', ...
  vectorMode, '  ', context];
end
%=============================================================================
