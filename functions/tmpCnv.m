%=============================================================================
function output = tmpCnv(value, fromUnit, toUnit, conversionKind)
  narginchk(3, 4);
  if ~isnumeric(value) || ~isreal(value)
    error('calculator:Ti:temperatureValue', 'Temperature values must be real numeric data.');
  end
  fromUnit = ti92TemperatureUnitName(fromUnit);
  toUnit = ti92TemperatureUnitName(toUnit);
  isRange = false;
  if nargin == 4
    if islogical(conversionKind) && isscalar(conversionKind)
      isRange = conversionKind;
    elseif ischar(conversionKind) || ...
        (isstring(conversionKind) && isscalar(conversionKind))
      isRange = strcmpi(strtrim(char(conversionKind)), 'range');
      if ~isRange
        error('calculator:Ti:temperatureKind', 'The fourth argument must be true, false, or "range".');
      end
    else
      error('calculator:Ti:temperatureKind', 'The fourth argument must be true, false, or "range".');
    end
  end
  [ok, text, converted] = ti92ConvertUnits(value, fromUnit, toUnit);
  if ~ok
    error('calculator:Ti:temperatureUnit', text);
  end
  if isRange
    [unused, unused, zero] = ti92ConvertUnits(0, fromUnit, toUnit);
    converted = converted - zero;
  end
  output = converted;
end

function unit = ti92TemperatureUnitName(value)
  if ~(ischar(value) || (isstring(value) && isscalar(value)))
    error('calculator:Ti:temperatureUnitTemperatureUnitsScalarText', 'Temperature units must be scalar text values.');
  end
  token = lower(strtrim(char(value)));
  token = regexprep(token, '^_', '');
  token = regexprep(token, '^(deg|degree)', '');
  names = {'c', 'celsius'; 'f', 'fahrenheit'; ...
  'k', 'kelvin'; 'r', 'rankine'};
  unit = '';
  for k = 1:size(names, 1)
    if any(strcmp(token, names(k, :)))
      unit = upper(names{k, 1});
      return
    end
  end
  error('calculator:Ti:temperatureUnitUnknownTemperatureUnitS', 'Unknown temperature unit: %s', char(value));
end
%=============================================================================
