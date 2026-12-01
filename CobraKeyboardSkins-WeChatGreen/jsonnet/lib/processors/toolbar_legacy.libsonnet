// lib/processors/toolbar_legacy.libsonnet

local Imports = import "../imports.libsonnet";
local utils = import "../utils.libsonnet";
local buttonStyle = Imports.buttonStyle;


local toolbarBackgroundStyleName = buttonStyle.toolbarBackgroundStyleName;
local horizontalCandidateStyleName = 'horizontalCandidateStyle';
local verticalCandidateStyleName = 'verticalCandidateStyle';
local candidateContextMenuStyleName = "candidateContextMenuStyle";
local candidateStateButtonStyleName = buttonStyle.candidateStateButtonStyleName;
local toolbarButtonBackgroundStyleName = buttonStyle.toolbarButtonBackgroundStyleName;
local toolbarButtonRealBackgroundStyleName = buttonStyle.toolbarButtonRealBackgroundStyleName;
local candidateStateButtonSeparatorForegroundStyleName = buttonStyle.candidateStateButtonSeparatorForegroundStyleName;


function(app, device, orientation, theme, params, overrides={}, needCandidates=true, toolbarButtonCount) 

  local buttonCount = if orientation != "landscape" then std.min(toolbarButtonCount + 2, 7) // 工具栏按钮个数，这里预设7，最大可以写 8
                      else std.min(toolbarButtonCount + 2, 8);

  local mainToolbar = {
    toolbar: {
      backgroundStyle: toolbarBackgroundStyleName,
      primaryButtonStyle: "toolbarButtonStyle1",
      secondaryButtonStyle: [
        "toolbarButtonStyle"+ (i + 1)
        for i in std.range(1, buttonCount - 1)
      ],
      horizontalCandidateStyle: horizontalCandidateStyleName,
      verticalCandidateStyle: verticalCandidateStyleName,
      candidateContextMenu: candidateContextMenuStyleName
    }
    + buttonStyle.newToolbarBackgroundStyle(app, theme)
  };
  
  local toolbarButtonConfig = std.foldl(
    function(acc, i) (
      local dynamicConfig = if std.objectHas(params[i], "dynamicConfig") && std.isString(params[i].dynamicConfig)
        then std.get(Imports.dynamicStyle, params[i].dynamicConfig, {})(app) else {};
      local dynamicStyle = if std.objectHas(params[i], "dynamicStyle") && std.isString(params[i].dynamicStyle)
        then std.get(Imports.dynamicStyle, params[i].dynamicStyle, {})(app, device, orientation, theme) else {};
      local dynamicText = if std.objectHas(dynamicStyle, "text") then dynamicStyle else {};
      local currentComponents = {
        ["toolbarButtonStyle" + (i + 1)]: {
          backgroundStyle: toolbarButtonBackgroundStyleName, 
          foregroundStyle: [
            toolbarButtonRealBackgroundStyleName,
            "toolbarButtonForegroundStyle" + (i + 1)
          ],
          action: params[i].action
        } + dynamicConfig,
        [if !std.objectHas(dynamicConfig, "foregroundStyle") then "toolbarButtonForegroundStyle" + (i + 1)]:
          utils.newAutoStyle(
            Imports.color("工具栏按钮前景", theme)
            + utils.getActionLabel(params[i], style="icon")
            + dynamicText
            + (if utils.objectHasAtPath(params[i], ["icon", "systemImageName"]) then {
                fontSize: Imports.font("工具栏区按钮SF前景字体大小", device, orientation),
                // center: Imports.offset("工具栏按钮SF前景偏移", app, device, orientation)
              }
            else 
              {
                fontSize: Imports.font("工具栏区按钮text前景字体大小", device, orientation),
                center: Imports.offset("工具栏按钮text前景偏移", app, device, orientation)
              }
            ), app)
        
      } + (if !std.objectHas(dynamicStyle, "text") then dynamicStyle else {});
      acc + currentComponents
    ),
    std.range(0, buttonCount - 1),
    {}
  ) + 
  {
    [toolbarButtonBackgroundStyleName]: {
      type: "original", 
      normalColor: "00000001",
      highlightColor: "00000001"
    },
    [toolbarButtonRealBackgroundStyleName]: utils.newAutoStyle(buttonStyle.toolbarButtonRealBackgroundStyle(theme), app)
  } + overrides;

  local horizontalCandidateStyle = {
    [horizontalCandidateStyleName]: 
      buttonStyle.candidatesStyle(device, orientation, theme)
      {
        insets: { top: 8, bottom: 1, left: 6, right: 2 }, // 可控制候选字选中背景范围
        candidateStateButtonStyle: candidateStateButtonStyleName,
        itemSpacing: Imports.other["候选列表其他参数"]["横向候选字间隙"],
      },
    [candidateStateButtonStyleName]: {
      backgroundStyle: toolbarButtonBackgroundStyleName,
      foregroundStyle: [
        candidateStateButtonSeparatorForegroundStyleName,
        "candidateStateButtonForegroundStyle"
      ]
    },
    [candidateStateButtonSeparatorForegroundStyleName]: 
      utils.newAutoStyle(buttonStyle.candidateStateButtonSeparatorForegroundStyle(theme), app),
    candidateStateButtonForegroundStyle: 
      utils.newAutoStyle(buttonStyle.candidateStateButtonForegroundStyle(theme), app)
  };

  local verticalCandidateStyle = {
    [verticalCandidateStyleName]: {
      // insets: Imports.getInner("纵向候选列表内距", "hskin", device, orientation),
      bottomRowHeight: Imports.getSize("verticalLastRowStyleSize", device, orientation).size,
      backgroundStyle: "verticalCandidateBackgroundStyle",
      candidateStyle: "verticalCandidateOfCandidateStyle",
      pageUpButtonStyle: "verticalCandidatePageUpButtonStyle",
      pageDownButtonStyle: "verticalCandidatePageDownButtonStyle",
      returnButtonStyle: "verticalCandidateReturnButtonStyle",
      backspaceButtonStyle: "verticalCandidateBackspaceButtonStyle",
    },
    verticalCandidateBackgroundStyle: utils.newAutoStyle(
      Imports.color("键盘区背景", theme) + Imports.fileImage.commentImageStyle("键盘区背景"), app),

    verticalCandidateOfCandidateStyle: 
      Imports.color("纵向候选区域样式", theme)
      + buttonStyle.candidatesStyle(device, orientation, theme)
      {
        preferredBackgroundColor: "00000000", // 选中背景色
        insets: { top: 6, bottom: 1, left: 3, right: 3 },
        cornerRadius: Imports.other["候选列表其他参数"]["纵向候选列表区域背景圆角"],
      },

  };

