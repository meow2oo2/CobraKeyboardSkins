// lib/processors/keyboardBlock.libsonnet

local Imports = import "../imports.libsonnet";
local utils = import "../utils.libsonnet";
local buttonStyle = Imports.buttonStyle;

local createButtons(app, device, orientation, theme) =
  local isCskin = app == "cskin";
  local defaultSize = Imports.getSize("default", device, orientation).size;
  local hintStyleSize = Imports.getSize("hintStyleSize", device, orientation).size;
  local hintSymbolsSize = Imports.getSize("hintSymbolsSize", device, orientation).size;
  local hintSymbolsInsets = Imports.inner("长按符号列表内距", app, device, orientation);
  local hintSymbolsForegroundStyle = buttonStyle.newAlphabeticButtonHintSymbolsForegroundStyle(app, device, orientation, theme);
  local checkOverflow = std.get(Imports.other, "checkIfOverflowsParentHeight", {});
  local hskinAnim = if !isCskin then { animation: Imports.animation.hskinForegroundAnimationName } else {};
  local cskinAnim = if isCskin then Imports.animation.cskinAnimationName else null;


  local buildButton(
    name, 
    params,
    needHintStyle,                  // 提示气泡开关
    needUpperStyle,                 // 大写状态开关
    needSwipeStyle,                 // 划动样式开关
    needClickHintStyle,             // 点击提示开关
    backgroundStyleName,            // 指定背景样式
    foregroundStylePrimary,         // 指定前景样式
    // isUppercase=true,            // 大写前景开关
  ) =
    local hasSwipeUp = std.objectHas(params, "swipeUpAction");
    local hasSwipeDown = std.objectHas(params, "swipeDownAction");
    local hasGridConfig = isCskin && std.objectHas(params, "gridSymbolRows");
    local hasGridSymbols = hasGridConfig && params.gridSymbolRows.useGridStyle == true;
    local actions = std.get(params, "actions", []);
    local actionsLen = std.length(actions);


    // 按键主配置
    local foregroundLowerStyle = std.get(params, "foregroundLowerStyle", []);
    local mainConfig = (
      local swipeUpStyle = if needSwipeStyle && hasSwipeUp then [name + "UpForegroundStyle"] else [];
      local swipeDownStyle = if needSwipeStyle && hasSwipeDown then [name + "DownForegroundStyle"] else [];
      local swipeStyles = swipeUpStyle + swipeDownStyle;
      {
        [name]: {
          size: defaultSize,
          [if cskinAnim != null then "animation"]: cskinAnim,
          backgroundStyle: backgroundStyleName,
          
          foregroundStyle: foregroundLowerStyle + [name + "ForegroundStyle"] + swipeStyles,

          [if needUpperStyle then "uppercasedStateForegroundStyle"]:
            foregroundLowerStyle + [name + "UppercaseStateForegroundStyle"] + swipeStyles,

          [if needUpperStyle then "capsLockedStateForegroundStyle"]:
            foregroundLowerStyle + [name + "CapsLockedStateForegroundStyle"] + swipeStyles,

          [if needHintStyle then "hintStyle"]: name + "HintStyle",
          
          [if actionsLen > 0 then
            if isCskin then "hintSymbolsStyle" else "holdSymbolsStyle"]: name + "HintSymbolsStyle",

          [if hasGridSymbols then "hintSymbolsGridStyle"]: name + "HintSymbolsGridStyle",
        }
        + utils.extractProperties(params, [
          "size", "bounds", "backgroundStyle", "foregroundStyle",
          "uppercasedStateForegroundStyle", "capsLockedStateForegroundStyle",
          "action", "uppercasedStateAction", "preeditStateAction",
          "repeatAction", "swipeUpAction", "swipeDownAction",
        ]
        + (if isCskin then ["animation", "notification"]
           else ["swipeLeftAction", "swipeRightAction", "preeditStateForegroundStyle"]
          )
        )
      }
    );

    // 前景样式
    local foregroundStyleConfig =
      local base = {
        [if !std.objectHas(params, "foregroundStyle") then name + "ForegroundStyle"]:
          foregroundStylePrimary("default") + hskinAnim,

        [if needUpperStyle then name + "UppercaseStateForegroundStyle"]:
          foregroundStylePrimary("uppercase") + hskinAnim,

        [if needUpperStyle then name + "CapsLockedStateForegroundStyle"]:
          foregroundStylePrimary("capslock") + hskinAnim,

        [if needSwipeStyle && std.objectHas(params, "swipeUpAction") then name + "UpForegroundStyle"]:
          foregroundStylePrimary("swipeUp") + hskinAnim,

        [if needSwipeStyle && std.objectHas(params, "swipeDownAction") then name + "DownForegroundStyle"]:
          foregroundStylePrimary("swipeDown") + hskinAnim,
      };
      local patch = utils.extractProperties(params, [
        name + "ForegroundStyle",
        name + "UppercaseStateForegroundStyle",
        name + "CapsLockedStateForegroundStyle",
        name + "UpForegroundStyle",
        name + "DownForegroundStyle",
      ]); 
    if patch != {} then std.mergePatch(base, patch) else base;

    // hint 主配置
    local hintForegroundLowerStyle = std.get(params, "hintForegroundLowerStyle", []);
    local mainHintConfig = 
      local base = if needHintStyle then {
        [name + "HintStyle"]: {
          [if isCskin then "checkIfOverflowsParentHeight"]: checkOverflow,
          [if isCskin then "size"]: hintStyleSize,
          [if needClickHintStyle then "backgroundStyle"]: buttonStyle.hintBackgroundStyleName,
          [if needClickHintStyle then "foregroundStyle"]: hintForegroundLowerStyle + [name + "HintForegroundStyle"],

          [if hasSwipeUp then "swipeUpForegroundStyle"]:
            (if !needClickHintStyle then [buttonStyle.hintBackgroundStyleName] else [])
            + hintForegroundLowerStyle + [name + "SwipeUpHintForegroundStyle"]
            + utils.extraSymbolBadgeStyle(params.swipeUpAction),

          [if hasSwipeDown then "swipeDownForegroundStyle"]:
            (if !needClickHintStyle then [buttonStyle.hintBackgroundStyleName] else [])
            + hintForegroundLowerStyle + [name + "SwipeDownHintForegroundStyle"]
            + utils.extraSymbolBadgeStyle(params.swipeDownAction),
        } 
      } else {};
    if std.objectHas(params, "hintStyle") then std.mergePatch(base, {[name + "HintStyle"]: params.hintStyle}) else base;

    // hint 前景样式
    local hintForegroundStyleConfig =
      local base = {
        [if needClickHintStyle then (name + "HintForegroundStyle")]:
          buttonStyle.alphabeticButtonHintForegroundStyle(app, device, orientation, theme, params),

        [if hasSwipeUp then (name + "SwipeUpHintForegroundStyle")]:
          buttonStyle.swipeUpHintForegroundStyle(app, device, orientation, theme, params),

        [if hasSwipeDown then (name + "SwipeDownHintForegroundStyle")]:
          buttonStyle.swipeDownHintForegroundStyle(app, device, orientation, theme, params),
      };
      local patch = utils.extractProperties(params, [
        name + "HintForegroundStyle",
        name + "SwipeUpHintForegroundStyle",
        name + "SwipeDownHintForegroundStyle",
      ]);
    if needHintStyle then if patch != {} then std.mergePatch(base, patch) else base else {};

    // 长按符号
    local hintSymbolsCount = if std.objectHas(params, "selectedIndex") || hasGridSymbols then std.range(0, actionsLen - 1) else [];
    local hintSymbolsForegroundLowerStyle = std.get(params, "hintSymbolsForegroundLowerStyle", []);

    // cskin 旧模式
    local mainHintSymbolsConfig = 
      local base = if actionsLen > 0 then {
        [name + "HintSymbolsStyle"]: {
          checkIfOverflowsParentHeight: checkOverflow,
          size: hintSymbolsSize,
          insets: hintSymbolsInsets,
          backgroundStyle: buttonStyle.hintSymbolsBackgroundStyleName,
          selectedBackgroundStyle: buttonStyle.hintSymbolsSelectedBackgroundStyleName,
          selectedIndex: params.selectedIndex,
          symbolStyles: [name + "HintSymbolsSubclassStyle" + (i + 1) for i in hintSymbolsCount],
        } 
      } else {};
    if std.objectHas(params, "hintSymbols") then std.mergePatch(base, {[name + "HintSymbolsStyle"]: params.hintSymbols}) else base;

    local hintSymbolsSubclassStyleConfig = {
      [name + "HintSymbolsSubclassStyle" + (i + 1)]: {
        local action = actions[i].action,
        [if hasGridSymbols && std.objectHas(params.gridSymbolRows, "backgroundStyle") then "backgroundStyle"]: params.gridSymbolRows.backgroundStyle,
        foregroundStyle: hintSymbolsForegroundLowerStyle + [name + "HintSymbolsForegroundStyle" + (i + 1)] + utils.extraSymbolBadgeStyle(action),
        action: action,
      }
      for i in hintSymbolsCount
    };

    // hskin 模式
    local mainHoldSymbolsConfig = 
      local base = if actionsLen > 0 then {
        [name + "HintSymbolsStyle"]: {
          insets: hintSymbolsInsets,
          backgroundStyle: buttonStyle.hintSymbolsBackgroundStyleName,
          selectedStyle: buttonStyle.hintSymbolsSelectedBackgroundStyleName,
          selectedIndex: params.selectedIndex,
          symbolWidth: params.symbolWidth,
          actions: [i.action for i in actions],
          foregroundStyle: [name + "HintSymbolsForegroundStyle" + (i + 1) for i in hintSymbolsCount],
        }
      } else {};
    if std.objectHas(params, "holdSymbols") then std.mergePatch(base, {[name + "HintSymbolsStyle"]: params.holdSymbols}) else base;

    // 符号前景样式（双app通用）
    local hintSymbolsForegroundStyleConfig =
      local base = {
        [name + "HintSymbolsForegroundStyle" + (i + 1)]:
          utils.newAutoStyle(
            hintSymbolsForegroundStyle
            + utils.getActionLabel(actions[i], style="label")
            + utils.getColor(actions[i], theme, "setForegroundColor", "setForegroundImage")
          , app),
        for i in hintSymbolsCount
      };
      local patch = utils.extractProperties(params, [name + "HintSymbolsForegroundStyle" + (i + 1) for i in hintSymbolsCount]);
    if patch != {} then std.mergePatch(base, patch) else base;

    // Grid 新模式，symbolRows格式化，复用旧模式样式
    local stylePrefix = name + "HintSymbolsSubclassStyle";
    local resolveGridCell(cell) =
      if cell == null || cell == "~" then null
      else
        local idx =
        if std.type(cell) == "number" then cell
        else if std.type(cell) == "string" then std.parseInt(cell)
        else null;
      if idx != null && idx >= 0 && idx < actionsLen then stylePrefix + (idx + 1) else null;

    local mainGridSymbolsConfig = 
      local base = if hasGridSymbols then
        local symbolStyleRows = [[resolveGridCell(cell) for cell in row] for row in params.gridSymbolRows.symbolRows];
        {
          [name + "HintSymbolsGridStyle"]: {
            symbolRows: symbolStyleRows,
            size: hintSymbolsSize,
            insets: hintSymbolsInsets,
            checkIfOverflowsParentHeight: checkOverflow,
            [if !std.objectHas(params.gridSymbolRows, "backgroundStyle") then "backgroundStyle"]: buttonStyle.hintSymbolsBackgroundStyleName,
            selectedBackgroundStyle: buttonStyle.hintSymbolsSelectedBackgroundStyleName,
          }
          + utils.extractProperties(params.gridSymbolRows, [
            "size", "insets", "backgroundStyle", "selectedBackgroundStyle",
            "spacing", "anchor", "offset", "selected",
            "moveStep", "moveThreshold", "checkIfOverflowsParentHeight",
          ])
        } else {};
    if std.objectHas(params, "hintSymbolsGrid") then std.mergePatch(base, {[name + "HintSymbolsGridStyle"]: params.hintSymbolsGrid}) else base;

    // 最终合并
    if isCskin then
      mainConfig + foregroundStyleConfig
      + mainHintConfig + hintForegroundStyleConfig
      + mainHintSymbolsConfig + hintSymbolsSubclassStyleConfig + hintSymbolsForegroundStyleConfig
      + mainGridSymbolsConfig
    else
      mainConfig + foregroundStyleConfig
      + mainHintConfig + hintForegroundStyleConfig
      + mainHoldSymbolsConfig + hintSymbolsForegroundStyleConfig
    ;

  {
    // 字母键构建
    newAlphabeticButton(name, params={}, needHintStyle=true, needUpperStyle=true, needSwipeStyle=true, needClickHintStyle=true, isUppercase=Imports.other.isUppercase):
      local hasBgStyle = std.objectHas(params, "setBackgroundColor");
      buildButton(
        name, params,
        needHintStyle, needUpperStyle, needSwipeStyle, needClickHintStyle,
        backgroundStyleName = if hasBgStyle then name + "BackgroundStyle" else "alphabeticButtonBackgroundStyle",
        foregroundStylePrimary = function(state)
          if state == "default" then buttonStyle.alphabeticButtonForegroundStyle(app, device, orientation, theme, params, isUppercase=isUppercase)
          else if state == "uppercase" then buttonStyle.uppercasedStateForegroundStyle(app, device, orientation, theme, params)
          else if state == "capslock" then buttonStyle.capsLockedStateForegroundStyle(app, device, orientation, theme, params)
          else if state == "swipeUp" then buttonStyle.newAlphabeticButtonUpForegroundStyle(app, device, orientation, theme, params)
          else if state == "swipeDown" then buttonStyle.newAlphabeticButtonDownForegroundStyle(app, device, orientation, theme, params)
          else [],
      ) + (if hasBgStyle then {
        [name + "BackgroundStyle"]: std.get(
          buttonStyle.newAlphabeticButtonBackgroundStyle(app, device, orientation, theme, params),
          "alphabeticButtonBackgroundStyle"
          {}
        )
      } else {}),

    // 功能键构建
    newSystemButton(name, params={}, needHintStyle=false, needUpperStyle=false, needSwipeStyle=false, needClickHintStyle=false) :
      local hasBgStyle = std.objectHas(params, "setBackgroundColor");
      buildButton(
        name, params,
        needHintStyle, needUpperStyle, needSwipeStyle, needClickHintStyle,
        backgroundStyleName = if hasBgStyle then name + "BackgroundStyle" else "systemButtonBackgroundStyle",
        foregroundStylePrimary = function(state)
          if state == "default" then buttonStyle.newSystemButtonForegroundStyle(app, device, orientation, theme, params)
          else if state == "uppercase" then buttonStyle.newSystemButtonForegroundStyle(app, device, orientation, theme, params, style="uppercasedLabel")
          else if state == "capslock" then buttonStyle.newSystemButtonForegroundStyle(app, device, orientation, theme, params, style="capsLockedLabel")
          else if state == "swipeUp" then buttonStyle.newAlphabeticButtonUpForegroundStyle(app, device, orientation, theme, params) + Imports.color("功能键前景", theme, app)
          else if state == "swipeDown" then buttonStyle.newAlphabeticButtonDownForegroundStyle(app, device, orientation, theme, params) + Imports.color("功能键前景", theme, app)
          else [],
      ) + (if hasBgStyle then {
        [name + "BackgroundStyle"]: std.get(
          buttonStyle.newSystemButtonBackgroundStyle(app, device, orientation, theme, params),
          "systemButtonBackgroundStyle",
          {}
        )
      } else {}),

    partialKeyboardBackgroundStyle:
      buttonStyle.newKeyboardBackgroundStyle(app, theme)
      + buttonStyle.newHintBackgroundStyle(app, device, orientation, theme)
      + buttonStyle.newHintSymbolsBackgroundStyle(app, device, orientation, theme)
      + buttonStyle.newHintSymbolsSelectedBackgroundStyle(app, device, orientation, theme)
      + buttonStyle.fullStyle(app, device, orientation, theme)
      + buttonStyle.halfStyle(app, device, orientation, theme)
      + buttonStyle.newAlphabeticButtonBackgroundStyle(app, device, orientation, theme)
      + buttonStyle.newSystemButtonBackgroundStyle(app, device, orientation, theme)

  };


