%=============================================================================
function layout = ti92CaptureWindowLayout(parent, excluded, stopChildren)
  if nargin < 2
    excluded = [];
  end
  if nargin < 3
    stopChildren = [];
  end
  layout = struct('Handles', {{}}, 'Positions', {{}}, 'FontSizes', []);
  layout = captureChildren(parent, excluded, stopChildren, layout);
end

function layout = captureChildren(parent, excluded, stopChildren, layout)
  if ~isprop(parent, 'Children')
    return
  end
  children = parent.Children;
  for k = 1:numel(children)
    child = children(k);
    if isExcluded(child, excluded)
      continue
    end
    if isprop(child, 'Position')
      layout.Handles{end + 1} = child;
      layout.Positions{end + 1} = child.Position;
      fontSize = NaN;
      if isprop(child, 'FontSize')
        fontSize = child.FontSize;
      end
      layout.FontSizes(end + 1) = fontSize;
    end
    if ~isExcluded(child, stopChildren)
      layout = captureChildren(child, excluded, stopChildren, layout);
    end
  end
end

function result = isExcluded(child, excluded)
  result = false;
  for k = 1:numel(excluded)
    if isequal(child, excluded(k))
      result = true;
      return
    end
  end
end
%=============================================================================
