// lib/inputs/name.libsonnet

local pinyinKeyboardType = (import '../imports.libsonnet').pinyinKeyboardType;
local auxNumOrSymKeyboardMode = (import '../imports.libsonnet').other.auxNumOrSymKeyboardMode; 

local makeNameMap = function(keys)
  std.foldl(
    function(acc, key)
      acc + { [key]: key },
    keys,
    {}
  );

// 由于滑动/长按数据源分文件存放，这里统一定义
local layoutName = makeNameMap([
  "pinyin_26",
  "pinyin_t9",
  "alphabetic_26",
  "numeric_26",
  "symbolic_26",
]);

// keyboardType指令可选键盘对象
local keyboardName = makeNameMap([
  "pinyin",
  "alphabetic",
  "numeric",
  "numeric_26",
  "numeric_classic",
  "symbolic",
  "symbolic_classic",
  "symbolic_26",
  "emojis",
  "emojis_classic",
  "panel_menu",
  "panel_app",
  "panel_skin",
  "panel_calc",

]);

// 这里填入方案ID，开启英文键盘联想、九宫数字计算器功能（方案需有计算器lua）
local rimeschemaName = 
  local srcMap = {
    [layoutName.pinyin_26]: null, // "rime_ice"
    [layoutName.pinyin_t9]: null, // "t9"
    // 其他拼音布局方案
  };
  {
    alphabetic: null, // 雾凇的英文方案"melt_eng"
    pinyin: srcMap[pinyinKeyboardType], 
    numeric_classic: srcMap.pinyin_26,
  };

// option
local rimeOptionName = {
  c2e: "ascii_mode", // 中英
  s2t: "traditionalization", // 简繁
  prediction: "prediction",  // 预测

};

// sendKeys
local sendKeys = {
  prediction: "Control+Shift+p",  // 预测

};

// 分词符
local delimiter = {character: "'"};

// 快符
local quickSym = {character: "/"};

// 计算器触发符
local calculator = {sendKeys: "cC"};


// ===========================================


// 辅助键盘类型模式
local auxKeyboard(keyboard, mode=auxNumOrSymKeyboardMode) = 
  local isT9 = pinyinKeyboardType == "pinyin_t9";
  local suffix =
    if mode == "classic" then "_classic"
    else if mode == "grid26" then "_26"
    else
      if isT9 then "_classic" else "_26";
  keyboard + suffix;


// 标准26键盘按钮 qButton to mButton
local default_26 = [
  "qButton", "wButton", "eButton", "rButton", "tButton",
  "yButton", "uButton", "iButton", "oButton", "pButton",

  "aButton", "sButton", "dButton", "fButton", "gButton",
  "hButton", "jButton", "kButton", "lButton",

  "zButton", "xButton", "cButton", "vButton", "bButton",
  "nButton", "mButton",
];

// 9宫格键盘按钮 oneButton to nineButton
local default_t9 = [
  "oneButton", "twoButton", "threeButton", "fourButton",
  "fiveButton", "sixButton", "sevenButton", "eightButton",
  "nineButton", 
];

local buttonName = makeNameMap(
  default_26 + default_t9
  + [
  // 通用功能键按钮
  "shiftButton", "backspaceButton", 
  "ottButton", "spaceButton", "enterButton",
  "space_LButton", "space_RButton",
  "fun_LButton", "fun_RButton",
  "toggle_LButton", "toggle_RButton",

  // 集合视图按钮
  "t9SymButton", "numSymButton", "t9HorizontalSymButton",
  "classSymButton", "subClassSymButton",
  "categorySymButton", "horizontalSymButton",
  "horizontalCandidatesButton", "verticalCandidatesButton",

  // 其他按键
  "returnButton", "zeroButton",
  "pageUpButton", "pageDownButton", "lockButton"
]);



{
  layoutName: layoutName,
  keyboardName: keyboardName,
  rimeschemaName: rimeschemaName,
  rimeOptionName: rimeOptionName,
  sendKeys: sendKeys,
  auxKeyboard: auxKeyboard,
  buttonName: buttonName,
  default_26: default_26,
  default_t9: default_t9,
  delimiter: delimiter,
  quickSym: quickSym,
  calculator: calculator,
}