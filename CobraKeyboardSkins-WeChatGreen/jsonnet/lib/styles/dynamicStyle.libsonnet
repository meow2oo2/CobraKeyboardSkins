// lib/dynamicStyle.libsonnet

local buttonStyle = import 'buttonStyle.libsonnet';
local conditionStyle = import "conditionStyle.libsonnet";
local notification = import "notification.libsonnet";
local javascript = import "javascript.libsonnet";


// 回车键动态样式
local  enterButtonDynamicConfig(app) = 
  if app == "cskin" then
    conditionStyle.enterButtonBackgroundStyle
    + conditionStyle.enterButtonForegroundStyle
    + { notification: notification.enterPreeditStateStyleNotificationName }
  else 
    javascript.js_enterbackgroundStyle
    + javascript.js_enterforegroundStyle
    + javascript.js_enterpreeditStateForegroundStyle; // 方式一：背景不能变化
     // 方式二：背景变化，需要图片前景作为背景
    // + {preeditStateForegroundStyle: ["preeditStatebackgroundStyle", buttonStyle.blueButtonForegroundStyleName]};

local enterButtonDynamicStyle(app, device, orientation, theme) = 
  if app == "cskin" then
    notification.enterPreeditStateStyleNotification
    + buttonStyle.newBlueButtonBackgroundStyle(app, device, orientation, theme)
    + {
      [buttonStyle.systemButtonForegroundStyleName]:
        buttonStyle.newSystemButtonForegroundStyle(app, device, orientation, theme, 
          params={text: "$returnKeyType"}
        ),
      [buttonStyle.blueButtonForegroundStyleName]: 
        buttonStyle.newBlueButtonForegroundStyle(app, device, orientation, theme, 
          params={text: "$returnKeyType"}
        )
    }
  else 
    buttonStyle.newBlueButtonBackgroundStyle(app, device, orientation, theme)
    + {
      [buttonStyle.blueButtonForegroundStyleName]: 
        buttonStyle.newBlueButtonForegroundStyle(app, device, orientation, theme, 
            params= javascript.js_entertextStyle
          ),
      [buttonStyle.systemButtonForegroundStyleName]: 
        buttonStyle.newSystemButtonForegroundStyle(app, device, orientation, theme, 
            params= javascript.js_entertextStyle
          ),
      // ["preeditStatebackgroundStyle"]: {
      //   animation: "xxx",
      //   normalImage: { file: "enter-blue-qr", image: "IMG1"},
      //   highlightImage: { file: "enter-qr-press", image: "IMG1"},
      //   targetScale: {},
      //   center: {}
      // }, // 方式二附加
    };

// 空格键动态样式
local  spaceButtonDynamicConfig(app) = 
  if app == "cskin" then
    { notification: notification.spacePreeditStateStyleNotificationName}
  else 
    {preeditStateForegroundStyle: ["spacePreeditStateForegroundStyle"]}; 

local  spaceButtonDynamicStyle(type="text") = function(app, device, orientation, theme)
  local typeParams = {
    cskin: {
      text: { text: "选定" },
      rimeSchemaName: { text: "$rimeSchemaName", center: {x:0.6, y: 0.2 } },
      rimePreedit: { text: "$rimePreedit" },
      rimeCandidate: { text: "$rimeCandidate" },
      rimeCandidateComment: { text: "$rimeCandidateComment" },
    },
    hskin: {
      text: { text: "选定" },
      rimeSchemaName: { text: "$inputSchemaName", center: {x:0.6, y: 0.2 } },
      rimePreedit: javascript.js_preedit,
      rimeCandidate: javascript.js_candidates,
      rimeCandidateComment: javascript.js_comment,
      preedit_candidates: javascript.js_preedit_candidates
    },
  };
  local params = std.get(std.get(typeParams, app, {}), type, {});
  if app == "cskin" then
    notification.spacePreeditStateStyleNotification 
    + {
    [buttonStyle.spacePreeditStateForegroundStyleName]:
      buttonStyle.alphabeticButtonForegroundStyle(app, device, orientation, theme, params=params)
    }
  else {
    spacePreeditStateForegroundStyle: 
      buttonStyle.alphabeticButtonForegroundStyle(app, device, orientation, theme, params=params)
  }; 

