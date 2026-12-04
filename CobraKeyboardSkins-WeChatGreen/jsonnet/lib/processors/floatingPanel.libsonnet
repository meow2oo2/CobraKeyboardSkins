// lib/processors/floatingPanel.libsonnet
local Imports = import "../imports.libsonnet";
local utils = import "../utils.libsonnet";


function(app, device, orientation, theme, params=[], row= 2, col= 4, landMaxCols =null, layoutMode="case2", needIconStyle=true)

  local P = std.length(params);
  local total = row * col;

  local rowInfo = if P <= total then [
    local s = (r - 1) * col;
    local sz = std.max(0, std.min(col, P - s));
    { start: s, size: sz }
    for r in std.range(1, row)
  ]
  else // 超出total再分配 
    local extra = P - total;
    local q = std.floor(extra / row);
    local rem = extra % row;
  [
    local priorFull = std.min(rem, r - 1);
    local priorBase = (r - 1) - priorFull;
    local startIdx = priorFull * (col + q + 1) + priorBase * (col + q);
    local sz = col + q + (if r <= rem then 1 else 0);
    { start: startIdx, size: sz }
    for r in std.range(1, row)
  ];

  // 计算所有行中最多那一行的按键个数
  local actualMaxInRow = std.foldl(
    function(maxVal, rowItem) std.max(maxVal, rowItem.size),
    rowInfo,
    0
  );

  // 横屏 maxColumns 手动 + 自动 限制赋值
  local rCol = if landMaxCols != null && std.isNumber(landMaxCols)
    then std.max(1, landMaxCols) else std.min(7, actualMaxInRow);

  local isLandscape = orientation == "landscape";

  local floatConfig = { 
    floatTargetScale: 
      if app == "cskin" then
        if !isLandscape then { x: 1, y: 1 }
        else
          local ratio = rCol / 7;
          local xVal = std.min(1, std.floor(ratio * 100) / 100);
          { x: xVal, y: 1 }
      else
        if !isLandscape then
          { x: 0.75, y: 0.6 }
        else
          { x: 0.5, y: 0.8 },
    floatKeyboardAlpha: 1,
    floatKeyboardLockedState: false,
  };

  local layoutConfig = { 
    local floatLayoutCase1 = [
      {
        HStack: {
          subviews: [
            { Cell: "floatingButtonStyle" + ((r - 1) * col + c) }
            for c in std.range(1, col) if (r - 1) * col + (c - 1) < P
          ],
        },
      }
      for r in std.range(1, row) if (r - 1) * col < P
    ],
    local floatLayoutCase2 = [
      {
        HStack: {
          subviews: [
            { Cell: "horizontalSymbolsCollectionRow" + r}
          ],
        },
      }
      for r in std.range(1, row) 
    ],

    keyboardStyle: {
      insets: Imports.inner("浮动键盘区内距", app, device, orientation),
      backgroundStyle: "keyboardBackgroundStyle"
    },
    keyboardLayout: if app== "cskin" then 
        if layoutMode == "case1" then floatLayoutCase1 else floatLayoutCase2
      else floatLayoutCase1,
    keyboardBackgroundStyle: if app== "cskin" then {
      buttonStyleType: 'geometry',
      normalColor: "00000001",
    } else ({
      type: 'original',
      cornerRadius: 16,
      borderSize: 0.4
    } + utils.getColor({
      light: {
        normalColor: "e2e4e9dd",
        normalBorderColor: "22222255",
        // normalLowerEdgeColor: "00000055"
      },
      dark: {
        normalColor: "aaaaaadd",
        normalBorderColor: "FFFFFF1A",
        // normalLowerEdgeColor: "00000099"
      }
    }, theme)
    )
  } + ( if app== "cskin" then Imports.getHeight(device, orientation, heightType="onlyKeyboard") else {});

  local horizontalSymbolsCollectionStyle = 
    local collectionStyle = {
      ["horizontalSymbolsCollectionRow" + r]: {
        type: "horizontalSymbols",
        size: { width: "available" },
        maxColumns: if !isLandscape then col else rCol,
        contentRightToLeft: false, //if rowInfo[r - 1].size < count then true else false,
        insets: { left: 1, right: 1 },
        dataSource: "horizontalSymbolsDataSource" + r,
        animation: Imports.animation.getAnimKeys("scaleAnimation"),
        // backgroundStyle: "floatingButtonBackgroundStyle",
        // cellStyle: "collectionCellStyle" 
      } for r in std.range(1, row)
    };

    local staticStyles = {
      // collectionCellStyle: {
      //   backgroundStyle: "collectionCellBackgroundStyle",
      //   foregroundStyle: "collectionCellForegroundStyle"
      // },
      // collectionCellBackgroundStyle: {
      //   buttonStyleType: "geometry",
      //   normalColor: "312C2D01",
      //   highlightColor: "312C2D01",
      //   cornerRadius: 2,
      //   insets: { top: 3, left: 3, bottom: 3, right: 3 },
      // },
      // collectionCellForegroundStyle: {
      //   buttonStyleType: "text",
      //   normalColor: "000000",
      //   highlightColor: "312C2D",
      //   badgeNormalColor: 575757,
      //   badgeHighlightColor: 575757,
      // }
    };

    local dynamicDataSources = {
      ["horizontalSymbolsDataSource" + r]: [
        local idx = rowInfo[r - 1].start + i;
        {
          label: std.toString(idx + 1),
          action: params[idx].action,
          styleName: "floatingButtonStyle" + (idx + 1)
        }
        for i in std.range(0, rowInfo[r - 1].size - 1)
      ]
      for r in std.range(1, row) if rowInfo[r - 1].size > 0
    };

    collectionStyle + staticStyles + dynamicDataSources;

  local floatingSubclassStyle =
    local baseIconColor = Imports.color("浮动键盘图标前景", theme);
    local baseLabelColor = Imports.color("浮动键盘文字前景", theme);
    local textFontSize = Imports.font("浮动键盘按钮text前景字体大小", device, orientation);
    local textOffset = Imports.offset("浮动键盘按钮text前景偏移", app, device, orientation);
    local iconFontSize = Imports.font("浮动键盘按钮SF前景字体大小", device, orientation);
    local iconOffset = Imports.offset("浮动键盘按钮SF前景偏移", app, device, orientation);
    local animName = Imports.animation.cskinAnimationName;
    local empty = {};
    local realMode = layoutMode == "case1" || app == "hskin";
    local validP = if realMode then std.min(P, row * col) else P;
    std.foldl(
      function(acc, i)
        local item = params[i];
        local idx = i + 1;
        local labelStyleName = "floatingButtonLabelStyle" + idx;
        local iconStyleName = "floatingButtonIconStyle" + idx;

        local hasDynConfig = std.objectHas(item, "dynamicConfig") && std.isString(item.dynamicConfig);
        local hasDynStyle = std.objectHas(item, "dynamicStyle") && std.isString(item.dynamicStyle);

        local dynConfig = if hasDynConfig then
          std.get(Imports.dynamicStyle, item.dynamicConfig, empty)(app, [labelStyleName]) else empty;
        local dynStyle = if hasDynStyle then
          std.get(Imports.dynamicStyle, item.dynamicStyle, empty)(app, device, orientation, theme) else empty;
        local hasText = std.objectHas(dynStyle, "text");
        local dynText = if hasText then dynStyle else empty;

        local buttonStyle = {
          ["floatingButtonStyle" + idx]: {
            backgroundStyle: if std.objectHas(item, "bg") then item.bg else "floatingButtonBackgroundStyle",
            foregroundStyle: if needIconStyle then [iconStyleName, labelStyleName] else labelStyleName,
          } + dynConfig + (if realMode then {
            animation: animName,
            action: item.action,
          } else empty)
        };
        local textStyleFg = {
          [labelStyleName]: utils.newAutoStyle(
            baseLabelColor
            + { fontSize: textFontSize, center: textOffset }
            + utils.getActionLabel(item, style="label")
          , app)
        };
        local conditionalStyle = if hasDynStyle && !hasText then dynStyle
          else {
            [iconStyleName]: utils.newAutoStyle(
              baseIconColor
              + { fontSize: iconFontSize, center: iconOffset }
              + utils.getActionLabel(item, style="icon")
              + dynText // 与icon互斥
            , app)
        };
        local specifiedFG = {
          [labelStyleName]: utils.newAutoStyle(
            { 
              fontSize: Imports.font("字母键前景字体大小", device, orientation),
              center: Imports.offset("按键text前景偏移", app, device, orientation)
            }
            + Imports.color("字母按键前景", theme)
            + utils.getActionLabel(item, style="label")
          , app)
        };
        acc + (if needIconStyle then buttonStyle + textStyleFg + conditionalStyle else buttonStyle + specifiedFG ),
      std.range(0, validP - 1),
      empty
    );
    
  local buttonBackgroundStyle = {
    floatingButtonBackgroundStyle: utils.newAutoStyle(
      utils.getColor({
        light: {
          normalColor: "f5f6f7",
          highlightColor: "00103412",
        },
        dark: {
          normalColor: "3a4f4f",
          highlightColor: "ffffff19",
        }
      }, theme)
      + {
        cornerRadius: 16,
        insets: Imports.inner("浮动键盘按键背景内距", app, device, orientation),
      }, app)
  };


floatConfig
+ layoutConfig
+ (if app== "cskin" then horizontalSymbolsCollectionStyle else {})
+ floatingSubclassStyle
+ buttonBackgroundStyle
+ Imports.animation.getAnimMap(app)