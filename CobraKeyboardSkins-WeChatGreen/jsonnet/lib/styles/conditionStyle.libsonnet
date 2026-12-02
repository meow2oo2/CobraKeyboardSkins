// lib/effects/conditionStyle.libsonnet


local buttonStyle = import 'buttonStyle.libsonnet';
local name = import '../inputs/name.libsonnet';

// 回车样式
local enterButtonBackgroundStyle = {
  backgroundStyle: [
    {
      styleName: buttonStyle.systemButtonBackgroundStyleName,
      conditionKey: '$returnKeyType',
      conditionValue: [0, 2, 3, 5, 6, 8, 11],
    },
    {
      styleName: buttonStyle.blueButtonBackgroundStyleName,
      conditionKey: '$returnKeyType',
      conditionValue: [1, 4, 7, 9, 10], 
    },
  ]
};

local enterButtonForegroundStyle = {
  foregroundStyle: [
    {
      styleName: buttonStyle.systemButtonForegroundStyleName,
      conditionKey: '$returnKeyType',
      conditionValue: [0, 2, 3, 5, 6, 8, 11],
    },
    {
      styleName: buttonStyle.blueButtonForegroundStyleName,
      conditionKey: '$returnKeyType',
      conditionValue: [1, 4, 7, 9, 10],
    },
  ]
};

// 二级符号列表锁定开关
local symbolicLockStateForegroundStyle = {
  foregroundStyle: [
    {
      styleName: "unlockStyle",
      conditionKey: '$symbolicKeyboardLockState',
      conditionValue: true,
    },
    {
      styleName: "lockStyle",
      conditionKey: '$symbolicKeyboardLockState',
      conditionValue: false,
    },
  ]
};

// 中英切换开关
local c2eToggleForegroundStyle(styleName=[]) = {
  foregroundStyle: [
    {
      styleName: styleName + [buttonStyle.enStyleName],
      conditionKey: "rime$" + name.rimeOptionName.c2e,
      conditionValue: true,
    },
    {
      styleName: styleName + [buttonStyle.cnStyleName],
      conditionKey: "rime$" + name.rimeOptionName.c2e,
      conditionValue: false,
    },
  ]
};

// 简繁切换开关
local s2tToggleForegroundStyle(styleName=[]) = {
  foregroundStyle: [
    {
      styleName: styleName + [buttonStyle.tranStyleName],
      conditionKey: "rime$" + name.rimeOptionName.s2t,
      conditionValue: true,
    },
    {
      styleName: styleName + [buttonStyle.simpStyleName],
      conditionKey: "rime$" + name.rimeOptionName.s2t,
      conditionValue: false,
    },
  ]
};

// prediction预测开关
local predictionToggleForegroundStyle(styleName=[]) = {
  foregroundStyle: [
    {
      styleName: styleName + [buttonStyle.predOffStyleName],
      conditionKey: "rime$" + name.rimeOptionName.prediction,
      conditionValue: false,
    },
    {
      styleName: styleName + [buttonStyle.predOnStyleName],
      conditionKey: "rime$" + name.rimeOptionName.prediction,
      conditionValue: true,
    },
  ]
};

// 分体split开关
local splitStateForegroundStyle = {
  foregroundStyle: [
    {
      styleName: "splitOnStyle",
      conditionKey: '$keyboardSplitState',
      conditionValue: true,
    },
    {
      styleName: "splitOffStyle",
      conditionKey: '$keyboardSplitState',
      conditionValue: false,
    },
  ]
};



{
enterButtonBackgroundStyle: enterButtonBackgroundStyle,
enterButtonForegroundStyle: enterButtonForegroundStyle,
symbolicLockStateForegroundStyle: symbolicLockStateForegroundStyle,
c2eToggleForegroundStyle: c2eToggleForegroundStyle,
s2tToggleForegroundStyle: s2tToggleForegroundStyle,
predictionToggleForegroundStyle: predictionToggleForegroundStyle,
splitStateForegroundStyle: splitStateForegroundStyle,

}

