// lib/processors/toolbarBlock.libsonnet

local Imports = import "../imports.libsonnet";
local utils = import "../utils.libsonnet";
local buttonStyle = Imports.buttonStyle;

local toolbar_legacy = import "toolbar_legacy.libsonnet";
local candidatesBlock = import "candidatesBlock.libsonnet";

local toolbarBackgroundStyleName = buttonStyle.toolbarBackgroundStyleName;
local toolbarButtonRealBackgroundStyleName = buttonStyle.toolbarButtonRealBackgroundStyleName;

local Tcase = Imports.other.toolbarCase;
local Vcase = Imports.other.verticalCandidateType;
local Count = Imports.toolbarAction.toolbarButtonCount;

function(app, device, orientation, theme, params, 
  overrides={}, // 待优化：没有预留字段提取过滤，这里留粗合并窗口
  toolbarCase=Tcase, 
  verticalCandidateType=Vcase, 
  toolbarButtonCount=Count,
  needCandidates=true,
  isCellStyle=false
)

  local mainToolbar = { 
    toolbarStyle: {
      // insets: std.get(Imports.baseParam.inner,"工具栏区内距", {}),
      backgroundStyle: toolbarBackgroundStyleName
    },
    local toolbarLayoutCase1 = [
        {
          HStack: {
            subviews: [
              { Cell: "primaryButton" },
              { Cell: "horizontalPlaceholderButton"},
              { Cell: "horizontalSymbolsCollection"},
              { Cell: "dismissKeyboardButton" },
            ],
          },
        }, 
    ],
    local toolbarLayoutCase2 = [
        {
          HStack: {
            subviews: [
              { Cell: "primaryButton" },
              { Cell: "horizontalSymbolsCollection"},
              { Cell: "dismissKeyboardButton" },
            ],
          },
        }, 
    ],
    local maxCount = if orientation != "landscape" then  std.max(toolbarButtonCount + 2, 7)
                        else std.max(toolbarButtonCount + 2, 11),
    local toolbarLayoutCase3 = [
        {
          HStack: {
            subviews: [
              { Cell: "primaryButton"}
            ] + [
              { Cell: "toolbarButtonStyle" + (i + 1) },
              for i in std.range(2, std.min(std.length(params), maxCount) - 1) 
            ] + [
              { Cell: "dismissKeyboardButton" }
            ],
          },
        }, 
    ], // 和case2一样, 但是可以加动画
    local toolbarMap = {
      case1: toolbarLayoutCase1,
      case2: toolbarLayoutCase2,
      case3: toolbarLayoutCase3,
    },
    toolbarLayout: 
      if std.objectHas(toolbarMap, toolbarCase) then toolbarMap[toolbarCase]
      else error "no such this toolbarCase: " + toolbarCase,
  } + buttonStyle.newToolbarBackgroundStyle(app, theme);

  local count = if orientation == "landscape" then 11 else toolbarButtonCount; 
  local horizontalSymbolsCollectionStyle = {
    horizontalSymbolsCollection: {
      type: "horizontalSymbols",
      size: { width: "available" },
      maxColumns: count,
      contentRightToLeft: if (std.length(params) - 2) < count then true else false,
      insets: { left: 1, right: 1 },
      dataSource: "horizontalSymbolsDataSource",
      animation: Imports.animation.getAnimKeys("scaleAnimation"),
      // backgroundStyle: "toolbarBackgroundStyle",
      [if isCellStyle then "cellStyle"]: "collectionCellStyle"
    }
  } + (if isCellStyle then {
    collectionCellStyle: {
      backgroundStyle: "collectionCellBackgroundStyle",
      foregroundStyle: "collectionCellForegroundStyle"
    },
    collectionCellBackgroundStyle: utils.newAutoStyle({
      cornerRadius: 7,
      insets: { top: 3, left: 3, bottom: 3, right: 3 },
      } + utils.getColor({
        light: {
          normalColor: "57575701",
          highlightColor: "FCFFFFE0",
        },
        dark: {
          normalColor: "fefefe01",
          highlightColor: "d1d1d165",
        }
      }, theme)
    ),
    collectionCellForegroundStyle: {
      buttonStyleType: "text",
      } + utils.getColor({
        light: {
          normalColor: "000000",
          highlightColor: "000000",
        },
        dark: {
          normalColor: "feffff",
          highlightColor: "feffff",
        }
    }, theme),
  } else {
    horizontalSymbolsDataSource: [
      { label: std.toString(i + 1), action: params[i].action, styleName: "toolbarButtonStyle"+ (i + 1) }
      for i in std.range(2, std.length(params) - 1)
    ]
  });

  local toolbarSubclassStyle = std.foldl(
    function(acc, i)
      local dynamicConfig = if std.objectHas(params[i], "dynamicConfig") // && std.isString(params[i].dynamicConfig)
        then std.get(Imports.dynamicStyle, params[i].dynamicConfig, {})(app) else {};
      local dynamicStyle = if std.objectHas(params[i], "dynamicStyle") // && std.isString(params[i].dynamicStyle)
        then std.get(Imports.dynamicStyle, params[i].dynamicStyle, {})(app, device, orientation, theme) else {};
      local subclassStyle = {
        ["toolbarButtonStyle" + (i + 1)]: {
          backgroundStyle: toolbarButtonRealBackgroundStyleName, 
          foregroundStyle: [
            "toolbarButtonForegroundStyle" + (i + 1)
          ]
        } 
        + dynamicConfig
        + (if toolbarCase == "case3" then {
            animation: Imports.animation.cskinAnimationName,
            action: params[i].action
        } else {})
      };
      local foreStyle = if !std.objectHas(params[i], "dynamicStyle") then {
        ["toolbarButtonForegroundStyle" + (i + 1)]: 
          buttonStyle.toolbarButtonForegroundStyle(app, device, orientation, theme, params[i])
      } else dynamicStyle;
      acc + subclassStyle + foreStyle,
    std.range(2, std.length(params) - 1),
    {}
  )
  +
  {
    [toolbarButtonRealBackgroundStyleName]: utils.newAutoStyle(buttonStyle.toolbarButtonRealBackgroundStyle(theme), app),
    dismissKeyboardButton: {
      size: Imports.getSize("toolbarButtonSize", device, orientation).size,
      backgroundStyle: toolbarButtonRealBackgroundStyleName, 
      foregroundStyle: [
        "dismissKeyboardButtonForegroundStyle"
      ],
      action: params[1].action,
      animation: Imports.animation.getAnimKeys("scaleAnimation"),
    },
    dismissKeyboardButtonForegroundStyle: 
      buttonStyle.toolbarButtonForegroundStyle(app, device, orientation, theme, params[1]),
    primaryButton: {
      size: Imports.getSize("toolbarButtonSize", device, orientation).size,
      backgroundStyle: toolbarButtonRealBackgroundStyleName, 
      foregroundStyle: [
        "primaryButtonForegroundStyle"
      ],
      action: params[0].action,
      animation: Imports.animation.getAnimKeys("scaleAnimation"),
    },
    primaryButtonForegroundStyle: 
      buttonStyle.toolbarButtonForegroundStyle(app, device, orientation, theme, params[0]),
  } + (if toolbarCase == "case1" then {
    horizontalPlaceholderButton: {
      size:  Imports.getSize("toolbarButtonSize", device, orientation).size, 
      action: "none"
    } 
  } else {} ) 
  + overrides;


if app == "cskin" then
  if toolbarButtonCount <= 0 then
    mainToolbar
    + (if needCandidates then candidatesBlock(device, orientation, theme, verticalCandidateType) else {})
  else
    mainToolbar
    + (if toolbarCase != "case3" then horizontalSymbolsCollectionStyle else {} )
    + (if !isCellStyle then toolbarSubclassStyle else {})
    + (if needCandidates then candidatesBlock(device, orientation, theme, verticalCandidateType) else {} )
else if app == "hskin" then 
  toolbar_legacy(app, device, orientation, theme, params, overrides, needCandidates, toolbarButtonCount)
else {}
