//lib/inputs/swipe.libsonnet

local name = import "name.libsonnet";


function(app) 
  local getInput(c, h) = if app=="hskin" then h else c;
{

  [name.layoutName.pinyin_26]: {
    [name.buttonName.qButton] +: {
      swipeUpAction: { symbol: "1" } 
    },
    [name.buttonName.wButton] +: {
      swipeUpAction: { symbol: "2" } 
    },
    [name.buttonName.eButton] +: {
      swipeUpAction: { symbol: "3" } 
    },
    [name.buttonName.rButton] +: {
      swipeUpAction: { symbol: "4" } 
    },
    [name.buttonName.tButton] +: {
      swipeUpAction: { symbol: "5" } 
    },
    [name.buttonName.yButton] +: {
      swipeUpAction: { symbol: "6" } 
    },
    [name.buttonName.uButton] +: {
      swipeUpAction: { symbol: "7" } 
    },
    [name.buttonName.iButton] +: {
      swipeUpAction: { symbol: "8" } 
    },
    [name.buttonName.oButton] +: {
      swipeUpAction: { symbol: "9" } 
    },
    [name.buttonName.pButton] +: {
      swipeUpAction: { symbol: "0" } 
    },
    [name.buttonName.aButton] +: {
      swipeUpAction: { character: "`" },
      swipeDownAction: { shortcutCommand: "#selectText" },
      swipeDownLabel: { systemImageName: "checklist" },
      swipeDownHintLabel: { text: "全选" },
    },
    [name.buttonName.sButton] +: {
      swipeUpAction: { character: "@" },
      swipeDownAction: getInput({ shortcut: "#redo" }, { shortcutCommand: "#重做" }),
      swipeDownLabel: { systemImageName: "arrow.turn.up.right" },
      swipeDownHintLabel: { text: "重做" },
    },
    [name.buttonName.dButton] +: {
      swipeUpAction: { character: "#" } 
    },
    [name.buttonName.fButton] +: {
      swipeUpAction: { character: "*" } 
    },
    [name.buttonName.gButton] +: {
      swipeUpAction: { character: "！" } 
    },
    [name.buttonName.hButton] +: {
      swipeUpAction: { character: "「" } 
    },
    [name.buttonName.jButton] +: {
      swipeUpAction: { character: "」" } ,
      swipeUpLabel: { text: "」", center: { x: 0.8, y: 0.23 } },
      swipeUpHintLabel: { text: "」", center: {x: 0.55, y: 0.16 } },
    },
    [name.buttonName.kButton] +: {
      swipeUpAction: { character: '“' } 
    },
    [name.buttonName.lButton] +: {
      swipeUpAction: { character: '”' } 
    },
    [name.buttonName.zButton] +: {
      swipeUpAction: { symbol: "_" },
      swipeDownAction: getInput({ shortcut: "#undo" },{ shortcutCommand: "#撤销" }),
      swipeUpLabel: { text: "_", center: { x: 0.78, y: 0.23 } },
      swipeUpHintLabel: { text: "_", center: { y: 0.18 } },
      swipeDownLabel: { systemImageName: "arrow.turn.up.left" },
      swipeDownHintLabel: { text: "撤销" },
    },
    [name.buttonName.xButton] +: {
      swipeUpAction: { character: "-" },
      swipeDownAction: getInput(
        {combine: [{shortcut: '#selectText'}, {shortcut: '#cut'}]},
        { shortcutCommand: "#剪切" }),
      swipeDownLabel: { systemImageName: "scissors" },
      swipeDownHintLabel: { text: "剪切" },
    },
    [name.buttonName.cButton] +: {
      swipeUpAction: { character: "/" },
      swipeDownAction: getInput({ shortcut: "#copy" },{ shortcutCommand: "#复制" }),
      swipeDownLabel: { systemImageName: "square.on.square.dashed" },
      swipeDownHintLabel: { text: "复制" },
    },
    [name.buttonName.vButton] +: {
      swipeUpAction: { character: "？" },
      swipeDownAction: getInput({ shortcut: "#paste" },{ shortcutCommand: "#粘贴" }),
      swipeDownLabel: { systemImageName: "doc.on.doc" },
      swipeDownHintLabel: { text: "粘贴" },
    },
    [name.buttonName.bButton] +: {
      swipeUpAction: { character: "、" } ,
      swipeUpLabel: { text: "、", center: { x: 0.78, y: 0.23 } },
      swipeUpHintLabel: { text: "、", center: {x: 0.6, y: 0.18 } },
    },
    [name.buttonName.nButton] +: {
      swipeUpAction: { character: "：" },
      swipeDownAction: { shortcutCommand: "#行首" },
      swipeDownLabel: { systemImageName: "arrow.left.to.line" },
      swipeDownHintLabel: { text: "行首" },
    },
    [name.buttonName.mButton] +: {
      swipeUpAction: { character: "；" },
      swipeDownAction: { shortcutCommand: "#行尾" },
      swipeDownLabel: { systemImageName: "arrow.right.to.line" },
      swipeDownHintLabel: { text: "行尾" },
    },
    [name.buttonName.shiftButton] +: {
      swipeUpAction: "tab",
      swipeDownAction: { shortcutCommand: "#keyboardPerformance" },
      swipeUpHintLabel: { text: "Tab" },
      swipeDownHintLabel: { text: "性能" },
    },
    [name.buttonName.backspaceButton] +: {
      swipeUpAction: { shortcutCommand: "#deleteText" },
      swipeDownAction: getInput({ shortcut: "#undo" },{ shortcutCommand: "#撤销" }),
      swipeLeftAction: { shortcutCommand: "#deleteText" },
      swipeUpHintLabel: { text: "清空" },
      swipeDownHintLabel: { text: "撤销" },
    },
    [name.buttonName.ottButton] +: {
      swipeUpAction: getInput({ keyboardType: "symbolic" }, {keyboardType: "symbolic_classic"}),
      swipeDownAction: getInput({ keyboardType: "emojis" }, {keyboardType: "emojis_classic"}),
      swipeUpHintLabel: { text: "符号" },
      swipeDownHintLabel: { text: "表情" },
    },
    [name.buttonName.toggle_LButton] +: {
      swipeUpAction: { character: "。" },
    },
    [name.buttonName.spaceButton] +: {
      swipeUpAction: { floatKeyboardType: "panel_calc" },
      swipeDownAction: "dismissKeyboard",
    },
    [name.buttonName.enterButton] +: {
      swipeUpAction: { shortcutCommand: "#换行" },
      swipeUpHintLabel: { text: "换行" },
    },
  },

  [name.layoutName.alphabetic_26]: {
    [name.buttonName.toggle_LButton] +: {
      swipeUpAction: { symbol: "," },
    },
    [name.buttonName.backspaceButton] +: $.pinyin_26.backspaceButton,
  },

  [name.layoutName.pinyin_t9]: {
    [name.buttonName.backspaceButton] +: $.pinyin_26.backspaceButton,
    [name.buttonName.fun_RButton] +: {
      swipeUpAction: { shortcutCommand: "#deleteText" },
      swipeDownAction: getInput({ shortcut: "#undo" },{ shortcutCommand: "#撤销" }),
      swipeLeftAction: { shortcutCommand: "#deleteText" },
      swipeUpHintLabel: { text: "清空" },
      swipeDownHintLabel: { text: "撤销" },
    },
    [name.buttonName.ottButton] +: $.pinyin_26.ottButton,
    [name.buttonName.spaceButton] +: $.pinyin_26.spaceButton,
    [name.buttonName.enterButton] +: $.pinyin_26.enterButton,
  },

  [name.layoutName.numeric_26]: {
    [name.buttonName.backspaceButton] +: $.pinyin_26.backspaceButton,
  },

  [name.layoutName.symbolic_26]: {
    [name.buttonName.backspaceButton] +: $.pinyin_26.backspaceButton,
  },






}