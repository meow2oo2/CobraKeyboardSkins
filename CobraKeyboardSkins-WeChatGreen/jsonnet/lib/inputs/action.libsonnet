// lib/inputs/action.libsonnet


local getAction = (import "../utils.libsonnet").getProcessedActionData;

local name = import "name.libsonnet";
local swipe = import "swipe.libsonnet";
local hintSymbols = import "hintSymbols.libsonnet";
local fileImage = import "../styles/fileImage.libsonnet";

local defaultButtons = name.default_26;

local genDynamicKeys = function(symbolsList, buttonsList=defaultButtons, actionType="symbol", isUpper=false)
  assert std.length(symbolsList) == std.length(buttonsList) 
    : "符号列表长度必须等于按键数量 (" + std.length(buttonsList) + ")";

  local wrapAction = function(action) 
    if actionType == "character" then { character: action }
    else if actionType == "symbol" then { symbol: action }
    else action; 

  local processItem = function(item) 
    if std.type(item) == "string" then
      if isUpper then { action: wrapAction(item), uppercasedStateAction: wrapAction(std.asciiUpper(item))}
      else {action: wrapAction(item)}
    else if std.type(item) == "object" then
      local act  = item.action;
      if std.objectHas(item, 'action') && std.type(act)=="string" then 
        { action: wrapAction(act) } + { [k]: item[k] for k in std.objectFields(item) if k != "action" }
      else if std.type(act)=="object" then item
    else error "列表中只允许字符串或对象";

  {
    [buttonsList[i]] +: processItem(symbolsList[i])
    for i in std.range(0, std.length(buttonsList) - 1)
  };



