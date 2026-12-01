// keyboard/symbolic_classic.libsonnet


local Imports = import '../lib/imports.libsonnet'; 
local utils = import "../lib/utils.libsonnet";


function(app, device, orientation, theme)

local _ = utils.makeParamValidator(app, device, orientation, theme);

local getInput(c, h) = if app=="hskin" then h else c;

local name = Imports.name.buttonName;
local keyboard = Imports.keyboard.createButtons(app, device, orientation, theme);

local isLandscape = orientation == "landscape";

local colSize = if !isLandscape then {size: {width: { percentage: 0.172 }}} 
                else {size: {width: { percentage: 0.124 }}} ;
local comSize = if !isLandscape then {size: {width: { percentage: 0.207 }}} 
                else {size: {width: { percentage: 0.146 }}} ;        

local params = {
  returnButton: {
    action: "returnPrimaryKeyboard", 
    label: { systemImageName: "arrow.left" }
  },
  pageUpButton: {
    action: getInput({ shortcut: "#subCollectionPageUp" }, "pageUp"),
    repeatAction: "backspace",
    label: { systemImageName: "chevron.up" }
  },
  pageDownButton: {
    action: getInput({ shortcut: "#subCollectionPageDown" }, "pageDown"),
    label: { systemImageName: "chevron.down" }
  },
  lockButton: {
    action: "symbolicKeyboardLockStateToggle",
  },
  spaceButton: {
    action: "space",
    label: { text: "空格" }
  },
  backspaceButton: Imports.action(app, "pinyin_t9").backspaceButton,
  enterButton: Imports.action(app, "pinyin_t9").enterButton,
};

Imports.getHeight(device, orientation, "notToolbar")
+ Imports.preedit(app, device, orientation,  theme)
+ Imports.animation.getAnimMap(app)

+ Imports.buttonStyle.newKeyboardBackgroundStyle(app, theme)
+ Imports.buttonStyle.newAlphabeticButtonBackgroundStyle(app, device, orientation, theme)
+ Imports.buttonStyle.newSystemButtonBackgroundStyle(app, device, orientation, theme)


+ keyboard.newSystemButton(
  "returnButton",
  params.returnButton
  + colSize
)

+ keyboard.newSystemButton(
  "pageUpButton",
  params.pageUpButton
  + comSize
)

+ keyboard.newSystemButton(
  "pageDownButton",
  params.pageDownButton
  + comSize
)

+ keyboard.newSystemButton(
  "lockButton",
  params.lockButton
  + comSize
  + Imports.dynamicStyle.symbolicLockStateDynamicConfig(app)
)
+ Imports.dynamicStyle.symbolicLockStateDynamicStyle(app, device, orientation, theme)

+ keyboard.newSystemButton(
  "backspaceButton",
  params.backspaceButton
  + comSize
)

+ (
if !isLandscape then {
  keyboardLayout: [
    {
      HStack: {
        style: "HStackStyle",
        subviews: [
          { Cell: name.classSymButton },
          { Cell: name.subClassSymButton },
        ],
      },
    },
    {
      HStack: {
        subviews: [
          { Cell: name.returnButton },
          { Cell: name.pageUpButton },
          { Cell: name.pageDownButton },
          { Cell: name.lockButton },
          { Cell: name.backspaceButton },
        ],
      },
    },
  ],
  HStackStyle: {size: {height: "4/5"}},
}
else
{
  keyboardLayout: [
    {
      HStack: {
        style: "HStackStyle",
        subviews: [
          { Cell: name.classSymButton },
          { Cell: name.subClassSymButton },
        ],
      },
    },
    {
      HStack: {
        subviews: [
          { Cell: name.returnButton },
          { Cell: name.pageUpButton },
          { Cell: name.pageDownButton },
          { Cell: name.lockButton },
          { Cell: name.backspaceButton },
          { Cell: "spaceButton"},
          { Cell: "enterButton" },
        ],
      },
    },
  ],
  HStackStyle: {size: {height: "4/5"}},
}

+ keyboard.newSystemButton(
  name.spaceButton,
  params.spaceButton
  + comSize
)

+ keyboard.newSystemButton(
  name.enterButton,
  params.enterButton
  + comSize
  + Imports.dynamicStyle.enterButtonDynamicConfig(app)
)
+ Imports.dynamicStyle.enterButtonDynamicStyle(app, device, orientation, theme)
)

+ {
  keyboardStyle: {
    backgroundStyle: "keyboardBackgroundStyle"
  }
}

+ Imports.keyboard.newCollectionButton(
    app, theme, "classifiedSymbols",
    name.classSymButton,
    {
      insets: Imports.inner("键盘按键背景内距", app, device, orientation),
      backgroundStyle: 'systemButtonBackgroundStyle',
      dataSource: "category",
      cellStyle: "collectionLeftCellStyle"
    } + colSize,
    needCellStyle=true
  )

+ Imports.keyboard.newCollectionButton(
    app, theme, "subClassifiedSymbols",
    name.subClassSymButton,
    {
      insets: Imports.inner("键盘按键背景内距", app, device, orientation),
      backgroundStyle: 'alphabeticButtonBackgroundStyle',
      cellStyle: "collectionRightCellStyle"
    },
    needCellStyle=true
  )

+ if app=="hskin" then 
  {dataSource: Imports.dataSource.symbolicDataSource}
  else  Imports.dataSource.symbolicDataSource

