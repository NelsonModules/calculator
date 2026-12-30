%=============================================================================
function ti92KeyPressed(source, event, token)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig . UserData;
  if isfield(state.controls, 'customMenuPopup')
    state.controls.customMenuPopup.Visible = 'off';
  end

  if strcmp(token, 'ENTER') || strcmp(token, 'OK')
    ti92EvaluateCallback(source, event);
    return
  elseif strcmp(token, 'CLR') || strcmp(token, 'ESC')
    state.controls.input.Value = '';
  elseif strcmp(token, 'DEL')
    state.controls.input.Value = ti92DeleteLast(state.controls.input.Value);
  elseif strcmp(token, 'HOME')
    state = ti92HideApplications(state);
    state.controls.status.Text = ti92StatusText(state, 'MAIN');
  elseif strcmp(token, '2D') || strcmp(token, 'GRAPH')
    state = ti92OpenGraphMode(state);
  elseif strcmp(token, '3D')
    state.graphMode = '3D';
    state.controls.modeGraphMode.Value = '3D';
    state = ti92ShowApplication(state, state.controls.surfaceTab, '3D');
  elseif strcmp(token, 'CAS')
    state = ti92ShowApplication(state, state.controls.algebraTab, 'ALG');
  elseif strcmp(token, 'CALCULUS')
    state = ti92ShowApplication(state, state.controls.calculusTab, 'CALC');
  elseif strcmp(token, 'MAT')
    state = ti92ShowApplication(state, state.controls.matrixTab, 'MAT');
  elseif strcmp(token, 'LISTS')
    state = ti92ShowApplication(state, state.controls.listTab, 'LIST');
  elseif strcmp(token, 'VECTOR')
    state = ti92ShowApplication(state, state.controls.vectorTab, 'VECT');
  elseif strcmp(token, 'POLYNOMIAL')
    state = ti92ShowApplication(state, state.controls.polynomialTab, 'POLY');
  elseif strcmp(token, 'CONICS')
    state = ti92ShowApplication(state, state.controls.conicsTab, 'CONIC');
  elseif strcmp(token, 'SEQUENCES')
    state = ti92ShowApplication(state, state.controls.sequenceTab, 'SEQ');
  elseif strcmp(token, 'TRANSFORMS')
    state = ti92ShowApplication(state, state.controls.transformTab, 'XFORM');
  elseif strcmp(token, 'ODEANALYSIS')
    state = ti92ShowApplication(state, state.controls.odeAnalysisTab, 'ODE');
  elseif strcmp(token, 'PRG')
    state = ti92ShowApplication(state, state.controls.programTab, 'PRG');
  elseif strcmp(token, 'CAT')
    state = ti92ShowApplication(state, state.controls.catalogTab, 'CAT');
  elseif strcmp(token, 'APPS')
    state = ti92ShowApplication(state, state.controls.toolsTab, 'APPS');
    state = ti92SetLcdMode(state, 'apps');
  elseif strcmp(token, 'TABLE')
    state = ti92ConfigureTableForGraphMode(state);
    state = ti92ShowApplication(state, state.controls.tableTab, 'TABLE');
  elseif strcmp(token, 'STATS')
    state = ti92ShowApplication(state, state.controls.statisticsTab, 'DATA');
  elseif strcmp(token, 'DATAEDITOR')
    state = ti92ShowApplication(state, state.controls.dataTab, 'DATA');
  elseif strcmp(token, 'SOLVE')
    state = ti92ShowApplication(state, state.controls.solverTab, 'SOLVE');
  elseif strcmp(token, 'BASES')
    state = ti92ShowApplication(state, state.controls.basesTab, 'BASE');
  elseif strcmp(token, 'UNITS')
    state = ti92ShowApplication(state, state.controls.unitsTab, 'UNIT');
  elseif strcmp(token, 'MEMORY')
    state = ti92RefreshMemoryControls(state);
    state = ti92ShowApplication(state, state.controls.memoryTab, 'MEM');
  elseif strcmp(token, 'ADVGRAPH')
    state = ti92ShowApplication(state, state.controls.advancedGraphTab, 'GRAPH');
  elseif strcmp(token, 'TWOGRAPH')
    state = ti92ShowApplication(state, state.controls.twoGraphTab, '2GRAPH');
  elseif strcmp(token, 'GRAPHPICTURE')
    state = ti92RefreshGraphPictureList(state);
    state = ti92ShowApplication(state, state.controls.graphPictureTab, 'PIC');
  elseif strcmp(token, 'GEOMETRY')
    state = ti92ShowApplication(state, state.controls.geometryTab, 'GEOM');
  elseif strcmp(token, 'NUMTHEORY')
    state = ti92ShowApplication(state, state.controls.numberTheoryTab, 'NUM');
  elseif strcmp(token, 'FINANCE')
    state = ti92ShowApplication(state, state.controls.financeTab, 'FIN');
  elseif strcmp(token, 'CASHFLOW')
    state = ti92ShowApplication(state, state.controls.cashFlowTab, 'CFLOW');
  elseif strcmp(token, 'PROBABILITY')
    state = ti92ShowApplication(state, state.controls.probabilityTab, 'PROB');
  elseif strcmp(token, 'TEXT')
    state = ti92ShowApplication(state, state.controls.textTab, 'TEXT');
  elseif strcmp(token, 'VARS')
    state = ti92ShowApplication(state, state.controls.variablesTab, 'VARS');
    state = ti92RefreshVariableControls(state, '', '');
  elseif strcmp(token, 'LINK')
    state = ti92RefreshLinkControls(state, 'Ready to transfer.');
    state = ti92ShowApplication(state, state.controls.linkTab, 'LINK');
  elseif strcmp(token, 'TOOLS')
    state = ti92ShowApplication(state, state.controls.toolsTab, 'TOOLS');
  elseif strcmp(token, 'CUSTOMMENU')
    state = ti92ShowApplication(state, state.controls.customMenuTab, 'CUSTOM');
  elseif strcmp(token, 'GRAPHDRAW')
    state = ti92ShowApplication(state, state.controls.graphDrawTab, 'DRAW');
  elseif strcmp(token, 'SECOND')
    state.secondMode = ~state.secondMode;
    state.controls.status.Text = ti92ModifierStatus(state);
  elseif strcmp(token, 'DIAM')
    state.diamondMode = ~state.diamondMode;
    state.controls.status.Text = ti92ModifierStatus(state);
  elseif state.diamondMode && (strcmp(token, '<') || strcmp(token, '>'))
    delta = 1;
    if strcmp(token, '<')
      delta = -1;
    end
    state = ti92ApplyDisplayContrast(state, state.displayContrast + delta);
    state.diamondMode = false;
    state.secondMode = false;
    state.controls.status.Text = ...
      ['CONTRAST  ', int2str(state.displayContrast), ' / 10'];
  elseif strcmp(token, 'MODE')
    state = ti92ShowApplication(state, state.controls.modeTab, 'MODE');
  elseif strcmp(token, 'UP') || strcmp(token, 'DN')
    state = ti92RecallEntry(state, token);
  elseif strcmp(token, '<') || strcmp(token, '>')
    state.controls.status.Text = ['Navigation key: ', token];
  elseif strcmp(token, '(-)')
    state.controls.input.Value = [state.controls.input.Value, '-'];
  else
    token = ti92ApplyModifiers(state, token);
    state.controls.input.Value = [state.controls.input.Value, token];
    state.secondMode = false;
    state.diamondMode = false;
  end

  fig . UserData = state;
