%=============================================================================
function ti92DeleteApp(fig, event)
  if isempty(fig)
    return
  end
  try
    state = fig.UserData;
  catch
    return
  end
  try
    ti92CleanupApp(state);
  catch exception
    ti92ReportCallbackError(fig, exception, 'DeleteFcn');
  end
end
%=============================================================================
