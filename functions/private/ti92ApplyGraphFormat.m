%=============================================================================
function ti92ApplyGraphFormat(ax, state, forceEqual)
  if nargin < 3
    forceEqual = false;
  end
  if state.controls.graphGrid.Value
    grid(ax, 'on');
  else
    grid(ax, 'off');
  end
  if state.controls.graphAxesVisible.Value
    ax.Visible = 'on';
  else
    ax.Visible = 'off';
  end
  if state.controls.graphEqual.Value || forceEqual
    axis(ax, 'equal');
  else
    axis(ax, 'normal');
  end
  if isfield(state, 'graphEnvironment')
    ti92ApplyGraphTicks(ax, state.graphEnvironment);
  end
end

function ti92ApplyGraphTicks(ax, environment)
  xTicks = ti92GraphTicks(ax.XLim, environment.xscl);
  yTicks = ti92GraphTicks(ax.YLim, environment.yscl);
  if numel(xTicks) <= 100
    ax.XTick = xTicks;
    ax.XTickLabel = ti92GraphTickLabels(xTicks, environment.labels);
  end
  if numel(yTicks) <= 100
    ax.YTick = yTicks;
    ax.YTickLabel = ti92GraphTickLabels(yTicks, environment.labels);
  end
end

function ticks = ti92GraphTicks(limits, spacing)
  if ~isnumeric(spacing) || ~isscalar(spacing) || spacing <= 0
    ticks = [];
    return
  end
  first = ceil(limits(1) / spacing) * spacing;
  last = floor(limits(2) / spacing) * spacing;
  ticks = first:spacing:last;
end

function labels = ti92GraphTickLabels(ticks, visible)
  labels = cell(1, numel(ticks));
  for k = 1:numel(ticks)
    if visible
      labels{k} = num2str(ticks(k), 6);
    else
      labels{k} = '';
    end
  end
end
%=============================================================================
