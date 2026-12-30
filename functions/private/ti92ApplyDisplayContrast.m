%=============================================================================
function state = ti92ApplyDisplayContrast(state, level)
  level = max(1, min(10, round(level)));
  state.displayContrast = level;
  amount = (level - 1) / 9;
  body = [0.82 0.88 0.72] - amount .* [0.25 0.27 0.23];
  ink = [0.36 0.39 0.31] - amount .* [0.34 0.37 0.29];
  state.controls.lcdScreen.BackgroundColor = clampColor(body - [0.18 0.18 0.16]);
  state.controls.status.BackgroundColor = clampColor(body - [0.11 0.11 0.10]);
  state.controls.input.BackgroundColor = clampColor(body - [0.05 0.05 0.04]);
  state.controls.history.BackgroundColor = clampColor(body);
  state.controls.status.FontColor = ink;
  state.controls.input.FontColor = ink;
  state.controls.history.FontColor = ink;
  state = applyLcdApplicationColors(state, body, ink);
  if isfield(state.controls, 'toolsDisplayContrast')
    state.controls.toolsDisplayContrast.Value = level;
    state.controls.toolsDisplayContrastValue.Text = [int2str(level), ' / 10'];
  end
end

function state = applyLcdApplicationColors(state, body, ink)
  controls = state.controls.lcdApplicationControls;
  for k = 1:numel(controls)
    offset = 0.02 * rem(k, 2);
    controls{k}.BackgroundColor = clampColor(body - [0.11 0.11 0.10] + offset);
    controls{k}.FontColor = ink;
  end
  controls = state.controls.customMenuLcdLabels;
  for k = 1:numel(controls)
    controls{k}.BackgroundColor = clampColor(body - [0.11 0.11 0.10]);
    controls{k}.FontColor = ink;
  end
end

function color = clampColor(color)
  color = min(1, max(0, color));
end
%=============================================================================
