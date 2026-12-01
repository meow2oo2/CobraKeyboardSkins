// lib/styles/buttonStyle.libsonnet

local Imports = import "../imports.libsonnet"; 
local utils = import "../utils.libsonnet";

local hskinBackgroundAnimationName = { animation: Imports.animation.hskinBackgroundAnimationName };
local backgroundCommentStyle = Imports.other["背景色通用参数"] + Imports.other["渐变色通用参数"];
local fileImage= Imports.fileImage.commentImageStyle;

local keyboardBackgroundStyleName = "keyboardBackgroundStyle";
local newKeyboardBackgroundStyle(app="cskin", theme="light", params={}) = 
  utils.newStyleFactory(Imports.color("键盘区背景", theme) + fileImage("键盘区背景"),
  keyboardBackgroundStyleName)(app, params);

local toolbarBackgroundStyleName = "toolbarBackgroundStyle";
local newToolbarBackgroundStyle(app="cskin", theme="light", params={}) = 
  utils.newStyleFactory(Imports.color("键盘区背景", theme) + fileImage("工具栏区背景"),
  toolbarBackgroundStyleName)(app, params);

local preeditBackgroundStyleName = "preeditBackgroundStyle";
local newPreeditBackgroundStyle(app="cskin", theme="light", params={}) = 
  utils.newStyleFactory(Imports.color("键盘区背景", theme) + fileImage("预编辑区背景"),
  preeditBackgroundStyleName)(app, params);

local alphabeticButtonBackgroundStyleName = "alphabeticButtonBackgroundStyle";
local newAlphabeticButtonBackgroundStyle(app="cskin", device, orientation, theme="light", params={}) =
  utils.newStyleFactory(backgroundCommentStyle
  + {insets: Imports.inner("键盘按键背景内距", app, device, orientation)}
  + Imports.color("字母键背景", theme)
  + hskinBackgroundAnimationName 
  + utils.getColor(params, theme, "setBackgroundColor", "setBackgroundImage"),
  alphabeticButtonBackgroundStyleName)(app); 


local systemButtonBackgroundStyleName = "systemButtonBackgroundStyle";
local newSystemButtonBackgroundStyle(app="cskin", device, orientation, theme="light", params={}) =
  utils.newStyleFactory(backgroundCommentStyle
  + {insets: Imports.inner("键盘按键背景内距", app, device, orientation)}
  + Imports.color("功能键背景", theme)
  + hskinBackgroundAnimationName
  + utils.getColor(params, theme, "setBackgroundColor", "setBackgroundImage"),
  systemButtonBackgroundStyleName)(app);

local hintBackgroundStyleName = "hintBackgroundStyle";
local newHintBackgroundStyle(app="cskin", device, orientation, theme="light", params={}) = 
  utils.newStyleFactory(
    {insets: Imports.inner("提示背景内距", app, device, orientation)}
    + backgroundCommentStyle
    + Imports.color("提示背景", theme, app) + fileImage("提示背景"),
  hintBackgroundStyleName)(app, params);


local hintSymbolsBackgroundStyleName = "hintSymbolsBackgroundStyle";
local newHintSymbolsBackgroundStyle(app="cskin", device, orientation, theme="light", params={}) = 
  utils.newStyleFactory(
    {insets: Imports.inner("长按背景内距", app, device, orientation)}
    + backgroundCommentStyle
    + Imports.color("长按背景", theme, app)  
    + fileImage("长按背景"),
  hintSymbolsBackgroundStyleName)(app, params);


local hintSymbolsSelectedBackgroundStyleName = "hintSymbolsSelectedBackgroundStyle";
local newHintSymbolsSelectedBackgroundStyle(app="cskin", device, orientation, theme="light", params={}) =
  utils.newStyleFactory(backgroundCommentStyle
  + {insets: Imports.inner("长按选中背景内距", app, device, orientation)}
  + Imports.color("长按选中背景", theme, app) + fileImage("长按选中背景"),
  hintSymbolsSelectedBackgroundStyleName)(app, params);



