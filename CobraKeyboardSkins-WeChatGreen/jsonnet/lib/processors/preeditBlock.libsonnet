// lib/processors/preeditBlock.libsonnet

local Imports = import "../imports.libsonnet";
local utils = import "../utils.libsonnet";
local buttonStyle = Imports.buttonStyle;

local preeditBackgroundStyleName = 'preeditBackgroundStyle';
local preeditForegroundStyleName = 'preeditForegroundStyle';

function(app, device, orientation, theme, params={})
{
    [if app=="cskin" then "preeditStyle" else if app=="hskin" then "preedit"]: {
      insets: Imports.inner("预编辑区内距", app, device, orientation),
      backgroundStyle: preeditBackgroundStyleName,
      foregroundStyle: preeditForegroundStyleName
    },
    [preeditForegroundStyleName]: utils.newAutoStyle(
      Imports.color("预编辑区前景", theme) 
      + { 
        fontSize: Imports.font("预编辑区编码字体大小", device, orientation) 
        }, app)
} + buttonStyle.newPreeditBackgroundStyle(app, theme, params)

