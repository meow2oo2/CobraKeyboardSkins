// keyboard/panel_app.jsonnet 

local Imports = import '../lib/imports.libsonnet'; 
local utils = import "../lib/utils.libsonnet";


function(app, device, orientation, theme)

local _ = utils.makeParamValidator(app, device, orientation, theme);

local keys = Imports.functionList(app);

Imports.floatingPanel(app, device, orientation, theme, 
[
  keys["主文件"],
  keys["划动数据"],
  keys["长按数据"],
  keys["工具栏配置"],
  keys["布局模式"],
  keys["颜色主题"],
  keys["字体大小"],
  keys["高度调节"],
], layoutMode="case1")


+ {
  keyboardStyle +: {
    insets: { top: 6, bottom: 6, left: 6, right: 6 },
  },
  keyboardBackgroundStyle +: 
    (utils.getColor({
      light:{normalColor: "d0d3d9"},
      dark: {normalColor: "1b2c2d"},
    }, theme)
    + {
      cornerRadius: 16,
    }),
  floatingButtonBackgroundStyle +: {
      cornerRadius: 9,
      insets: { top: 5, bottom: 5, left: 5, right: 5 },
    },

  floatTargetScale: if orientation != 'landscape' then { x: 0.75, y: 0.6 } else { x: 0.45, y: 0.8 },
  floatKeyboardAlpha: 0.1,
  floatKeyboardLockedState: false,
}