%=============================================================================
function factor = ti92UiRenderScaleFactor()
  persistent cachedFactor
  if ~isempty(cachedFactor)
    factor = cachedFactor;
    return
  end
  factor = 1;
  if ~ti92IsNelson() || ~ispc
    cachedFactor = factor;
    return
  end
  command = ['powershell.exe -NoProfile -Command "Add-Type -Name Dpi -Namespace ', ...
    'Ti92 -MemberDefinition ''[System.Runtime.InteropServices.DllImport(', ...
    '\"user32.dll\")] public static extern bool SetProcessDPIAware(); ', ...
    '[System.Runtime.InteropServices.DllImport(\"user32.dll\")] public static ', ...
    'extern uint GetDpiForSystem();''; [Ti92.Dpi]::SetProcessDPIAware() | ', ...
    'Out-Null; [Ti92.Dpi]::GetDpiForSystem()"'];
  try
    [status, output] = system(command);
    values = regexp(strtrim(output), '\d+', 'match');
    if status == 0 && ~isempty(values)
      dpi = str2double(values{end});
      if isfinite(dpi) && dpi >= 96 && dpi <= 384
        factor = dpi / 96;
      end
    end
  catch
  end
  cachedFactor = factor;
end
%=============================================================================
