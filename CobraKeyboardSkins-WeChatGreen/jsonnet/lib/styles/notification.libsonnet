// lib/effects/notification.libsonnet
// 监听相同类型的通知，只会生效最后的并且值匹配的样式，否则显示默认样式

local buttonStyle = import 'buttonStyle.libsonnet';
local name = import '../inputs/name.libsonnet';

// 回车预编辑通知
local enterPreeditStateStyleNotificationName = "enterPreeditStateStyleNotification";
local enterPreeditStateStyleNotification = {
  [enterPreeditStateStyleNotificationName]: {
    notificationType: 'preeditChanged',
    backgroundStyle: buttonStyle.blueButtonBackgroundStyleName,
    foregroundStyle: buttonStyle.blueButtonForegroundStyleName,
  },
};

// 空格预编辑通知 $rimePreedit、$rimeCandidate、$rimeCandidateComment、$rimeSchemaName
local spacePreeditStateStyleNotificationName = "spacePreeditStateStyleNotification";
local spacePreeditStateStyleNotification = {
  [spacePreeditStateStyleNotificationName]: {
    notificationType: 'preeditChanged',
    backgroundStyle: buttonStyle.alphabeticButtonBackgroundStyleName,
    foregroundStyle: buttonStyle.spacePreeditStateForegroundStyleName,
  },
};

// 中英切换通知
local c2eToggleStyleNotificationName = ["c2eToggleStyleNotification_cn", "c2eToggleStyleNotification_en"];
local c2eToggleStyleNotification = {
  [c2eToggleStyleNotificationName[0]]: {
    notificationType: 'rime',
    rimeNotificationType: "optionChanged",
    rimeOptionName: name.rimeOptionName.c2e,
    rimeOptionValue: false,
    backgroundStyle: buttonStyle.toolbarButtonRealBackgroundStyleName,
    foregroundStyle: buttonStyle.cnStyleName,
  },
  [c2eToggleStyleNotificationName[1]]: {
    notificationType: 'rime',
    rimeNotificationType: "optionChanged",
    rimeOptionName: name.rimeOptionName.c2e,
    rimeOptionValue: true,
    backgroundStyle: buttonStyle.toolbarButtonRealBackgroundStyleName,
    foregroundStyle: buttonStyle.enStyleName,
  },
};

// 繁简切换通知
local s2tToggleStyleNotificationName = ["s2tToggleStyleNotification_simp", "s2tToggleStyleNotification_tran"];
local s2tToggleStyleNotification = {
  [s2tToggleStyleNotificationName[0]]: {
    notificationType: 'rime',
    rimeNotificationType: "optionChanged",
    rimeOptionName: name.rimeOptionName.s2t,
    rimeOptionValue: false,
    backgroundStyle: buttonStyle.toolbarButtonRealBackgroundStyleName,
    foregroundStyle: buttonStyle.simpStyleName,
  },
  [s2tToggleStyleNotificationName[1]]: {
    notificationType: 'rime',
    rimeNotificationType: "optionChanged",
    rimeOptionName: name.rimeOptionName.s2t,
    rimeOptionValue: true,
    backgroundStyle: buttonStyle.toolbarButtonRealBackgroundStyleName,
    foregroundStyle: buttonStyle.tranStyleName,
  },
};

// 预测开关通知
local predictionToggleStyleNotificationName = ["predictionToggleStyleNotification_on", "predictionToggleStyleNotification_off"];
local predictionToggleStyleNotification = {
  [predictionToggleStyleNotificationName[0]]: {
    notificationType: 'rime',
    rimeNotificationType: "optionChanged",
    rimeOptionName: name.rimeOptionName.prediction,
    rimeOptionValue: true,
    backgroundStyle: buttonStyle.toolbarButtonRealBackgroundStyleName,
    foregroundStyle: buttonStyle.predOnStyleName,
  },
  [predictionToggleStyleNotificationName[1]]: {
    notificationType: 'rime',
    rimeNotificationType: "optionChanged",
    rimeOptionName: name.rimeOptionName.prediction,
    rimeOptionValue: false,
    backgroundStyle: buttonStyle.toolbarButtonRealBackgroundStyleName,
    foregroundStyle: buttonStyle.predOffStyleName,
  },
};

// 九宫格换行键预编辑通知
local CRLFPreeditStateStyleNotificationName = "CRLFPreeditStateStyleNotification";
local CRLFPreeditStateForegroundStyleName = "CRLFPreeditStateForegroundStyle";
local CRLFPreeditStateStyleNotification = {
  [CRLFPreeditStateStyleNotificationName]: {
    notificationType: 'preeditChanged',
    backgroundStyle: buttonStyle.systemButtonBackgroundStyleName,
    foregroundStyle: CRLFPreeditStateForegroundStyleName,
  },
};

// 九宫格1键预编辑通知
local delimiterPreeditStateStyleNotificationName = "delimiterPreeditStateStyleNotification";
local delimiterPreeditStateForegroundStyleName = "delimiterPreeditStateForegroundStyle";
local delimiterPreeditStateStyleNotification = {
  [delimiterPreeditStateStyleNotificationName]: {
    notificationType: 'preeditChanged',
    backgroundStyle: buttonStyle.alphabeticButtonBackgroundStyleName,
    foregroundStyle: delimiterPreeditStateForegroundStyleName,
  },
};



{
enterPreeditStateStyleNotificationName: enterPreeditStateStyleNotificationName,
enterPreeditStateStyleNotification: enterPreeditStateStyleNotification,

spacePreeditStateStyleNotificationName: spacePreeditStateStyleNotificationName,
spacePreeditStateStyleNotification: spacePreeditStateStyleNotification,

c2eToggleStyleNotificationName: c2eToggleStyleNotificationName,
c2eToggleStyleNotification: c2eToggleStyleNotification,

s2tToggleStyleNotificationName: s2tToggleStyleNotificationName,
s2tToggleStyleNotification: s2tToggleStyleNotification,

predictionToggleStyleNotificationName: predictionToggleStyleNotificationName,
predictionToggleStyleNotification: predictionToggleStyleNotification,

CRLFPreeditStateStyleNotificationName: CRLFPreeditStateStyleNotificationName,
CRLFPreeditStateForegroundStyleName: CRLFPreeditStateForegroundStyleName,
CRLFPreeditStateStyleNotification: CRLFPreeditStateStyleNotification,

delimiterPreeditStateStyleNotificationName: delimiterPreeditStateStyleNotificationName,
delimiterPreeditStateForegroundStyleName: delimiterPreeditStateForegroundStyleName,
delimiterPreeditStateStyleNotification: delimiterPreeditStateStyleNotification,

}

