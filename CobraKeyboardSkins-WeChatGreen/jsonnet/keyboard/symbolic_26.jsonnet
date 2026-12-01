// keyboard/symbolic_26.jsonnet

local Imports = import '../lib/imports.libsonnet'; 
local utils = import "../lib/utils.libsonnet";


function(app, device, orientation, theme, isLandscapeSplitScreenLayout=Imports.other.isLandscapeSplitScreenLayout)

local _ = utils.makeParamValidator(app, device, orientation, theme);

local layoutName = Imports.name.layoutName.symbolic_26; 
local buttonName = Imports.name.buttonName;
local params = Imports.action(app,layoutName);

local keyboard = Imports.keyboard.createButtons(app, device, orientation, theme);

local firstRowHintStyle = {hintStyle: Imports.getSize("hintStyleFirstRowSize", device, orientation)};
local hintSymbolsFirstRowSize = {hintSymbols: Imports.getSize("hintStyleFirstRowSize", device, orientation)};
local defaultSize = { size: { width: "available" }};

Imports.getHeight(device, orientation)
+( if isLandscapeSplitScreenLayout 
  then Imports.getLayout(device, orientation, "split_sym_26") else Imports.getLayout(device, orientation, "std_sym_26"))
+ Imports.preedit(app, device, orientation,  theme)
+ Imports.toolbar(app, device, orientation, theme, Imports.toolbarAction.list(app, "pinyin_26"))
+ Imports.animation.getAnimMap(app)
+ keyboard.partialKeyboardBackgroundStyle


// 1
+ keyboard.newAlphabeticButton(
  buttonName.qButton,
  params.qButton
  + defaultSize
  + firstRowHintStyle
  + hintSymbolsFirstRowSize,
  needSwipeStyle=false,
  isUppercase=false

)
+ keyboard.newAlphabeticButton(
  buttonName.wButton,
  params.wButton
  + defaultSize
  + firstRowHintStyle
  + hintSymbolsFirstRowSize,
  needSwipeStyle=false,
  isUppercase=false
)
+ keyboard.newAlphabeticButton(
  buttonName.eButton,
  params.eButton
  + defaultSize
  + firstRowHintStyle
  + hintSymbolsFirstRowSize,
  needSwipeStyle=false,
  isUppercase=false
)
+ keyboard.newAlphabeticButton(
  buttonName.rButton,
  params.rButton
  + defaultSize
  + firstRowHintStyle
  + hintSymbolsFirstRowSize,
  needSwipeStyle=false,
  isUppercase=false
)
+ keyboard.newAlphabeticButton(
  buttonName.tButton,
  params.tButton
  + defaultSize
  + firstRowHintStyle
  + hintSymbolsFirstRowSize,
  needSwipeStyle=false,
  isUppercase=false
)
+ keyboard.newAlphabeticButton(
  buttonName.yButton,
  params.yButton
  + defaultSize
  + firstRowHintStyle
  + hintSymbolsFirstRowSize,
  needSwipeStyle=false,
  isUppercase=false
)
+ keyboard.newAlphabeticButton(
  buttonName.uButton,
  params.uButton
  + defaultSize
  + firstRowHintStyle
  + hintSymbolsFirstRowSize,
  needSwipeStyle=false,
  isUppercase=false
)
+ keyboard.newAlphabeticButton(
  buttonName.iButton,
  params.iButton
  + defaultSize
  + firstRowHintStyle
  + hintSymbolsFirstRowSize,
  needSwipeStyle=false,
  isUppercase=false
)
+ keyboard.newAlphabeticButton(
  buttonName.oButton,
  params.oButton
  + defaultSize
  + firstRowHintStyle
  + hintSymbolsFirstRowSize,
  needSwipeStyle=false,
  isUppercase=false
)
+ keyboard.newAlphabeticButton(
  buttonName.pButton,
  params.pButton
  + defaultSize
  + firstRowHintStyle
  + hintSymbolsFirstRowSize,
  needSwipeStyle=false,
  isUppercase=false
)