// 集合视图按钮
local newCollectionButton = 
  local typeSchemas = { // 这里没区分app直接提取字段，有问题再优化
    symbols: ["size", "insets", "backgroundStyle", "cellStyle", "dataSource", "displaySeparatorLine", "separatorLineColor", "maximumRow"],
    classifiedSymbols: ["size", "insets", "backgroundStyle", "cellStyle", "dataSource", "maximumRow"],
    subClassifiedSymbols: ["size", "insets", "backgroundStyle", "cellStyle", "displaySeparatorLine", "separatorLineColor", "maximumRow", "maximumColumn"],
    horizontalSymbols: ["size", "insets", "backgroundStyle", "cellStyle", "dataSource", "maxColumns", "contentRightToLeft"],
    horizontalCandidates: ["size", "insets", "backgroundStyle", "candidateStyle", "maxColumns", "interCellSpacing"],
    verticalCandidates: ["size", "insets", "backgroundStyle", "candidateStyle", "maxRows", "maxColumns", "separatorColor"],
    numericSymbols: ["size", "insets", "backgroundStyle", "cellStyle", "displaySeparatorLine", "separatorLineColor"],
    categorySymbols: ["size", "insets", "backgroundStyle", "cellStyle", "displaySeparatorLine", "separatorLineColor"],
    t9Symbols: ["size", "insets", "backgroundStyle", "cellStyle", "displaySeparatorLine", "separatorLineColor", "maximumRow"],
    t9HorizontalSymbols: ["size", "insets", "backgroundStyle", "cellStyle", "displaySeparatorLine", "separatorLineColor", "maxColumns"],
    pinyin: ["size", "insets", "backgroundStyle", "cellStyle", "dataSource"],
  };

  local supportedTypes = {
    cskin: { 
      symbols: true, classifiedSymbols: true, subClassifiedSymbols: true, horizontalSymbols: true, 
      numericSymbols: true, categorySymbols: true, t9Symbols: true, t9HorizontalSymbols: true,
      horizontalCandidates: true, verticalCandidates: true, 
    },
    hskin: { 
      symbols: true, classifiedSymbols: true, subClassifiedSymbols: true, pinyin: true 
    },
  };
  local typeIfVal = {
    hskin: {
      t9Symbols: "pinyin",
      numericSymbols: "symbols",
    },
  };
  function(app, theme, type, name, params, needCellStyle=false)
    local realType = std.get(std.get(typeIfVal, app, {}), type, type);
    assert std.objectHas(supportedTypes[app], realType) || error("Error: " + type + " is not supported by " + app);
    local allowedFields = typeSchemas[realType];
    local filteredParams = utils.extractProperties(params, allowedFields);
    local hasCellStyle = std.member(allowedFields, "cellStyle");
    {
      [name]: filteredParams + { type: realType } 
    }
    + 
    (if needCellStyle && hasCellStyle then 
      local cellStyleName = std.get(filteredParams, "cellStyle", null);
    {
      [cellStyleName]: {
        backgroundStyle: cellStyleName + "BG",
        foregroundStyle: cellStyleName + "FG",
      },
      [cellStyleName + "BG"]: utils.newAutoStyle({
        cornerRadius: 7,
        insets: { top: 3, left: 3, bottom: 3, right: 3 },
        } + Imports.color("长按选中背景", theme, app), app
      ),
      [cellStyleName + "FG"]: utils.newAutoStyle({
        fontSize: 16,
        badgeFontSize: Imports.font("全半角标前景字体大小"),
        } 
        + Imports.color("长按前景", theme, app)
        + (if realType=="subClassifiedSymbols" then
        {
          badgeNormalColor: Imports.color("全半角标前景", theme, app).normalColor,
          badgeHighlightColor: Imports.color("全半角标前景", theme, app).highlightColor,
        } else {})
        , app
      )
    } else {});
    


{
  createButtons: createButtons,
  newCollectionButton: newCollectionButton
  
}