// keyboard/alphabetic_26.jsonnet

local Imports = import '../lib/imports.libsonnet'; 
local utils = import "../lib/utils.libsonnet";


function(app, device, orientation, theme, isLandscapeSplitScreenLayout=Imports.other.isLandscapeSplitScreenLayout)

local _ = utils.makeParamValidator(app, device, orientation, theme);

local layoutName = Imports.name.layoutName.alphabetic_26; 
local buttonName = Imports.name.buttonName;
local params = if Imports.name.rimeschemaName.alphabetic != null then Imports.action(app,layoutName)
               else  Imports.action(app,layoutName, "symbol");

local keyboard = Imports.keyboard.createButtons(app, device, orientation, theme);

local hintStyleFirstRowSize = {hintStyle: Imports.getSize("hintStyleFirstRowSize", device, orientation)};
local hintSymbolsFirstRowSize = {hintSymbols: Imports.getSize("hintSymbolsFirstRowSize", device, orientation)};

Imports.getHeight(device, orientation)
+( if isLandscapeSplitScreenLayout 
  then Imports.getLayout(device, orientation, "split_26key") else Imports.getLayout(device, orientation))
+ Imports.preedit(app, device, orientation,  theme)
+ Imports.toolbar(app, device, orientation, theme, Imports.toolbarAction.list(app, "pinyin_26"))
+ Imports.animation.getAnimMap(app)
+ keyboard.partialKeyboardBackgroundStyle
+ Imports.buttonStyle.rimeSchema("alphabetic")


// 1
+ keyboard.newAlphabeticButton(
  buttonName.qButton,
  params.qButton
  + hintStyleFirstRowSize
  + hintSymbolsFirstRowSize,
  needSwipeStyle=false,
  isUppercase=false

)
+ keyboard.newAlphabeticButton(
  buttonName.wButton,
  params.wButton
  + hintStyleFirstRowSize
  + hintSymbolsFirstRowSize,
  needSwipeStyle=false,
  isUppercase=false
)
+ keyboard.newAlphabeticButton(
  buttonName.eButton,
  params.eButton
  + hintStyleFirstRowSize
  + hintSymbolsFirstRowSize,
  needSwipeStyle=false,
  isUppercase=false
)
+ keyboard.newAlphabeticButton(
  buttonName.rButton,
  params.rButton
  + hintStyleFirstRowSize
  + hintSymbolsFirstRowSize,
  needSwipeStyle=false,
  isUppercase=false
)
+ keyboard.newAlphabeticButton(
  buttonName.tButton,
  params.tButton
  + Imports.getSize("tButton", device, orientation)
  + hintStyleFirstRowSize
  + hintSymbolsFirstRowSize,
  needSwipeStyle=false,
  isUppercase=false
)
+ keyboard.newAlphabeticButton(
  buttonName.yButton,
  params.yButton
  + Imports.getSize("yButton", device, orientation)
  + hintStyleFirstRowSize
  + hintSymbolsFirstRowSize,
  needSwipeStyle=false,
  isUppercase=false
)
+ keyboard.newAlphabeticButton(
  buttonName.uButton,
  params.uButton
  + hintStyleFirstRowSize,
  needSwipeStyle=false,
  isUppercase=false
)
+ keyboard.newAlphabeticButton(
  buttonName.iButton,
  params.iButton
  + hintStyleFirstRowSize
  + hintSymbolsFirstRowSize,
  needSwipeStyle=false,
  isUppercase=false
)
+ keyboard.newAlphabeticButton(
  buttonName.oButton,
  params.oButton
  + hintStyleFirstRowSize
  + hintSymbolsFirstRowSize,
  needSwipeStyle=false,
  isUppercase=false
)
+ keyboard.newAlphabeticButton(
  buttonName.pButton,
  params.pButton
  + hintStyleFirstRowSize
  + hintSymbolsFirstRowSize,
  needSwipeStyle=false,
  isUppercase=false
)

// 2
+ keyboard.newAlphabeticButton(
  buttonName.aButton,
  params.aButton 
  + Imports.getSize("aButton", device, orientation)
  + {
    aButtonSwipeDownHintForegroundStyle: { fontSize: 16 },
  },
  needSwipeStyle=false,
  isUppercase=false
)
+ keyboard.newAlphabeticButton(
  buttonName.sButton,
  params.sButton
  + {
    sButtonSwipeDownHintForegroundStyle: { fontSize: 16 },
  },
  needSwipeStyle=false,
  isUppercase=false
)
+ keyboard.newAlphabeticButton(
  buttonName.dButton,
  params.dButton,
  needSwipeStyle=false,
  isUppercase=false
)
+ keyboard.newAlphabeticButton(
  buttonName.fButton,
  params.fButton,
  needSwipeStyle=false,
  isUppercase=false
)
+ keyboard.newAlphabeticButton(
  buttonName.gButton,
  params.gButton,
  needSwipeStyle=false,
  isUppercase=false
)
+ keyboard.newAlphabeticButton(
  buttonName.hButton,
  params.hButton,
  needSwipeStyle=false,
  isUppercase=false
)
+ keyboard.newAlphabeticButton(
  buttonName.jButton,
  params.jButton,
  needSwipeStyle=false,
  isUppercase=false
)
+ keyboard.newAlphabeticButton(
  buttonName.kButton,
  params.kButton,
  needSwipeStyle=false,
  isUppercase=false
)
+ keyboard.newAlphabeticButton(
  buttonName.lButton,
  params.lButton
  +  Imports.getSize("lButton", device, orientation),
  needSwipeStyle=false,
  isUppercase=false
)