// 二级符号列表锁定开关
local symbolicLockStateDynamicConfig(app) = 
  if app == "cskin" then conditionStyle.symbolicLockStateForegroundStyle
  else javascript.js_symbolicLockState;
local symbolicLockStateDynamicStyle(app, device, orientation, theme) = {
  [buttonStyle.lockStyleName]: 
    buttonStyle.newSystemButtonForegroundStyle(app, device, orientation, theme, 
      params= {label: {systemImageName: "lock.open", highlightSystemImageName: "lock.open.fill"}}
    ),
  [buttonStyle.unlockStyleName]: 
    buttonStyle.newSystemButtonForegroundStyle(app, device, orientation, theme, 
      params= {label: {systemImageName: "lock", highlightSystemImageName: "lock.fill"}}
    )
};

// 中英切换开关
local c2eToggleForegroundStyleDynamicConfig(app, styleName=[], isText=true) =
  if app == "cskin" then 
    conditionStyle.c2eToggleForegroundStyle(styleName) + { notification: notification.c2eToggleStyleNotificationName } 
  else 
    if !isText then javascript.js_ascii_mode(isText) else {};
local c2eToggleForegroundStyleDynamicStyle(app, device, orientation, theme, isText=true) = 
  local style = {
    [buttonStyle.cnStyleName]: 
      buttonStyle.toolbarButtonForegroundStyle(app, device, orientation, theme, params={text: "中"}),
    [buttonStyle.enStyleName]: 
      buttonStyle.toolbarButtonForegroundStyle(app, device, orientation, theme, params={text: "英"}),
  };
  if app == "cskin" then notification.c2eToggleStyleNotification + style
  else 
    if !isText then style else javascript.js_ascii_mode(isText);

// 简繁切换开关
local s2tToggleForegroundStyleDynamicConfig(app, styleName=[], isText=true) = 
  if app == "cskin" then 
    conditionStyle.s2tToggleForegroundStyle(styleName) + { notification: notification.s2tToggleStyleNotificationName }
  else 
    if !isText then javascript.js_traditionalization(isText) else {};
local s2tToggleForegroundStyleDynamicStyle(app, device, orientation, theme, isText=true) = 
  local style = {
    [buttonStyle.simpStyleName]: 
      buttonStyle.toolbarButtonForegroundStyle(app, device, orientation, theme, params={text: "简"}),
    [buttonStyle.tranStyleName]: 
      buttonStyle.toolbarButtonForegroundStyle(app, device, orientation, theme, params={text: "繁"}),
  };
  if app == "cskin" then notification.s2tToggleStyleNotification + style
  else 
    if !isText then style else javascript.js_traditionalization(isText);


// prediction预测开关(需方案支持)
local predictionToggleForegroundStyleDynamicConfig(app, styleName=[], isText=false) = 
  if app == "cskin" then 
    conditionStyle.predictionToggleForegroundStyle(styleName) + { notification: notification.predictionToggleStyleNotificationName }
  else 
    if !isText then javascript.js_prediction(isText) else {};
local predictionToggleForegroundStyleDynamicStyle(app, device, orientation, theme, isText=false) = 
  local style = {
    [buttonStyle.predOnStyleName]: 
      buttonStyle.toolbarButtonForegroundStyle(app, device, orientation, theme, 
        params={icon: {systemImageName: "pencil.line"}}
      ),
    [buttonStyle.predOffStyleName]: 
      buttonStyle.toolbarButtonForegroundStyle(app, device, orientation, theme, 
        params={icon: {systemImageName: "pencil.slash"}}
      ),
  };
  if app == "cskin" then notification.predictionToggleStyleNotification + style
  else 
    if !isText then style else javascript.js_prediction(isText);