end

function text = ti92ModifierStatus(state)
  text = [state.angleMode, '  ', state.resultMode];
  if state.secondMode
    text = [text, '  2nd'];
  end
  if state.diamondMode
    text = [text, '  DIAM'];
  end
end

function token = ti92ApplyModifiers(state, token)
  if state.diamondMode && state.secondMode
    if strcmp(token, 'sin(')
      token = 'asinh(';
    elseif strcmp(token, 'cos(')
      token = 'acosh(';
    elseif strcmp(token, 'tan(')
      token = 'atanh(';
    end
  elseif state.diamondMode
    if strcmp(token, 'sin(')
      token = 'sinh(';
    elseif strcmp(token, 'cos(')
      token = 'cosh(';
    elseif strcmp(token, 'tan(')
      token = 'tanh(';
    end
  elseif state.secondMode
    if strcmp(token, 'sin(')
      token = ti92InverseTrigToken(state.angleMode, 'asin(', 'asind(', 'ti92AsinGrad(');
    elseif strcmp(token, 'cos(')
      token = ti92InverseTrigToken(state.angleMode, 'acos(', 'acosd(', 'ti92AcosGrad(');
    elseif strcmp(token, 'tan(')
      token = ti92InverseTrigToken(state.angleMode, 'atan(', 'atand(', 'ti92AtanGrad(');
    end
  elseif strcmp(state.angleMode, 'DEG')
    if strcmp(token, 'sin(')
      token = 'sind(';
    elseif strcmp(token, 'cos(')
      token = 'cosd(';
    elseif strcmp(token, 'tan(')
      token = 'tand(';
    end
  elseif strcmp(state.angleMode, 'GRAD')
    if strcmp(token, 'sin(')
      token = 'ti92SinGrad(';
    elseif strcmp(token, 'cos(')
      token = 'ti92CosGrad(';
    elseif strcmp(token, 'tan(')
      token = 'ti92TanGrad(';
    end
  end
end

function token = ti92InverseTrigToken(angleMode, radians, degrees, gradians)
  if strcmp(angleMode, 'DEG')
    token = degrees;
  elseif strcmp(angleMode, 'GRAD')
    token = gradians;
  else
    token = radians;
  end
end

function state = ti92RecallEntry(state, direction)
  count = numel(state.entryHistory);
  if count == 0
    state.controls.status.Text = 'No previous entry.';
    return
  end
  if strcmp(direction, 'UP')
    state.entryIndex = max(1, min(count, state.entryIndex - 1));
  else
    state.entryIndex = min(count + 1, state.entryIndex + 1);
  end
  if state.entryIndex > count
    state.controls.input.Value = '';
  else
    state.controls.input.Value = state.entryHistory{state.entryIndex};
  end
end

function text = ti92DeleteLast(text)
  text = char(text);
  if ~isempty(text)
    text = text(1:end - 1);
  end
end
%=============================================================================
