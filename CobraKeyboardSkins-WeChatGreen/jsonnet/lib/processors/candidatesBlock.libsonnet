// lib/processors/candidatesBlock.libsonnet

local Imports = import "../imports.libsonnet";
local utils = import "../utils.libsonnet";
local buttonStyle = Imports.buttonStyle;


local candidateStateButtonSeparatorForegroundStyleName = buttonStyle.candidateStateButtonSeparatorForegroundStyleName;
local verticalCandidateButtonBackgroundStyleName = buttonStyle.systemButtonBackgroundStyleName;
local verticalCandidatesCollectionName = 'verticalCandidatesCollection';
local verticalLastColStyleName = 'verticalLastColStyle';
local verticalLastRowStyleName = 'verticalLastRowStyle';
local verticalCandidatePageUpButtonStyleName = 'verticalCandidatePageUpButtonStyle';
local verticalCandidatePageDownButtonStyleName = 'verticalCandidatePageDownButtonStyle';
local verticalCandidateReturnButtonStyleName = 'verticalCandidateReturnButtonStyle';
local verticalCandidateBackspaceButtonStyleName = 'verticalCandidateBackspaceButtonStyle'; 

function(device, orientation, theme, verticalCandidateType="simple") 

  local horizontalCandidateStyle = {
    horizontalCandidatesStyle: {
      // insets: buttonStyle.baseParams("横向候选布局内距"), // 整个横向候选布局的内距
      backgroundStyle: buttonStyle.toolbarBackgroundStyleName
    },
    horizontalCandidatesLayout: [
      {
        HStack: {
          subviews: [
            {Cell: "horizontalCandidatesCollection"},
            {Cell: "candidateStateButton"},
          ],
        },
      }, // 
    ],
    horizontalCandidatesCollection: {
      type: 'horizontalCandidates',
      candidateStyle: "horizontalCandidateCellStyle", 
      size: { width: "available" }, // horizontalCandidatesSize
      interCellSpacing: Imports.other["候选列表其他参数"]["横向候选字间隙"],
      maxColumns: 
        if orientation != "landscape" then 
          Imports.other["候选列表其他参数"]["竖屏横向候选显示字数阈值"]
        else Imports.other["候选列表其他参数"]["横屏横向候选显示字数阈值"],
      insets: 
        Imports.inner("横向候选列表内距", "cskin", device, orientation), // 候选cell样式显示内距
      // backgroundStyle: "toolbarButtonBackgroundStyleName" // 屏蔽, 穿透使用toolbar背景
    },
    horizontalCandidateCellStyle: 
      buttonStyle.candidatesStyle(device, orientation, theme)
      {
        insets: Imports.inner("横向候选区域内距", "cskin", device, orientation), // 可控制候选字选中背景范围
      },
    candidateStateButton: {
      size: Imports.getSize("candidateStateButtonSize", device, orientation).size,
      action: { 
        shortcut: 
          if verticalCandidateType == "default" then '#candidateFilterPanelToggle'
          else '#candidatesBarStateToggle'
      },
      animation: Imports.animation.getAnimKeys("scaleAnimation"),
      backgroundStyle: "candidateStateButtonBackgroundStyle",
      foregroundStyle: [
        candidateStateButtonSeparatorForegroundStyleName,
        "candidateStateButtonForegroundStyle"
      ]
    },
    candidateStateButtonBackgroundStyle: 
      utils.newAutoStyle(buttonStyle.candidateStateButtonBackgroundStyle(theme)),
    [candidateStateButtonSeparatorForegroundStyleName]: 
      utils.newAutoStyle(buttonStyle.candidateStateButtonSeparatorForegroundStyle(theme)),
    candidateStateButtonForegroundStyle: 
      utils.newAutoStyle(buttonStyle.candidateStateButtonForegroundStyle(theme))
  };

  local verticalCandidateStyle = {
    verticalCandidatesStyle: {
      // insets: Imports.baseParam.inner["纵向候选布局内距"], // 整个纵向候选布局的内距 
      backgroundStyle: "verticalCandidateBackgroundStyle" 
    },
    local verticalCandidatesLayoutCase1 = [
      {
        VStack: {
          subviews: [
            { Cell: verticalCandidatesCollectionName },
          ],
        },
      },
      {
        VStack: {
          style: verticalLastColStyleName,
          subviews: [
            { Cell: "returnPrimaryKeyboardButton" },
            { Cell: "verticalPlaceholderButton1" }, 
            { Cell: "verticalPlaceholderButton2" }, 
          ],
        },
      }
    ],
    local verticalCandidatesLayoutCase2 = [
      {
        HStack: {
          subviews: [
            {
              Cell: verticalCandidatesCollectionName,
            },
          ],
        },
      },
      {
        HStack: {
          style: verticalLastRowStyleName,
          subviews: [
            { Cell: verticalCandidatePageUpButtonStyleName },
            { Cell: verticalCandidatePageDownButtonStyleName },
            { Cell: verticalCandidateReturnButtonStyleName },
            { Cell: verticalCandidateBackspaceButtonStyleName },
          ],
        },
      },
    ],
    verticalCandidatesLayout: 
      if verticalCandidateType == "simple" then verticalCandidatesLayoutCase1
      else if verticalCandidateType == "classic" then verticalCandidatesLayoutCase2 
      else error "verticalCandidateType 可选参数: simple、classic",
    verticalCandidateBackgroundStyle: 
      utils.newAutoStyle(buttonStyle.verticalCandidateBackgroundStyle(theme)),
    [verticalCandidatesCollectionName]: {
      type: "verticalCandidates",
      size: { width: "available" }, 
      // insets: Imports.inner("纵向候选列表内距", "cskin", device, orientation), // 候选cell样式显示内距
      separatorColor: Imports.color("纵向候选区域样式", theme).separatorColor,
      candidateStyle: "verticalCandidateCellStyle"
    } + (if orientation != "landscape" then {
      maxRows: Imports.other["候选列表其他参数"]["竖屏纵向候选列表显示行数"],
      maxColumns: Imports.other["候选列表其他参数"]["竖屏纵向候选列表显示列数"],
    }else{
      maxRows: Imports.other["候选列表其他参数"]["横屏纵向候选列表显示行数"],
      maxColumns: Imports.other["候选列表其他参数"]["横屏纵向候选列表显示列数"],
    }) + (
      if verticalCandidateType == "classic" then {
      backgroundStyle: verticalCandidatesCollectionName + "BackgroundStyle"
    } else {}),
    verticalCandidateCellStyle: 
      buttonStyle.candidatesStyle(device, orientation, theme)
      {
        preferredBackgroundColor: "00000000", // 选中背景色
        insets: Imports.inner("纵向候选区域内距", "cskin", device, orientation), // 可控制候选字选中背景范围
      },
  };
  local verticalCandidateSubclassStyle = if verticalCandidateType == "simple" then {
    [verticalLastColStyleName]: {
      size: Imports.getSize("candidateStateButtonSize", device, orientation).size
    },
    returnPrimaryKeyboardButton: {
      size: { height: Imports.getSize("candidateStateButtonSize", device, orientation).size.width },
      action: { shortcut: '#candidatesBarStateToggle' },
      animation: Imports.animation.getAnimKeys("scaleAnimation"),
      backgroundStyle: "candidateStateButtonBackgroundStyle",
      foregroundStyle: [
        "returnPrimaryKeyboardButtonForegroundStyle"
      ],
    },
    returnPrimaryKeyboardButtonForegroundStyle: 
      utils.newAutoStyle(buttonStyle.returnPrimaryKeyboardButtonForegroundStyle(theme)),
    verticalPlaceholderButton1: {
      size: { height: "available" },
      action: { shortcut: '#verticalCandidatesPageUp' },
    },
    verticalPlaceholderButton2: {
      size: { height: "available" },
      action: { shortcut: '#verticalCandidatesPageDown' },
    },
  } else if verticalCandidateType == "classic" then (
    local candidateButtonTypes = ["PageUp", "PageDown", "Return", "Backspace"];
    local candidateButtonMappings = {
      "PageUp": {
        styleKeyNameSuffix: "PageUpButtonStyle",
        foregroundStyleKeyNameSuffix: "PageUpButtonForegroundStyle",
        specificForegroundStyleRef: { systemImageName: "chevron.up" }, // + 图片前景
        action: { shortcut: '#verticalCandidatesPageUp' },
      },
      "PageDown": {
        styleKeyNameSuffix: "PageDownButtonStyle",
        foregroundStyleKeyNameSuffix: "PageDownButtonForegroundStyle",
        specificForegroundStyleRef: { systemImageName: "chevron.down" },
        action: { shortcut: '#verticalCandidatesPageDown' },
      },
      "Return": {
        styleKeyNameSuffix: "ReturnButtonStyle",
        foregroundStyleKeyNameSuffix: "ReturnButtonForegroundStyle",
        specificForegroundStyleRef: { systemImageName: "return" },
        action: { shortcut: '#candidatesBarStateToggle' },
      },
      "Backspace": {
        styleKeyNameSuffix: "BackspaceButtonStyle",
        foregroundStyleKeyNameSuffix: "BackspaceButtonForegroundStyle",
        specificForegroundStyleRef: { systemImageName: "delete.left" },
        action: 'backspace'
      },
    };
    {
      [verticalCandidatesCollectionName + "BackgroundStyle"]: {
        buttonStyleType: "geometry",
        insets: Imports.inner("纵向候选区域内距", "cskin", device, orientation),
        cornerRadius: Imports.other["候选列表其他参数"]["纵向候选列表区域背景圆角"],
        normalColor: Imports.color("纵向候选区域样式", theme).backgroundColor
      },
      [verticalLastRowStyleName]: Imports.getSize("verticalLastRowStyleSize", device, orientation),
    } +
    std.foldl(
      function(acc, i) (
        local buttonType = candidateButtonTypes[i];
        local mapping = candidateButtonMappings[buttonType];

        local styleKeyName = "verticalCandidate" + mapping.styleKeyNameSuffix;
        local foregroundStyleKeyName = "verticalCandidate" + mapping.foregroundStyleKeyNameSuffix;

        local currentStyles = {
          [styleKeyName]: {
            backgroundStyle: verticalCandidateButtonBackgroundStyleName,
            foregroundStyle: [foregroundStyleKeyName],
            animation: Imports.animation.getAnimKeys("scaleAnimation"),
            action: mapping.action
          },
          [foregroundStyleKeyName]: 
            utils.newAutoStyle(mapping.specificForegroundStyleRef + Imports.color("功能键前景", theme))
        };
        acc + currentStyles
      ),
      std.range(0, std.length(candidateButtonTypes) - 1),
      {}
    )
  ) else {};

  local candidateContextMenuStyle = {
    candidateContextMenu: [
      { name: 's2t', action: { sendKeys: 'Control+Shift+dollar' } },
    ]
  };

  local predictCloseButtonStyle = {
    predictCloseButton: {
      backgroundStyle: "candidateStateButtonBackgroundStyle",
      foregroundStyle: [
        candidateStateButtonSeparatorForegroundStyleName,
        "predictCloseButtonForegroundStyle"
      ]
    },
    predictCloseButtonForegroundStyle: 
      utils.newAutoStyle(buttonStyle.predictCloseButtonForegroundStyle(theme)),
  };

local commonStyles =
  horizontalCandidateStyle
  + candidateContextMenuStyle
  + predictCloseButtonStyle;

if verticalCandidateType == "default" then commonStyles
else
  horizontalCandidateStyle
  + verticalCandidateStyle
  + verticalCandidateSubclassStyle
  + candidateContextMenuStyle
  + predictCloseButtonStyle

  