// 3
+ keyboard.newAlphabeticButton(
  buttonName.zButton,
  params.zButton
  + {
    zButtonSwipeDownHintForegroundStyle: { fontSize: 16 },
  },
  needSwipeStyle=false,
  isUppercase=false
)
+ keyboard.newAlphabeticButton(
  buttonName.xButton,
  params.xButton
  + {
    xButtonSwipeDownHintForegroundStyle: { fontSize: 16 },
  },
  needSwipeStyle=false,
  isUppercase=false
)
+ keyboard.newAlphabeticButton(
  buttonName.cButton,
  params.cButton
  + {
    cButtonSwipeDownHintForegroundStyle: { fontSize: 16 },
  },
  needSwipeStyle=false,
  isUppercase=false
)
+ keyboard.newAlphabeticButton(
  buttonName.vButton,
  params.vButton
  + {
    vButtonSwipeDownHintForegroundStyle: { fontSize: 16 },
  },
  needSwipeStyle=false,
  isUppercase=false
)
+ keyboard.newAlphabeticButton(
  buttonName.bButton,
  params.bButton,
  needSwipeStyle=false,
  isUppercase=false
)
+ keyboard.newAlphabeticButton(
  buttonName.nButton,
  params.nButton
  + {
    nButtonSwipeDownHintForegroundStyle: { fontSize: 16 }, 
  },
  needSwipeStyle=false,
  isUppercase=false
)
+ keyboard.newAlphabeticButton(
  buttonName.mButton,
  params.mButton
  + {
    mButtonSwipeDownHintForegroundStyle: { fontSize: 16 },
  },
  needSwipeStyle=false,
  isUppercase=false
)

// 4
+ keyboard.newSystemButton(
  buttonName.shiftButton,
  params.shiftButton
  +  Imports.getSize("pinyin_26_shiftButton", device, orientation)
  ,needUpperStyle=true
)
+ keyboard.newSystemButton(
  buttonName.backspaceButton,
  params.backspaceButton
  +  Imports.getSize("pinyin_26_backspaceButton", device, orientation)
)
+ keyboard.newSystemButton(
  buttonName.ottButton,
  params.ottButton
  +  Imports.getSize("pinyin_26_ottButton", device, orientation)
  + {
    ottButtonForegroundStyle: { fontSize: 16 }
  }
)
+ keyboard.newAlphabeticButton(
  buttonName.toggle_LButton,
  params.toggle_LButton
  +  Imports.getSize("pinyin_26_toggle_LButton", device, orientation)
  + {
    light: { normalColor: "000000", highlightColor: "000000" },
    dark: { normalColor: "feffff", highlightColor: "ffffff" },

    toggle_LButtonUpForegroundStyle: utils.getColor({
        light: { normalColor: "575757e6", highlightColor: "575757" },
        dark: { normalColor: "ffffff65", highlightColor: "ffffff65" }
    }, theme) + (if app == "cskin" then { center: {x: 0.5, y: 0.3}, fontSize: 14 } else { center: { x: 0.5}, fontSize: 14 })
  },
  needUpperStyle=false,
  needHintStyle= false
)
+ keyboard.newAlphabeticButton(
  buttonName.spaceButton,
  params.spaceButton
  +  Imports.getSize("pinyin_26_spaceButton", device, orientation),
  needUpperStyle=false,
  needHintStyle= false
)
+ keyboard.newAlphabeticButton(
  buttonName.toggle_RButton,
  params.toggle_RButton
  +  Imports.getSize("pinyin_26_toggle_RButton", device, orientation),
  needUpperStyle=false,
  needHintStyle= false
)
+ keyboard.newSystemButton(
  buttonName.enterButton,
  params.enterButton
  +  Imports.getSize("pinyin_26_enterButton", device, orientation)
  + Imports.dynamicStyle.enterButtonDynamicConfig(app)
)
+ Imports.dynamicStyle.enterButtonDynamicStyle(app, device, orientation, theme)