local newSystemButtonForegroundStyle(app, device, orientation, theme="light", params={}, style="label") = 
  utils.newAutoStyle(
    (if std.objectHas(params, style) && std.objectHas(params[style], "systemImageName") then {
        fontSize: Imports.font("功能键SF前景字体大小", device, orientation),
        // center: Imports.offset("按键SF前景偏移", app, device, orientation)
      } else {
        fontSize: Imports.font("功能键text前景字体大小", device, orientation),
        center: Imports.offset("按键text前景偏移", app, device, orientation)
    })
    + Imports.color("功能键前景", theme) 
    + utils.getActionLabel(params, style=style)
    + utils.getColor(params, theme, "setForegroundColor", "setForegroundImage")
  , app);

local alphabeticButtonForegroundStyle(app, device, orientation, theme="light", params={},  isUppercase=true) = 
  utils.newAutoStyle(
    {
      fontSize: Imports.font("字母键前景字体大小", device, orientation),
      center: Imports.offset("按键text前景偏移", app, device, orientation)
    }
    + Imports.color("字母按键前景", theme) 
    + utils.getActionLabel(params, style="label", isUppercase=isUppercase)
    + utils.getColor(params, theme, "setForegroundColor", "setForegroundImage")
  , app);

local uppercasedStateForegroundStyle(app, device, orientation, theme="light", params={}) = 
  utils.newAutoStyle(
    {
      fontSize: Imports.font("shift状态字母前景字体大小", device, orientation),
      center: Imports.offset("按键text前景偏移", app, device, orientation)
    }
    + Imports.color("uppercased前景", theme)
    + utils.getActionLabel(params, "uppercasedStateAction", "uppercasedLabel")
    + utils.getColor(params, theme, "setForegroundColor", "setUppercasedImage")
  , app);

local capsLockedStateForegroundStyle(app, device, orientation, theme="light", params={}) = 
  utils.newAutoStyle(
    {
      fontSize: Imports.font("shift状态字母前景字体大小", device, orientation),
      center: Imports.offset("按键text前景偏移", app, device, orientation)
    }
    + Imports.color("capsLocked前景", theme)
    + utils.getActionLabel(params, "uppercasedStateAction", "uppercasedLabel")
    + utils.getColor(params, theme, "setForegroundColor", "setCapsLockedImage")
  , app);

local alphabeticButtonHintForegroundStyle(app, device, orientation, theme="light", params={}) = 
  utils.newAutoStyle(
    {
      fontSize: Imports.font("气泡前景字体大小", device, orientation),
      center: Imports.offset("提示气泡前景偏移", app, device, orientation)
    }
    + Imports.color("提示前景", theme)
    + utils.getActionLabel(params)
    + utils.getColor(params, theme, "setForegroundColor", "hintForegroundStyle")
  , app);

local swipeUpHintForegroundStyle(app, device, orientation, theme="light", params={}) = 
  utils.newAutoStyle(
    {
      fontSize: Imports.font("气泡前景字体大小", device, orientation),
      center: Imports.offset("提示气泡前景偏移", app, device, orientation)
    }
    + Imports.color("提示前景", theme)
    + utils.getActionLabel(params, "swipeUpAction", "swipeUpHintLabel")
  , app);

local swipeDownHintForegroundStyle(app, device, orientation, theme="light", params={}) = 
  utils.newAutoStyle(
    {
      fontSize: Imports.font("气泡前景字体大小", device, orientation),
      center: Imports.offset("提示气泡前景偏移", app, device, orientation)
    }
    + Imports.color("提示前景", theme)
    + utils.getActionLabel(params, "swipeDownAction", "swipeDownHintLabel")
  , app);

