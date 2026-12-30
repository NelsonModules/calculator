%=============================================================================
function ti92RefreshPlotViewer(state, kind)
  rendererName = [kind, 'RenderFigure'];
  imageName = [kind, 'ImageControl'];
  fileName = [kind, 'RenderFile'];
  if ~isfield(state.controls, rendererName) || ...
    ~isgraphics(state.controls.(rendererName)) || ...
    ~isfield(state.controls, imageName) || ~isgraphics(state.controls.(imageName)) || ...
    ~isfield(state, fileName)
    return
  end
  position = state.controls.(imageName).Position;
  renderer = state.controls.(rendererName);
  renderer.Position(3:4) = max([320 240], round(position(3:4)));
  saveas(renderer, state.(fileName));
  try
    imageData = imread(state.(fileName));
  catch e
    ti92DeleteRenderedImage(state.(fileName));
    rethrow(e);
  end
  ti92DeleteRenderedImage(state.(fileName));
  imageData = imresize(imageData, [round(position(4)) round(position(3))]);
  if strcmp(kind, 'graph') && isfield(state, 'graphDrawObjects')
    imageData = ti92ApplyGraphPixelDrawings(imageData, state.graphDrawObjects);
  end
  state.controls.(imageName).CData = imageData;
  drawnow();
end

function ti92DeleteRenderedImage(filename)
  if isfile(filename)
    delete(filename);
  end
end
%=============================================================================
