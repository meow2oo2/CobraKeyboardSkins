// keyboard/pinyin_26.jsonnet

local Imports = import '../lib/imports.libsonnet'; 
local utils = import "../lib/utils.libsonnet";


function(app, device, orientation, theme, isLandscapeSplitScreenLayout=Imports.other.isLandscapeSplitScreenLayout)

local _ = utils.makeParamValidator(app, device, orientation, theme);

local layoutName = Imports.name.layoutName.pinyin_26; 
local name = Imports.name.buttonName;
local params = Imports.action(app,layoutName);

local keyboard = Imports.keyboard.createButtons(app, device, orientation, theme);

local hintStyleFirstRowSize = {hintStyle: Imports.getSize("hintStyleFirstRowSize", device, orientation)};
local hintSymbolsFirstRowSize = {hintSymbols: Imports.getSize("hintSymbolsFirstRowSize", device, orientation)};

local needEmojisButtonOfPinyinKeyboard = Imports.other.needEmojisButtonOfPinyinKeyboard;

Imports.getHeight(device, orientation)
+( if isLandscapeSplitScreenLayout 
  then Imports.getLayout(device, orientation, "split_26key") else Imports.getLayout(device, orientation))
+ Imports.preedit(app, device, orientation,  theme)
+ Imports.toolbar(app, device, orientation, theme, Imports.toolbarAction.list(app, "pinyin_26"))
+ Imports.animation.getAnimMap(app)
+ keyboard.partialKeyboardBackgroundStyle
+ Imports.buttonStyle.rimeSchema(layoutName)


// 1
+ keyboard.newAlphabeticButton(
  name.qButton,
  params.qButton
  + hintStyleFirstRowSize
  + hintSymbolsFirstRowSize
)
+ keyboard.newAlphabeticButton(
  name.wButton,
  params.wButton
  + hintStyleFirstRowSize
  + hintSymbolsFirstRowSize
)
+ keyboard.newAlphabeticButton(
  name.eButton,
  params.eButton
  + hintStyleFirstRowSize
  + hintSymbolsFirstRowSize
)
+ keyboard.newAlphabeticButton(
  name.rButton,
  params.rButton
  + hintStyleFirstRowSize
  + hintSymbolsFirstRowSize
)
+ keyboard.newAlphabeticButton(
  name.tButton,
  params.tButton
  + Imports.getSize("tButton", device, orientation)
  + hintStyleFirstRowSize
  + hintSymbolsFirstRowSize
)
+ keyboard.newAlphabeticButton(
  name.yButton,
  params.yButton
  + Imports.getSize("yButton", device, orientation)
  + hintStyleFirstRowSize
  + hintSymbolsFirstRowSize
)
+ keyboard.newAlphabeticButton(
  name.uButton,
  params.uButton
  + hintStyleFirstRowSize
  + hintSymbolsFirstRowSize
)
+ keyboard.newAlphabeticButton(
  name.iButton,
  params.iButton
  + hintStyleFirstRowSize
  + hintSymbolsFirstRowSize
)
+ keyboard.newAlphabeticButton(
  name.oButton,
  params.oButton
  + hintStyleFirstRowSize
  + hintSymbolsFirstRowSize
)
+ keyboard.newAlphabeticButton(
  name.pButton,
  params.pButton
  + hintStyleFirstRowSize
  + hintSymbolsFirstRowSize
)

// 2
+ keyboard.newAlphabeticButton(
  name.aButton,
  params.aButton 
  + Imports.getSize("aButton", device, orientation)
  + {
    aButtonSwipeDownHintForegroundStyle: { fontSize: 16 },
  }
)
+ keyboard.newAlphabeticButton(
  name.sButton,
  params.sButton
  + {
    sButtonSwipeDownHintForegroundStyle: { fontSize: 16 },
  }
)
+ keyboard.newAlphabeticButton(
  name.dButton,
  params.dButton
)
+ keyboard.newAlphabeticButton(
  name.fButton,
  params.fButton
)
+ keyboard.newAlphabeticButton(
  name.gButton,
  params.gButton
)
+ keyboard.newAlphabeticButton(
  name.hButton,
  params.hButton
)
+ keyboard.newAlphabeticButton(
  name.jButton,
  params.jButton
)
+ keyboard.newAlphabeticButton(
  name.kButton,
  params.kButton
)
+ keyboard.newAlphabeticButton(
  name.lButton,
  params.lButton
  + Imports.getSize("lButton", device, orientation)
)

