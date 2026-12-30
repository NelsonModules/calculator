%=============================================================================
function ti92CloseApp(fig, event)
  if isempty(fig)
    return
  end
  try
    ti92CleanupApp(fig.UserData);
  catch
  end
  try
    fig.DeleteFcn = '';
  catch
  end
  try
    delete(fig);
  catch
    try
      fig.CloseRequestFcn = 'closereq';
      closereq();
    catch
    end
  end
end
%=============================================================================
