// keyboard/numeric_classic.libsonnet


local Imports = import '../lib/imports.libsonnet'; 
local utils = import "../lib/utils.libsonnet";


function(app, device, orientation, theme)

local _ = utils.makeParamValidator(app, device, orientation, theme);

local getInput(c, h) = if app=="hskin" then h else c;

local isPinyint9 = Imports.pinyinKeyboardType == "pinyin_t9"; // 控制返回按钮位置

local name = Imports.name.buttonName;

local base = {
  oneButton: {action: {character: "1"}},
  twoButton: {action: {character: "2"}},
  threeButton: {action: {character: "3"}},
  fourButton: {action: {character: "4"}},
  fiveButton: {action: {character: "5"}},
  sixButton: {action: {character: "6"}},
  sevenButton: {action: {character: "7"}},
  eightButton: {action: {character: "8"}},
  nineButton: {action: {character: "9"}},
  [name.backspaceButton]: Imports.action(app, "pinyin_t9").backspaceButton,
  [name.fun_RButton]: {
    action: getInput(
      (
        if isPinyint9 then { keyboardType: Imports.name.keyboardName.emojis_classic}
        else {keyboardType: Imports.name.keyboardName.emojis}
      ),
      {keyboardType: Imports.name.keyboardName.emojis_classic}
    ),
    label: { systemImageName: "smiley", highlightSystemImageName: 'smiley.fill' }
  },
  [name.toggle_RButton]: {
    action: {character: "."},
  },
  [name.enterButton]: Imports.action(app, "pinyin_t9").enterButton,
  [name.ottButton]: {
    action: {keyboardType: Imports.name.auxKeyboard("symbolic") },
    label: { text: "符号", fontSize: 16 },
    swipeUpAction: getInput({ keyboardType: "symbolic" }, {keyboardType: "symbolic_classic"}),
    swipeDownAction: getInput({ keyboardType: "emojis" }, {keyboardType: "emojis_classic"}),
    swipeUpHintLabel: { text: "符号" },
    swipeDownHintLabel: { text: "表情" },
  },
  returnButton: { // 九键
    action: "returnPrimaryKeyboard",
    label: { text: "返回", fontSize: 16  }
  },
  backButton: { // 绿箭头
    action: "returnPrimaryKeyboard",
    label: { systemImageName: "arrow.left" }
  },
  zeroButton: {
    action: {character: "0"},
  },
  [name.spaceButton]: {
    action: "space",
    label: { text: "空格" } 
  },
};

local params = if isPinyint9 && Imports.name.rimeschemaName.numeric_classic != null then utils.getProcessedActionData(base, "raw")
               else utils.getProcessedActionData(base, "symbol");

local keyboard = Imports.keyboard.createButtons(app, device, orientation, theme);
local size = Imports.getSize("t9Key", device, orientation);

Imports.getHeight(device, orientation)
+ Imports.preedit(app, device, orientation,  theme)
+ Imports.toolbar(app, device, orientation, theme, Imports.toolbarAction.list(app, "pinyin_26"))
+ Imports.animation.getAnimMap(app)
+ Imports.buttonStyle.rimeSchema("numeric_classic")

+ Imports.buttonStyle.newKeyboardBackgroundStyle(app, theme)
+ Imports.buttonStyle.newAlphabeticButtonBackgroundStyle(app, device, orientation, theme)
+ Imports.buttonStyle.newSystemButtonBackgroundStyle(app, device, orientation, theme)


+ keyboard.newAlphabeticButton(
  name.oneButton,
  params.oneButton
  +size,
  needHintStyle=false, 
  needUpperStyle=false, 
  isUppercase=false
)

+ keyboard.newAlphabeticButton(
  name.twoButton,
  params.twoButton
  +size,
  needHintStyle=false, 
  needUpperStyle=false, 
  isUppercase=false
)

+ keyboard.newAlphabeticButton(
  name.threeButton,
  params.threeButton
  +size,
  needHintStyle=false, 
  needUpperStyle=false, 
  isUppercase=false
)

+ keyboard.newAlphabeticButton(
  name.fourButton,
  params.fourButton
  +size,
  needHintStyle=false, 
  needUpperStyle=false, 
  isUppercase=false
)

+ keyboard.newAlphabeticButton(
  name.fiveButton,
  params.fiveButton
  +size,
  needHintStyle=false, 
  needUpperStyle=false, 
  isUppercase=false
)

+ keyboard.newAlphabeticButton(
  name.sixButton,
  params.sixButton
  +size,
  needHintStyle=false, 
  needUpperStyle=false, 
  isUppercase=false
)