// 3
+ keyboard.newAlphabeticButton(
  name.zButton,
  params.zButton
  + {
    zButtonSwipeDownHintForegroundStyle: { fontSize: 16 },
  }
)
+ keyboard.newAlphabeticButton(
  name.xButton,
  params.xButton
  + {
    xButtonSwipeDownHintForegroundStyle: { fontSize: 16 },
  }
)
+ keyboard.newAlphabeticButton(
  name.cButton,
  params.cButton
  + {
    cButtonSwipeDownHintForegroundStyle: { fontSize: 16 },
  }
)
+ keyboard.newAlphabeticButton(
  name.vButton,
  params.vButton
  + {
    vButtonSwipeDownHintForegroundStyle: { fontSize: 16 },
  }
)
+ keyboard.newAlphabeticButton(
  name.bButton,
  params.bButton
)
+ keyboard.newAlphabeticButton(
  name.nButton,
  params.nButton
  + {
    nButtonSwipeDownHintForegroundStyle: { fontSize: 16 },
  }
)
+ keyboard.newAlphabeticButton(
  name.mButton,
  params.mButton
  + {
    mButtonSwipeDownHintForegroundStyle: { fontSize: 16 },
  }
)

// 4
+ keyboard.newSystemButton(
  name.shiftButton,
  params.shiftButton
  + Imports.getSize("pinyin_26_shiftButton", device, orientation)
  ,needUpperStyle=true
)
+ keyboard.newSystemButton(
  name.backspaceButton,
  params.backspaceButton
  + Imports.getSize("pinyin_26_backspaceButton", device, orientation) 
)
+ keyboard.newSystemButton(
  name.ottButton,
  params.ottButton
  + (if needEmojisButtonOfPinyinKeyboard then 
      { size: { width: { percentage: "0.15" } } }
    else Imports.getSize("pinyin_26_ottButton", device, orientation)
  )
  + {
    ottButtonForegroundStyle: { fontSize: 16 }
  }
)

+ (if needEmojisButtonOfPinyinKeyboard then keyboard.newSystemButton(
  "emojisButton",
  {
    local getInput(c, h) = if app=="hskin" then h else c,
    local isPinyint9 = Imports.pinyinKeyboardType == "pinyin_t9",
    action: getInput(
      (
        if isPinyint9 then { keyboardType: Imports.name.keyboardName.emojis_classic}
        else {keyboardType: Imports.name.keyboardName.emojis}
      ),
      {keyboardType: Imports.name.keyboardName.emojis_classic}
    ),
    label: { systemImageName: "smiley", highlightSystemImageName: 'smiley.fill' }
  }
) else {})

+ keyboard.newAlphabeticButton(
  name.toggle_LButton,
  params.toggle_LButton 
  + Imports.getSize("pinyin_26_toggle_LButton", device, orientation)
  + {
    toggle_LButtonForegroundStyle: 
      if app == "cskin" then { center: {x: 0.5}} else { center: { x: 0.5, y: 0.78} },
    toggle_LButtonUpForegroundStyle: utils.getColor({
      light: { normalColor: "575757e6", highlightColor: "575757" },
      dark: { normalColor: "ffffff65", highlightColor: "ffffff65" }
    }, theme) + (if app == "cskin" then { center: {x: 0.5, y: 0.3}, fontSize: 14 } else { center: { x: 0.5}, fontSize: 14 })
  },
  needUpperStyle=false,
  needHintStyle= false
)

+ keyboard.newAlphabeticButton(
  name.spaceButton,
  params.spaceButton
  + Imports.getSize("pinyin_26_spaceButton", device, orientation),
  needUpperStyle=false,
  needHintStyle= false
  
)
+ keyboard.newAlphabeticButton(
  name.toggle_RButton,
  params.toggle_RButton
  + Imports.getSize("pinyin_26_toggle_RButton", device, orientation),
  needUpperStyle=false,
  needHintStyle= false
)
+ keyboard.newSystemButton(
  name.enterButton,
  params.enterButton
  + Imports.getSize("pinyin_26_enterButton", device, orientation)
  + Imports.dynamicStyle.enterButtonDynamicConfig(app)
)
+ Imports.dynamicStyle.enterButtonDynamicStyle(app, device, orientation, theme)