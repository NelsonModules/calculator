%=============================================================================
function layouts = ti92CapturePageLayouts(tabs)
  layouts = struct('Page', {}, 'Layout', {});
  pages = tabs.Children;
  for k = 1:numel(pages)
    layouts(end + 1) = struct('Page', pages(k), ...
      'Layout', ti92CaptureWindowLayout(pages(k)));
  end
end
%=============================================================================