+ keyboard.newAlphabeticButton(
  name.sevenButton,
  params.sevenButton
  +size,
  needHintStyle=false, 
  needUpperStyle=false, 
  isUppercase=false
)

+ keyboard.newAlphabeticButton(
  name.eightButton,
  params.eightButton
  +size,
  needHintStyle=false, 
  needUpperStyle=false, 
  isUppercase=false
)

+ keyboard.newAlphabeticButton(
  name.nineButton,
  params.nineButton
  +size,
  needHintStyle=false, 
  needUpperStyle=false, 
  isUppercase=false
)
+ keyboard.newAlphabeticButton(
  "zeroButton",
  params.zeroButton
  +size,
  needHintStyle=false, 
  needUpperStyle=false, 
  isUppercase=false
)

+ keyboard.newAlphabeticButton(
  name.toggle_RButton,
  params.toggle_RButton
  +size,
  needUpperStyle=false,
  needHintStyle= false, 
  isUppercase=false
)

+ (
if isPinyint9 then
  keyboard.newAlphabeticButton(
    "returnButton",
    params.returnButton
    +size
    + {
      returnButtonForegroundStyle: { fontSize: 16 }
    },
    needUpperStyle=false,
    needHintStyle= false, 
    isUppercase=false
  )
  +
  keyboard.newSystemButton(
    name.ottButton,
    params.ottButton
    + {size: {height: { percentage: 0.25 }}}
  )
else 
  keyboard.newAlphabeticButton(
    name.ottButton,
    params.ottButton
    +size
    + {
      ottButtonForegroundStyle: { fontSize: 16 }
    },
    needUpperStyle=false,
    needHintStyle= false, 
    isUppercase=false
  )
  +
  keyboard.newSystemButton(
    "backButton",
    params.backButton
    + {
      size: {height: { percentage: 0.25 }},
      setForegroundColor: Imports.color("蓝色键前景", theme),
      setBackgroundColor: Imports.color("蓝色键背景", theme){
        insets: { top: 3, bottom: 3, left: 3, right: 3 }
      },
    }
  )
)

+ keyboard.newSystemButton(
  name.spaceButton,
  params.spaceButton
  + {size: {height: { percentage: 0.25 }}}
)

+ keyboard.newSystemButton(
  name.backspaceButton,
  params.backspaceButton
  + {size: {height: { percentage: 0.25 }}}
)

+ keyboard.newSystemButton(
  name.fun_RButton,
  params.fun_RButton
  + {size: {height: { percentage: 0.25 }}}
)

+ keyboard.newSystemButton(
  name.enterButton,
  params.enterButton
  + {size: {height: { percentage: 0.25 }}}
  + Imports.dynamicStyle.enterButtonDynamicConfig(app)
)

+ Imports.dynamicStyle.enterButtonDynamicStyle(app, device, orientation, theme)

+ Imports.keyboard.newCollectionButton(
  app, theme, "numericSymbols",
  name.t9SymButton,
  {
    insets: Imports.inner("键盘按键背景内距", app, device, orientation),
    backgroundStyle: 'systemButtonBackgroundStyle',
    dataSource: "numericSymbolsDataSource",
    cellStyle: "t9SymbolsCollectionCellStyle"
  },
  needCellStyle=true
)

+ {
  alphabeticButtonBackgroundStyle +: {
    insets: { top: 3, bottom: 3, left: 3, right: 3 }
  },
  systemButtonBackgroundStyle +: {
    insets: { top: 3, bottom: 3, left: 3, right: 3 }
  },
  blueButtonBackgroundStyle +: {
    insets: { top: 3, bottom: 3, left: 3, right: 3 }
  } 
}

+