function(app, layout, mode="raw", isNative=true)
  local getInput(c, h) = if app=="hskin" then h else c;

  local action = {
    [name.layoutName.pinyin_26]: 
      local dynamicKeys = [
        'q', 'w', 'e', 'r', 't', 'y', 'u', 'i', 'o', 'p',
        'a', 's', 'd', 'f', 'g', 'h', 'j', 'k', 'l',
        'z', 'x', 'c', 'v', 'b', 'n', 'm'
      ];
      genDynamicKeys(dynamicKeys, actionType="character", isUpper=true) + {
        [name.buttonName.shiftButton]: {
            action: "shift", 
            label: { systemImageName: "shift", highlightSystemImageName: 'shift.fill'},
            uppercasedLabel: { systemImageName: "shift.fill" },
            capsLockedLabel: { systemImageName: "capslock.fill" },
        },
        [name.buttonName.backspaceButton]: {
            action: "backspace",
            repeatAction: "backspace",
            label: { systemImageName: "delete.left", highlightSystemImageName: 'delete.left.fill' },
        },
        [name.buttonName.ottButton]: {
            action: { keyboardType: name.auxKeyboard("numeric") },
            label: { systemImageName: "textformat.123" }
        },
        [name.buttonName.toggle_LButton]: {
            action: { character: '，' }, 
        },
        [name.buttonName.spaceButton]: {
            action: "space",
            label: { text: " " } // {text: "$rimeSchemaName", center: {x:0.6, y: 0.2 }}
        },
        [name.buttonName.toggle_RButton]: {
            action: getInput(
              if name.rimeschemaName.alphabetic != null then
                {combine: [
                  {keyboardType: name.keyboardName.alphabetic},
                  {switchRimeSchema: name.rimeschemaName.alphabetic}
                ]}
              else {keyboardType: name.keyboardName.alphabetic},
              {keyboardType: name.keyboardName.alphabetic}
            ),
            label: { assetImageName: "chineseState" }
        },
        [name.buttonName.enterButton]: { 
            action: "enter" ,
            // repeatAction: { shortcutCommand: "#换行" },
            label: { text: "$returnKeyType" } 
        },
    },

    [name.layoutName.alphabetic_26]: self.pinyin_26 {
        [name.buttonName.toggle_LButton] +: {
            action: { character: '.' },
        },
        [name.buttonName.toggle_RButton] +: {
            action: getInput(
              if name.rimeschemaName.pinyin != null then
                {combine: [
                  {keyboardType: name.keyboardName.pinyin},
                  {switchRimeSchema: name.rimeschemaName.pinyin}
                ]}
              else {keyboardType: name.keyboardName.pinyin},
              {keyboardType: name.keyboardName.pinyin}
            ),
            label: { assetImageName: "englishState" }
        },
    },

    [name.layoutName.pinyin_t9]:
      local dynamicKeys = [
        {action: '@', label: {text: "@#", fontSize: 18}, preeditStateAction: name.delimiter}, 
        {action: '2', label: {text: "ABC", fontSize: 18}}, 
        {action: '3', label: {text: "DEF", fontSize: 18}}, 
        {action: '4', label: {text: "GHI", fontSize: 18}}, 
        {action: '5', label: {text: "JKL", fontSize: 18}}, 
        {action: '6', label: {text: "MNO", fontSize: 18}}, 
        {action: '7', label: {text: "PQRS", fontSize: 18}}, 
        {action: '8', label: {text: "TUV", fontSize: 18}}, 
        {action: '9', label: {text: "WXYZ", fontSize: 18}}, 
      ];
      local buttonsList = name.default_t9;
      genDynamicKeys(dynamicKeys, buttonsList, "character") + {
        backspaceButton: action.pinyin_26.backspaceButton,
        [name.buttonName.fun_RButton]: {
            action: { shortcutCommand: "#换行" },
            repeatAction: { shortcutCommand: "#换行" },
            preeditStateAction: { shortcutCommand: "#重输" },
            label: { text: "换行" }
        },
        [name.buttonName.ottButton]: {
            action: { keyboardType: name.auxKeyboard("symbolic") },
            label: { text: "符号" }
        },
        [name.buttonName.toggle_LButton]: {
            action: { keyboardType: name.auxKeyboard("numeric") },
            label: { systemImageName: "textformat.123", fontSize: 16 }
        },
        [name.buttonName.spaceButton]: {
            action: "space",
            label: { text: " ", fontSize: 16 } // {text: "$rimeSchemaName", center: {x:0.6, y: 0.2 }}
        },
        [name.buttonName.toggle_RButton]: action.pinyin_26.toggle_RButton,
        [name.buttonName.enterButton]: { 
            action: "enter" ,
            // repeatAction: { shortcutCommand: "#换行" },
            label: { text: "$returnKeyType" } 
        },
    },

    [name.layoutName.numeric_26]:
      local dynamicKeys = [
        '1', '2', '3', '4', '5', '6', '7', '8', '9', '0',
        '-', '/', '：', '；', '（', '）', '…', '@', '“', '”',
        '。', '，', '、', '？', '！', '.'
      ];
      genDynamicKeys(dynamicKeys) 
      {
        backspaceButton: action.pinyin_26.backspaceButton,
        enterButton: action.pinyin_26.enterButton,
        [name.buttonName.shiftButton]: {
            action: { keyboardType: name.keyboardName.symbolic_26 }, 
            label: { text: "符号" }
        },
        [name.buttonName.ottButton]: {
            action: "returnPrimaryKeyboard",
            label: { systemImageName: "arrow.left" }
        },
        [name.buttonName.fun_LButton]: {
            action: getInput(
              {keyboardType: name.keyboardName.emojis},
              {keyboardType: name.keyboardName.emojis_classic}
            ),
            label: { systemImageName: "smiley", highlightSystemImageName: 'smiley.fill' }
        },
        [name.buttonName.toggle_LButton]: {
            action: {keyboardType: name.keyboardName.numeric_classic},
            label:  { systemImageName: "square.grid.3x3", highlightSystemImageName: 'square.grid.3x3.fill' }
        },
        [name.buttonName.toggle_RButton]: {
            action: { shortcutCommand: "#换行" },
            label: { text: "换行" }
        },
        [name.buttonName.spaceButton]: {
            action: "space",
            label: { text: " " }
        },
    },

    [name.layoutName.symbolic_26]:
      local dynamicKeys = [
        '_', '—', '～', '|', '%', '+', '-', '×', '÷', '=',
        '【', '】', '｛', '｝', '《', '》', '#', '$', '&', '·',
        '「', '」', '<', '>', '^', '*'
      ];
      genDynamicKeys(dynamicKeys) 
      {
        backspaceButton: action.pinyin_26.backspaceButton, 
        enterButton: action.pinyin_26.enterButton,
        [name.buttonName.shiftButton]: {
            action: { keyboardType: name.keyboardName.numeric_26 }, 
            label: {systemImageName: "textformat.123", fontSize: 16 }
        },
        [name.buttonName.ottButton]: {
            action: "returnPrimaryKeyboard",
            label: { systemImageName: "arrow.left" }
        },
        [name.buttonName.fun_LButton]: {
            action: getInput(
              {keyboardType: name.keyboardName.emojis},
              {keyboardType: name.keyboardName.emojis_classic}
            ),
            label: { systemImageName: "smiley", highlightSystemImageName: 'smiley.fill' }
        },
        [name.buttonName.toggle_LButton]: {
            action: getInput(
              {keyboardType: name.keyboardName.symbolic},
              {keyboardType: name.keyboardName.symbolic_classic}
            ),
            label: { systemImageName: "plus.forwardslash.minus" }
        },
        [name.buttonName.toggle_RButton]: {
            action: { shortcutCommand: "#换行" },
            label: { text: "换行" }
        },
        [name.buttonName.spaceButton]: {
            action: "space",
            label: { text: " " }
        },
      }

  };

  local targetAction = if mode != "raw" then getAction(action[layout], mode) else action[layout];
  local targetSwipe = std.get(swipe(app), layout, {});
  local targetHintSymbols = std.get(hintSymbols(app), layout, {});
  local targetImageStyle = std.get(fileImage.buttonImageStyle, layout, {});

  targetAction
  + targetSwipe
  + targetHintSymbols
  + (if !isNative then targetImageStyle else {})
