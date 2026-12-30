%=============================================================================
function filename = ti92PlotRenderFile(viewer, kind)
  filename = fullfile(ti92TempDirectory(), ...
  ['ti92_', kind, '_render_', num2str(viewer.Number), '.png']);
end
%=============================================================================
