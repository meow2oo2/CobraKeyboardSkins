// keyboard/pinyin_26.jsonnet

local Imports = import '../lib/imports.libsonnet'; 
local utils = import "../lib/utils.libsonnet";


function(app, device, orientation, theme, isT9HorizontalSymbols=Imports.other.isT9HorizontalSymbols)

local _ = utils.makeParamValidator(app, device, orientation, theme);

local layoutName = Imports.name.layoutName.pinyin_t9; 
local name = Imports.name.buttonName;
local params = Imports.action(app, layoutName);

local keyboard = Imports.keyboard.createButtons(app, device, orientation, theme);
local size = Imports.getSize("t9Key", device, orientation);

Imports.toolbar(app, device, orientation, theme, Imports.toolbarAction.list(app, "pinyin_26"))

+

(if app == "cskin" && isT9HorizontalSymbols then {
  horizontalCandidatesLayout: [
    {
      HStack: {
        style: "HStackStyle",
        subviews: [
          { Cell: "t9HorizontalSymbolsCollection" },
        ],
      },
    },
    {
      HStack: {
        subviews: [
          { Cell: "horizontalCandidatesCollection" },
          { Cell: "candidateStateButton" },
        ],
      },
    },
  ],
  HStackStyle: { size: { height: "1/3" } },
  // t9HorizontalSymbolsCollection_BG: utils.newAutoStyle(
  //   utils.getColor({
  //     light: {
  //       normalColor: "57575701",
  //       // normalLowerEdgeColor: "575757",
  //       // highlightLowerEdgeColor: "575757",
  //     },
  //     dark: {
  //       normalColor: "57575701",
  //       // normalLowerEdgeColor: "000000",
  //       // highlightLowerEdgeColor: "000000",
  //     }
  //   }, theme), app
  // )
} + Imports.keyboard.newCollectionButton(
  app, theme, "t9HorizontalSymbols",
  "t9HorizontalSymbolsCollection",
  {
    maxColumns: 8,
    // backgroundStyle: "t9HorizontalSymbolsCollection_BG"
  },
  needCellStyle=true
) + Imports.getHeight(device, orientation, "notPreedit")
else
Imports.getHeight(device, orientation)
+ Imports.preedit(app, device, orientation, theme)
)


+ Imports.getLayout(device, orientation, "std_t9key")
+ Imports.animation.getAnimMap(app)
+ Imports.buttonStyle.rimeSchema(layoutName)



+ Imports.buttonStyle.newKeyboardBackgroundStyle(app, theme)
+ Imports.buttonStyle.newHintBackgroundStyle(app, device, orientation, theme)
+ Imports.buttonStyle.newHintSymbolsBackgroundStyle(app, device, orientation, theme)
+ Imports.buttonStyle.newHintSymbolsSelectedBackgroundStyle(app, device, orientation, theme)
+ Imports.buttonStyle.fullStyle(app, device, orientation, theme)
+ Imports.buttonStyle.halfStyle(app, device, orientation, theme)
+ Imports.buttonStyle.newAlphabeticButtonBackgroundStyle(app, device, orientation, theme)
+ Imports.buttonStyle.newSystemButtonBackgroundStyle(app, device, orientation, theme)
+ {
  alphabeticButtonBackgroundStyle +: {
    insets: { top: 3, bottom: 3, left: 3, right: 3 }
  },
  systemButtonBackgroundStyle +: {
    insets: { top: 3, bottom: 3, left: 3, right: 3 }
  },

}

+ keyboard.newAlphabeticButton(
  name.oneButton,
  params.oneButton
  + Imports.dynamicStyle.delimiterButtonDynamicConfig(app)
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

+ keyboard.newSystemButton(
  name.ottButton,
  params.ottButton
  + Imports.getSize("pinyin_t9_ottButton", device, orientation)
  + {
    ottButtonForegroundStyle: { fontSize: 16 }
  }
)

+ keyboard.newAlphabeticButton(
  name.toggle_LButton,
  params.toggle_LButton
  + Imports.getSize("pinyin_t9_toggle_LButton", device, orientation),
  needUpperStyle=false,
  needHintStyle= false
)

+ keyboard.newAlphabeticButton(
  name.spaceButton,
  params.spaceButton
  + Imports.getSize("pinyin_t9_spaceButton", device, orientation),
  needUpperStyle=false,
  needHintStyle= false
)

+ keyboard.newAlphabeticButton(
  name.toggle_RButton,
  params.toggle_RButton
  + Imports.getSize("pinyin_t9_toggle_RButton", device, orientation),
  needUpperStyle=false,
  needHintStyle= false
)

+ keyboard.newSystemButton(
  name.backspaceButton,
  params.backspaceButton
  + Imports.getSize("pinyin_t9_backspaceButton", device, orientation)
)

+ keyboard.newSystemButton(
  name.fun_RButton,
  params.fun_RButton
  + Imports.getSize("pinyin_t9_backspaceButton", device, orientation)
  + Imports.dynamicStyle.CRLFButtonDynamicConfig(app),
)

+ keyboard.newSystemButton(
  name.enterButton,
  params.enterButton
  + Imports.getSize("pinyin_t9_enterButton", device, orientation)
  + Imports.dynamicStyle.enterButtonDynamicConfig(app)
)

+ Imports.dynamicStyle.enterButtonDynamicStyle(app, device, orientation, theme)
+ {
  blueButtonBackgroundStyle +: {
    insets: { top: 3, bottom: 3, left: 3, right: 3 }
  } 
}
+ Imports.dynamicStyle.CRLFButtonDynamicStyle(app, device, orientation, theme)
+ Imports.dynamicStyle.delimiterButtonDynamicStyle(app, device, orientation, theme)

+
  local collection = if isT9HorizontalSymbols then "numericSymbols" else "t9Symbols";
  Imports.keyboard.newCollectionButton(
  app, theme, collection,
  name.t9SymButton,
  {
    insets: { top: 3, left: 3, bottom: 3, right: 3 },
    backgroundStyle: 'systemButtonBackgroundStyle',
    dataSource: "t9SymbolsDataSource",
    cellStyle: "t9SymbolsCollectionCellStyle"
  },
  needCellStyle=true
)

// 兼容配置

+ (if app == "cskin" && orientation == "landscape" then 
  Imports.keyboard.newCollectionButton(
    app, theme, "verticalCandidates",
    name.verticalCandidatesButton,
    {
      insets: { top: 4, left: 4, bottom: 4, right: 4 },
      backgroundStyle: 'alphabeticButtonBackgroundStyle',
    }
  )
else {})

+ (if app == "hskin" && orientation == "landscape" then 
{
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
                  Cell: name.ottButton,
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
                        Cell: name.toggle_LButton,
                      },
                      {
                        Cell: name.spaceButton,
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
+ Imports.keyboard.newCollectionButton(
    app, theme, "classifiedSymbols",
    name.classSymButton,
    {
      insets: { top: 3, left: 3, bottom: 3, right: 3 },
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
      insets: { top: 4, left: 4, bottom: 4, right: 4 },
      backgroundStyle: 'alphabeticButtonBackgroundStyle',
      cellStyle: "collectionRightCellStyle"
    },
    needCellStyle=true
  )

+ {
  dataSource: Imports.dataSource.symbolicDataSource
  + {t9SymbolsDataSource: Imports.dataSource.pinyint9Symbols}
}
else {}
)

+ (
  if app=="hskin" && orientation != "landscape" then {
      dataSource: {t9SymbolsDataSource: Imports.dataSource.pinyint9Symbols}
  } else {}
)