local verticalCandidateButtonStyles = 
  local candidateButtonTypes = ["PageUp", "PageDown", "Return", "Backspace"];
  local candidateButtonMappings = {
    "PageUp": {
      styleKeyNameSuffix: "PageUpButtonStyle",
      foregroundStyleKeyNameSuffix: "PageUpButtonForegroundStyle",
      specificForegroundStyleRef: {systemImageName: "chevron.up"}
      // + Imports.fileImage.commentImageStyle("纵向候选列表底部PageUp按钮前景") // 图片前景在这里可以加上
    },
    "PageDown": {
      styleKeyNameSuffix: "PageDownButtonStyle",
      foregroundStyleKeyNameSuffix: "PageDownButtonForegroundStyle",
      specificForegroundStyleRef: {systemImageName: "chevron.down"}
    },
    "Return": {
      styleKeyNameSuffix: "ReturnButtonStyle",
      foregroundStyleKeyNameSuffix: "ReturnButtonForegroundStyle",
      specificForegroundStyleRef: {systemImageName: "return"}
    },
    "Backspace": {
      styleKeyNameSuffix: "BackspaceButtonStyle",
      foregroundStyleKeyNameSuffix: "BackspaceButtonForegroundStyle",
      specificForegroundStyleRef: {systemImageName: "delete.left"}
    },
  };

  std.foldl(
    function(acc, i) (
      local buttonType = candidateButtonTypes[i];
      local mapping = candidateButtonMappings[buttonType];

      local styleKeyName = "verticalCandidate" + mapping.styleKeyNameSuffix;
      local foregroundStyleKeyName = "verticalCandidate" + mapping.foregroundStyleKeyNameSuffix;

      local currentStyles = {
        [styleKeyName]: {
          backgroundStyle: "verticalCandidateButtonBackgroundStyleFor" + buttonType,
          foregroundStyle: [foregroundStyleKeyName],
        },
        [foregroundStyleKeyName]: utils.newAutoStyle(
          mapping.specificForegroundStyleRef 
          + Imports.color("功能键前景", theme)
        , app),
        ["verticalCandidateButtonBackgroundStyleFor" + buttonType]: std.get(
          buttonStyle.newSystemButtonBackgroundStyle(app, device, orientation, theme, 
            params=Imports.fileImage.commentImageStyle("纵向候选列表底部" + buttonType + "按钮")), 
            "systemButtonBackgroundStyle", 
            {}
        )
      };
      acc + currentStyles
    ),
    std.range(0, std.length(candidateButtonTypes) - 1),
    {}
  );

local candidateContextMenuStyle = {
  candidateContextMenuStyle: [
    { name: 's2t', action: { sendKeys: 'Control+Shift+dollar' } },
  ]
};
 

local candidateConfig = 
  if needCandidates then 
    horizontalCandidateStyle
    + verticalCandidateStyle
    + verticalCandidateButtonStyles
    + candidateContextMenuStyle 
  else {};

if toolbarButtonCount <= 0 then
  mainToolbar + candidateConfig
else
  mainToolbar + toolbarButtonConfig + candidateConfig