// 2
+ keyboard.newAlphabeticButton(
  buttonName.aButton,
  params.aButton
  + defaultSize,
  needSwipeStyle=false,
  isUppercase=false
)
+ keyboard.newAlphabeticButton(
  buttonName.sButton,
  params.sButton
  + defaultSize,
  needSwipeStyle=false,
  isUppercase=false
)
+ keyboard.newAlphabeticButton(
  buttonName.dButton,
  params.dButton
  + defaultSize,
  needSwipeStyle=false,
  isUppercase=false
)
+ keyboard.newAlphabeticButton(
  buttonName.fButton,
  params.fButton
  + defaultSize,
  needSwipeStyle=false,
  isUppercase=false
)
+ keyboard.newAlphabeticButton(
  buttonName.gButton,
  params.gButton
  + defaultSize,
  needSwipeStyle=false,
  isUppercase=false
)
+ keyboard.newAlphabeticButton(
  buttonName.hButton,
  params.hButton
  + defaultSize,
  needSwipeStyle=false,
  isUppercase=false
)
+ keyboard.newAlphabeticButton(
  buttonName.jButton,
  params.jButton
  + defaultSize,
  needSwipeStyle=false,
  isUppercase=false
)
+ keyboard.newAlphabeticButton(
  buttonName.kButton,
  params.kButton
  + defaultSize,
  needSwipeStyle=false,
  isUppercase=false
)
+ keyboard.newAlphabeticButton(
  buttonName.lButton,
  params.lButton
  + defaultSize,
  needSwipeStyle=false,
  isUppercase=false
)

// 3
+ keyboard.newAlphabeticButton(
  buttonName.zButton,
  params.zButton
  + defaultSize,
  needSwipeStyle=false,
  isUppercase=false
)
+ keyboard.newAlphabeticButton(
  buttonName.xButton,
  params.xButton
  + defaultSize,
  needSwipeStyle=false,
  isUppercase=false
)
+ keyboard.newAlphabeticButton(
  buttonName.cButton,
  params.cButton
  + defaultSize,
  needSwipeStyle=false,
  isUppercase=false
)
+ keyboard.newAlphabeticButton(
  buttonName.vButton,
  params.vButton
  + defaultSize,
  needSwipeStyle=false,
  isUppercase=false
)
+ keyboard.newAlphabeticButton(
  buttonName.bButton,
  params.bButton
  + defaultSize,
  needSwipeStyle=false,
  isUppercase=false
)
+ keyboard.newAlphabeticButton(
  buttonName.nButton,
  params.nButton
  + defaultSize,
  needSwipeStyle=false,
  isUppercase=false
)
+ keyboard.newAlphabeticButton(
  buttonName.mButton,
  params.mButton
  + defaultSize,
  needSwipeStyle=false,
  isUppercase=false
)

// 4
+ keyboard.newSystemButton(
  buttonName.shiftButton,
  params.shiftButton
  + Imports.getSize("symbolic_26_shiftButton", device, orientation)
)
+ keyboard.newSystemButton(
  buttonName.backspaceButton,
  params.backspaceButton
  + Imports.getSize("symbolic_26_backspaceButton", device, orientation)
)
+ keyboard.newSystemButton(
  buttonName.ottButton,
  params.ottButton
  + Imports.getSize("symbolic_26_ottButton", device, orientation)
  + {
    setForegroundColor: Imports.color("蓝色键前景", theme),
    setBackgroundColor: Imports.color("蓝色键背景", theme),
  }
)
+ keyboard.newSystemButton(
  buttonName.fun_LButton,
  params.fun_LButton
  + Imports.getSize("funcButton", device, orientation)
)
+ keyboard.newAlphabeticButton(
  buttonName.toggle_LButton,
  params.toggle_LButton
  + Imports.getSize("funcButton", device, orientation)
  + {
    toggle_LButtonForegroundStyle: { fontSize: 16, center: {y: 0.5}}
  },
  needUpperStyle=false,
  needHintStyle= false
)
+ keyboard.newAlphabeticButton(
  buttonName.spaceButton,
  params.spaceButton
  + Imports.getSize("spaceButton", device, orientation),
  needUpperStyle=false,
  needHintStyle= false
  
)
+ keyboard.newAlphabeticButton(
  buttonName.toggle_RButton,
  params.toggle_RButton
  + Imports.getSize("symbolic_26_lastRowKey", device, orientation)
  + {
    toggle_RButtonForegroundStyle: { fontSize: 14 }
  },
  needUpperStyle=false,
  needHintStyle= false
)
+ keyboard.newSystemButton(
  buttonName.enterButton,
  params.enterButton
  + Imports.getSize("pinyin_26_enterButton", device, orientation)
  + Imports.dynamicStyle.enterButtonDynamicConfig(app)
)
+ Imports.dynamicStyle.enterButtonDynamicStyle(app, device, orientation, theme)