// 九宫格换行键动态样式
local  CRLFButtonDynamicConfig(app) = 
  if app == "cskin" then
    { notification: notification.CRLFPreeditStateStyleNotificationName}
  else 
    {preeditStateForegroundStyle: ["CRLFPreeditStateForegroundStyle"]}; 

local  CRLFButtonDynamicStyle = function(app, device, orientation, theme)
  if app == "cskin" then
    notification.CRLFPreeditStateStyleNotification 
    + {
    [notification.CRLFPreeditStateForegroundStyleName]:
      buttonStyle.newSystemButtonForegroundStyle(app, device, orientation, theme, params={text: "重输"})
    }
  else {
    CRLFPreeditStateForegroundStyle: 
      buttonStyle.newSystemButtonForegroundStyle(app, device, orientation, theme, params={text: "重输"})
  }; 

// 九宫格1键动态样式
local  delimiterButtonDynamicConfig(app) = 
  if app == "cskin" then
    { notification: notification.delimiterPreeditStateStyleNotificationName}
  else 
    {preeditStateForegroundStyle: ["delimiterPreeditStateForegroundStyle"]}; 

local  delimiterButtonDynamicStyle = function(app, device, orientation, theme)
  if app == "cskin" then
    notification.delimiterPreeditStateStyleNotification 
    + {
    [notification.delimiterPreeditStateForegroundStyleName]:
      buttonStyle.alphabeticButtonForegroundStyle(app, device, orientation, theme, params={text: "'词"})
    }
  else {
    delimiterPreeditStateForegroundStyle: 
      buttonStyle.alphabeticButtonForegroundStyle(app, device, orientation, theme, params={text: "'词"})
  }; 

// 分体split开关
local splitStateDynamicConfig(app) = 
  if app == "cskin" then conditionStyle.splitStateForegroundStyle
  else error "hskin is not toggleSplitState";
local splitStateDynamicStyle(app, device, orientation, theme) = {
  ["splitOffStyle"]: 
    buttonStyle.newSystemButtonForegroundStyle(app, device, orientation, theme, 
      params= {label: {systemImageName: "rectangle.portrait.arrowtriangle.2.outward"}}
    ),
  ["splitOnStyle"]: 
    buttonStyle.newSystemButtonForegroundStyle(app, device, orientation, theme, 
      params= {label: {systemImageName: "rectangle.portrait.arrowtriangle.2.inward"}}
    )
};

{
  enterButtonDynamicConfig: enterButtonDynamicConfig,
  enterButtonDynamicStyle: enterButtonDynamicStyle,

  spaceButtonDynamicConfig: spaceButtonDynamicConfig,
  spaceButtonDynamicStyle: spaceButtonDynamicStyle,

  symbolicLockStateDynamicConfig: symbolicLockStateDynamicConfig,
  symbolicLockStateDynamicStyle: symbolicLockStateDynamicStyle,

  c2eToggleForegroundStyleDynamicConfig: c2eToggleForegroundStyleDynamicConfig,
  c2eToggleForegroundStyleDynamicStyle: c2eToggleForegroundStyleDynamicStyle,

  s2tToggleForegroundStyleDynamicConfig: s2tToggleForegroundStyleDynamicConfig,
  s2tToggleForegroundStyleDynamicStyle: s2tToggleForegroundStyleDynamicStyle,

  predictionToggleForegroundStyleDynamicConfig: predictionToggleForegroundStyleDynamicConfig,
  predictionToggleForegroundStyleDynamicStyle: predictionToggleForegroundStyleDynamicStyle,

  CRLFButtonDynamicConfig: CRLFButtonDynamicConfig,
  CRLFButtonDynamicStyle: CRLFButtonDynamicStyle,

  delimiterButtonDynamicConfig: delimiterButtonDynamicConfig,
  delimiterButtonDynamicStyle: delimiterButtonDynamicStyle,

  splitStateDynamicConfig: splitStateDynamicConfig,
  splitStateDynamicStyle: splitStateDynamicStyle,

}