local newAlphabeticButtonUpForegroundStyle(app, device, orientation, theme="light", params={}) = 
  utils.newAutoStyle(
    {
      fontSize: Imports.font("上划前景字体大小", device, orientation),
      center: Imports.offset("上划前景偏移", app, device, orientation)
    }
    + Imports.color("上划前景", theme)
    + utils.getActionLabel(params, "swipeUpAction", "swipeUpLabel")
  , app);

local newAlphabeticButtonDownForegroundStyle(app, device, orientation, theme="light", params={}) = 
  utils.newAutoStyle(
    {
      fontSize: Imports.font("下划前景字体大小", device, orientation),
      center: Imports.offset("下划前景偏移", app, device, orientation)
    }
    + Imports.color("下划前景", theme)
    + utils.getActionLabel(params, "swipeDownAction", "swipeDownLabel")
  , app);

local newAlphabeticButtonHintSymbolsForegroundStyle(app, device, orientation, theme="light") = 
  {
    fontSize: Imports.font("长按前景字体大小", device, orientation),
    center: Imports.offset("长按前景偏移", app, device, orientation)
  }
  + Imports.color("长按前景", theme);



local systemButtonForegroundStyleName = 'systemButtonForegroundStyle';
local blueButtonForegroundStyleName = 'blueButtonForegroundStyle';
local spacePreeditStateForegroundStyleName = 'spacePreeditStateForegroundStyle';

local blueButtonBackgroundStyleName = "blueButtonBackgroundStyle";
local newBlueButtonBackgroundStyle(app="cskin", device, orientation, theme="light", params={}) =
  utils.newStyleFactory(backgroundCommentStyle
  + {insets: Imports.inner("键盘按键背景内距", app, device, orientation)}
  + Imports.color("蓝色键背景", theme)
  + hskinBackgroundAnimationName,
  blueButtonBackgroundStyleName)(app, params);

local newBlueButtonForegroundStyle(app, device, orientation, theme="light", params={}, style="label") = 
  utils.newAutoStyle(
    (if std.objectHas(params, style) && std.objectHas(params[style], "systemImageName") then {
        fontSize: Imports.font("功能键SF前景字体大小", device, orientation),
        // center: Imports.offset("按键SF前景偏移", app, device, orientation)
      } else {
        fontSize: Imports.font("功能键text前景字体大小", device, orientation),
        center: Imports.offset("按键text前景偏移", app, device, orientation)
    })
    + Imports.color("蓝色键前景", theme)
    + utils.getActionLabel(params, style=style)
  , app);



local toolbarButtonRealBackgroundStyle(theme) = Imports.color("工具栏按钮背景", theme){
  systemImageName: "circlebadge.fill",
  fontSize: 45,
  // center: {x: 0.5, y: 0.62}
  };

local toolbarButtonForegroundStyle(app, device, orientation, theme="light", params={},  style="icon") = 
  utils.newAutoStyle(
    (if std.objectHas(params, style) && std.objectHas(params[style], "systemImageName") then {
        fontSize: Imports.font("工具栏区按钮SF前景字体大小", device, orientation),
        fontWeight: "medium"
        // center: Imports.offset("工具栏按钮SF前景偏移", app, device, orientation)
      } else {
        fontSize: Imports.font("工具栏区按钮text前景字体大小", device, orientation),
        fontWeight: "medium",
        center: Imports.offset("工具栏按钮text前景偏移", app, device, orientation)
    })
    + Imports.color("工具栏按钮前景", theme)
    + utils.getActionLabel(params, style=style)
    + utils.getColor(params, theme, "setForegroundColor", "setForegroundImage")
  , app);


local candidateStateButtonStyleName = 'candidateStateButtonStyle';
local toolbarButtonBackgroundStyleName = "toolbarButtonBackgroundStyle";
local toolbarButtonRealBackgroundStyleName = "toolbarButtonRealBackgroundStyle";

local candidatesStyle(device, orientation, theme) = Imports.color("候选字颜色", theme){
  indexFontSize: Imports.font("候选区索引字体大小", device, orientation),
  textFontSize: Imports.font("候选区候选字体大小", device, orientation),
  commentFontSize: Imports.font("候选区注释字体大小", device, orientation),
  indexFontWeight: "light",
  textFontWeight: "regular",
  commentFontWeight: "light",
  };
 
