// keyboard/panel_menu.jsonnet

local Imports = import '../lib/imports.libsonnet'; 
local utils = import "../lib/utils.libsonnet";


function(app, device, orientation, theme)

local _ = utils.makeParamValidator(app, device, orientation, theme);

local keys = Imports.functionList(app);

(if app=="cskin" then Imports.getHeight(device, orientation)
+ Imports.toolbar(app, device, orientation, theme, 
  [
    { 
      action: "returnLastKeyboard",  //左1
      icon: { systemImageName: "chevron.up" } 
    },
    { 
      action: "settings",  //右1
      icon: { systemImageName: "slider.horizontal.3"} 
    },
    { 
      action: "returnLastKeyboard",  //中
    },
  ],
  overrides={toolbarButtonStyle3: {action: "returnLastKeyboard"}},
  toolbarCase="case3", needCandidates=false
) else {})


+ Imports.floatingPanel(app, device, orientation, theme, 
if app == "cskin" then [
  keys["键盘设置"],
  keys["app跳转"],
  keys["常用语"],
  keys["性能"],
  keys["剪贴板"],
  keys["脚本"],
  keys["字体管理"],
  keys["菜单"],
  keys["皮肤"],
  keys["skin编辑"],
  keys["Rime页面"],
  keys["触感反馈"],
  keys["命令"],
  keys["方案切换"],
  keys["选单"],
  keys["内嵌"],
  keys["左手模式"],
  keys["右手模式"],
  keys["符号"],
  keys["表情"],
  keys["备份"],
  keys["WiFi传输"],
  keys["同步"],
  keys["部署"],
] else [
  keys["常用语"],
  keys["皮肤"],
  keys["选单"],
  keys["内嵌"],
  keys["方案切换"],
  keys["WiFi传输"],
  keys["同步"],
  keys["部署"],
]
)

+ {
  keyboardBackgroundStyle +: utils.getColor({
    light:{normalColor: "d0d3d9"},
    dark: {normalColor: "1b2c2d"},
  }, theme),
  toolbarBackgroundStyle +: utils.getColor({
    light:{normalColor: "d0d3d9"},
    dark: {normalColor: "1b2c2d"},
  }, theme),
}