local layout = {
  portrait: {
    keyboardLayout: [
      {
        VStack: {
          style: "narrowVStackStyle",
          subviews: [
            {
              Cell: name.t9SymButton,
            },
            {
              Cell: if isPinyint9 then name.ottButton else "backButton",
            },
          ],
        },
      },
      {
        VStack: {
          subviews: [
            {
              HStack: {
                subviews: [
                  {
                    Cell: name.oneButton,
                  },
                  {
                    Cell: name.twoButton,
                  },
                  {
                    Cell: name.threeButton,
                  },
                ],
              },
            },
            {
              HStack: {
                subviews: [
                  {
                    Cell: name.fourButton,
                  },
                  {
                    Cell: name.fiveButton,
                  },
                  {
                    Cell: name.sixButton,
                  },
                ],
              },
            },
            {
              HStack: {
                subviews: [
                  {
                    Cell: name.sevenButton,
                  },
                  {
                    Cell: name.eightButton,
                  },
                  {
                    Cell: name.nineButton,
                  },
                ],
              },
            },
            {
              HStack: {
                subviews: [
                  {
                    Cell: if isPinyint9 then name.returnButton else name.ottButton,
                  },
                  {
                    Cell: name.zeroButton,
                  },
                  {
                    Cell: name.toggle_RButton,
                  },
                ],
              },
            },
          ],
        },
      },
      {
        VStack: {
          style: "narrowVStackStyle",
          subviews: [
            {
              Cell: name.backspaceButton,
            },
            {
              Cell: name.spaceButton,
            },
            {
              Cell: name.fun_RButton,
            },
            {
              Cell: name.enterButton,
            },
          ],
        },
      },
    ],
    narrowVStackStyle: {size: {width: { percentage: 0.18 }}},
  },
  floating: self.portrait,
  landscape: {
    keyboardLayout: [
      {
        VStack: {
          style: "halfVStackStyle",
          subviews: [
            {
              VStack: {
                style: "narrowVStackStylex",
                subviews: [
                  {
                    Cell: name.classSymButton,
                  },
                ],
              },
            },
            {
              VStack: {
                subviews: [
                  {
                    Cell: name.verticalCandidatesButton,
                  },
                ],
              },
            },
          ],
        },
      },
      {
        VStack: {
          // style: "halfVStackStyle",
          subviews: [
            {
              VStack: {
                style: "narrowVStackStyle",
                subviews: [
                  {
                    Cell: name.t9SymButton,
                  },
                  {
                    Cell: if isPinyint9 then name.ottButton else "backButton",
                  },
                ],
              },
            },
            {
              VStack: {
                subviews: [
                  {
                    HStack: {
                      subviews: [
                        {
                          Cell: name.oneButton,
                        },
                        {
                          Cell: name.twoButton,
                        },
                        {
                          Cell: name.threeButton,
                        },
                      ],
                    },
                  },
                  {
                    HStack: {
                      subviews: [
                        {
                          Cell: name.fourButton,
                        },
                        {
                          Cell: name.fiveButton,
                        },
                        {
                          Cell: name.sixButton,
                        },
                      ],
                    },
                  },
                  {
                    HStack: {
                      subviews: [
                        {
                          Cell: name.sevenButton,
                        },
                        {
                          Cell: name.eightButton,
                        },
                        {
                          Cell: name.nineButton,
                        },
                      ],
                    },
                  },
                  {
                    HStack: {
                      subviews: [
                        {
                          Cell: if isPinyint9 then name.returnButton else name.ottButton,
                        },
                        {
                          Cell: name.zeroButton,
                        },
                        {
                          Cell: name.toggle_RButton,
                        },
                      ],
                    },
                  },
                ],
              },
            },
            {
              VStack: {
                style: "narrowVStackStyle",
                subviews: [
                  {
                    Cell: name.backspaceButton,
                  },
                  {
                    Cell: name.spaceButton,
                  },
                  {
                    Cell: name.fun_RButton,
                  },
                  {
                    Cell: name.enterButton,
                  },
                ],
              },
            },
          ],
        },
      },
    ],
    halfVStackStyle: {size: {width: { percentage: 0.45 }}},
    narrowVStackStyle: {size: {width: { percentage: 0.17 }}},
    narrowVStackStylex: {size: {width: { percentage: 0.18 }}},

  }
};
layout[orientation]
+ {
  keyboardStyle: {
    backgroundStyle: "keyboardBackgroundStyle"
  }
}

+ (
  if app=="hskin" && orientation != "landscape" then {
      dataSource: {numericSymbolsDataSource: Imports.dataSource.numericSymbols}
  } else {}
)

+ (
if orientation == "landscape" then 
  Imports.keyboard.newCollectionButton(
    app, theme, "classifiedSymbols",
    name.classSymButton,
    {
      insets: { top: 3, bottom: 3, left: 3, right: 3 },
      backgroundStyle: 'systemButtonBackgroundStyle',
      dataSource: "category",
      cellStyle: "collectionLeftCellStyle"
    },
    needCellStyle=true
  )

+ Imports.keyboard.newCollectionButton(
    app, theme, "subClassifiedSymbols",
    name.verticalCandidatesButton,
    {
      insets: { top: 3, bottom: 3, left: 3, right: 3 },
      backgroundStyle: 'alphabeticButtonBackgroundStyle',
      cellStyle: "collectionRightCellStyle"
    },
    needCellStyle=true
  )
+ (
  if app=="hskin" then 
    {
      dataSource: Imports.dataSource.symbolicDataSource
      + {numericSymbolsDataSource: Imports.dataSource.numericSymbols}
    }
  else  Imports.dataSource.symbolicDataSource
  )
else {}
)