// 预测关闭按钮样式
local predictCloseButtonForegroundStyle(theme) = 
  {
    systemImageName: "xmark",
    fontSize: 18,
    fontWeight: "regular",
    center: { x: 0.5, y: 0.56}
  }
  + Imports.color("候选展开收起按钮前景", theme) + std.get(fileImage("预测关闭按钮"), "setForegroundImage", {});

// 候选展开收起按钮背景
local candidateStateButtonBackgroundStyle(theme) = utils.getColor({
  light: {
    normalColor: "57575701",
    highlightColor: "00103412",
  },
  dark: {
    normalColor: "fefefe01",
    highlightColor: "d1d1d165",
  }
}, theme) 
  + hskinBackgroundAnimationName
  + {cornerRadius: 7, insets: { top: 3, bottom: 3, left: 3, right: 3 } };

local candidateStateButtonForegroundStyle(theme) = 
  {
    systemImageName: "chevron.down",
    fontSize: 18,
    fontWeight: "regular",
    center: { x: 0.5, y: 0.56}
  }
  + Imports.color("候选展开收起按钮前景", theme) + std.get(fileImage("横向候选展开按钮"), "setForegroundImage", {});

local returnPrimaryKeyboardButtonForegroundStyle(theme) = 
  {
    systemImageName: "chevron.up",
    fontSize: 18,
    fontWeight: "regular",
  }
  + Imports.color("候选展开收起按钮前景", theme) + std.get(fileImage("纵向候选收起按钮"), "setForegroundImage", {});

 // 横向候选按钮分割线前景
local candidateStateButtonSeparatorForegroundStyleName = "candidateStateButtonSeparatorForegroundStyle";
local candidateStateButtonSeparatorForegroundStyle(theme) = {
  systemImageName: "poweron",
  fontSize: 33,
  fontWeight: "ultraLight",
  center: { x: -0.01, y: 0.56},
  } + utils.getColor({
    light: {
      normalColor: "57575791",
      highlightColor: "57575791",
    },
    dark: {
      normalColor: "fefefe66",
      highlightColor: "fefefe66",
    }
  }, theme);

// 纵向候选面板背景
local verticalCandidateBackgroundStyle(theme) = 
  Imports.color("键盘区背景", theme) + fileImage("纵向候选布局背景") + hskinBackgroundAnimationName;

// 符号角标样式
local fullStyle(app, device, orientation, theme) = {
  fullStyle: utils.newAutoStyle({
    text: "全",
    fontSize: Imports.font("全半角标前景字体大小", device, orientation),
    fontWeight: "light",
    center: Imports.offset("符号角标前景偏移", app, device, orientation)
  } + Imports.color("全半角标前景", theme, app) , app)
};
local halfStyle(app, device, orientation, theme) = {
  halfStyle: utils.newAutoStyle({
    text: "半",
    fontSize: Imports.font("全半角标前景字体大小", device, orientation),
    fontWeight: "light",
    center: Imports.offset("符号角标前景偏移", app, device, orientation)
  } + Imports.color("全半角标前景", theme, app) , app)
};

local rimeSchema(keyboardName, app="hskin") = 
  if app == "hskin" then {
    rimeSchema: std.get(Imports.name.rimeschemaName, keyboardName, {})
  } else {};

