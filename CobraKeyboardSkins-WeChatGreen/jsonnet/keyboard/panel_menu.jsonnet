// keyboard/panel_menu.jsonnet

local Imports = import '../lib/imports.libsonnet';
local utils = import "../lib/utils.libsonnet";
local buttonStyle = Imports.buttonStyle;

function(app, device, orientation, theme)

local _ = utils.makeParamValidator(app, device, orientation, theme);

local keys = Imports.functionList(app);
local isCskin = app == "cskin";

local params =
  if isCskin then [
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
  ];

local base = Imports.floatingPanel(app, device, orientation, theme, params);

local toolbarButtonRealBackgroundStyleName = buttonStyle.toolbarButtonRealBackgroundStyleName;

local headerParams = [
  { action: "returnLastKeyboard", icon: { systemImageName: "chevron.up" } },
  { action: "returnLastKeyboard" },
  { action: "settings", icon: { systemImageName: "slider.horizontal.3" } },
];

local headerRow = {
  HStack: {
    style: "headerRowStyle",
    subviews: [
      { Cell: "menuHeaderButton1" },
      { Cell: "menuHeaderButton2" },
      { Cell: "menuHeaderButton3" },
    ],
  },
};

local mkHeaderButton(idx, p) =
  if idx == 2 then {
    ["menuHeaderButton" + idx]: {
      size: { width: "available" },
      action: p.action,
    },
  } else {
    ["menuHeaderButton" + idx]: {
      size: Imports.getSize("toolbarButtonSize", device, orientation).size,
      backgroundStyle: toolbarButtonRealBackgroundStyleName,
      foregroundStyle: ["menuHeaderButtonForeground" + idx],
      action: p.action,
      animation: Imports.animation.getAnimKeys("scaleAnimation"),
    },
    ["menuHeaderButtonForeground" + idx]:
      buttonStyle.toolbarButtonForegroundStyle(app, device, orientation, theme, p),
  };

local headerStyles =
  mkHeaderButton(1, headerParams[0])
  + mkHeaderButton(2, headerParams[1])
  + mkHeaderButton(3, headerParams[2])
  + {
    [toolbarButtonRealBackgroundStyleName]:
      utils.newAutoStyle(buttonStyle.toolbarButtonRealBackgroundStyle(theme), app),
    headerRowStyle: {
      size: { height: "0.2174" },
    },
  };

base
+ (if isCskin then headerStyles else {})
+ {
  keyboardLayout:
    (if isCskin then [headerRow] else []) + base.keyboardLayout,
  keyboardBackgroundStyle +: utils.getColor({
    light: { normalColor: "d0d3d9" },
    dark: { normalColor: "1b2c2d" },
  }, theme)
  + {cornerRadius: 24},
}