{
  rimeSchema: rimeSchema,
  
  fullStyle: fullStyle,
  halfStyle: halfStyle,

  candidateStateButtonBackgroundStyle: candidateStateButtonBackgroundStyle,
  candidateStateButtonStyleName: candidateStateButtonStyleName,
  toolbarButtonBackgroundStyleName: toolbarButtonBackgroundStyleName,
  toolbarButtonRealBackgroundStyleName: toolbarButtonRealBackgroundStyleName,

  candidateStateButtonSeparatorForegroundStyle: candidateStateButtonSeparatorForegroundStyle,
  candidateStateButtonSeparatorForegroundStyleName: candidateStateButtonSeparatorForegroundStyleName,
  verticalCandidateBackgroundStyle: verticalCandidateBackgroundStyle,
  returnPrimaryKeyboardButtonForegroundStyle: returnPrimaryKeyboardButtonForegroundStyle,
  candidateStateButtonForegroundStyle: candidateStateButtonForegroundStyle,
  predictCloseButtonForegroundStyle: predictCloseButtonForegroundStyle,
  candidatesStyle: candidatesStyle,
  toolbarButtonRealBackgroundStyle: toolbarButtonRealBackgroundStyle,
  toolbarButtonForegroundStyle: toolbarButtonForegroundStyle,

  newSystemButtonForegroundStyle: newSystemButtonForegroundStyle,
  newBlueButtonForegroundStyle: newBlueButtonForegroundStyle,
  alphabeticButtonForegroundStyle: alphabeticButtonForegroundStyle,
  uppercasedStateForegroundStyle: uppercasedStateForegroundStyle,
  capsLockedStateForegroundStyle: capsLockedStateForegroundStyle,
  alphabeticButtonHintForegroundStyle: alphabeticButtonHintForegroundStyle,
  swipeUpHintForegroundStyle: swipeUpHintForegroundStyle,
  swipeDownHintForegroundStyle: swipeDownHintForegroundStyle,
  newAlphabeticButtonUpForegroundStyle: newAlphabeticButtonUpForegroundStyle,
  newAlphabeticButtonDownForegroundStyle: newAlphabeticButtonDownForegroundStyle,
  newAlphabeticButtonHintSymbolsForegroundStyle: newAlphabeticButtonHintSymbolsForegroundStyle,

  newKeyboardBackgroundStyle: newKeyboardBackgroundStyle,
  newToolbarBackgroundStyle: newToolbarBackgroundStyle,
  newPreeditBackgroundStyle: newPreeditBackgroundStyle,
  newAlphabeticButtonBackgroundStyle: newAlphabeticButtonBackgroundStyle,
  newSystemButtonBackgroundStyle: newSystemButtonBackgroundStyle,
  newBlueButtonBackgroundStyle: newBlueButtonBackgroundStyle,
  newHintBackgroundStyle: newHintBackgroundStyle,
  newHintSymbolsBackgroundStyle: newHintSymbolsBackgroundStyle,
  newHintSymbolsSelectedBackgroundStyle: newHintSymbolsSelectedBackgroundStyle,

  keyboardBackgroundStyleName: keyboardBackgroundStyleName,
  toolbarBackgroundStyleName: toolbarBackgroundStyleName,
  preeditBackgroundStyleName: preeditBackgroundStyleName,
  alphabeticButtonBackgroundStyleName: alphabeticButtonBackgroundStyleName,
  systemButtonBackgroundStyleName: systemButtonBackgroundStyleName,
  blueButtonBackgroundStyleName: blueButtonBackgroundStyleName,
  hintBackgroundStyleName: hintBackgroundStyleName,
  hintSymbolsBackgroundStyleName: hintSymbolsBackgroundStyleName,
  hintSymbolsSelectedBackgroundStyleName: hintSymbolsSelectedBackgroundStyleName,

  systemButtonForegroundStyleName: systemButtonForegroundStyleName,
  blueButtonForegroundStyleName: blueButtonForegroundStyleName,
  spacePreeditStateForegroundStyleName: spacePreeditStateForegroundStyleName,

  lockStyleName: "lockStyle",
  unlockStyleName: "unlockStyle",
  enStyleName: "enStyle",
  cnStyleName: "cnStyle",
  tranStyleName: "tranStyle",
  simpStyleName: "simpStyle",
  predOffStyleName: "predOffStyle",
  predOnStyleName: "predOnStyle",

}