// lib/inputs/hintSymbols.libsonnet

// local fileImage = (import "../imports.libsonnet").fileImage; 

local name = import "name.libsonnet";
local defaultSymbolWidth = "1em";
local useGridStyle = false; // 网格模式，类似拼音26键q键的写法即可启用

function(app="cskin")
  local getInput(c, h) = if app=="hskin" then h else c; //
{
// 拼音26键
[name.layoutName.pinyin_26]: {
  
  [name.buttonName.qButton] +: {
      selectedIndex: 0,
      symbolWidth: defaultSymbolWidth,
      actions: [
        { action: { symbol: "1" } },
        { action: { symbol: "|" } },
        { action: { symbol: "¦" } },
      ],
      gridSymbolRows: {
        useGridStyle: useGridStyle,
        // ...
        moveStep: { horizontal: 20, vertical: 20 },
        symbolRows: [
          [0,1,2],

        ],
      },
  },

  [name.buttonName.wButton] +: {
      selectedIndex: 0,
      symbolWidth: defaultSymbolWidth,
      actions: [
        { action: { symbol: "2" } },
        { action: { symbol: "%" } },
        { action: { symbol: "°C" } },
      ],
  },

  [name.buttonName.eButton] +: {
      selectedIndex: 0,
      symbolWidth: defaultSymbolWidth,
      actions: [
        { action: { symbol: "3" } },
        { action: { symbol: "£" } },
        { action: { symbol: "€" } },
      ],
  },

  [name.buttonName.rButton] +: {
      selectedIndex: 0,
      symbolWidth: defaultSymbolWidth,
      actions: [
        { action: { symbol: "2" } },
        { action: { symbol: "$" } },
        { action: { symbol: "¥" } },
      ],
  },

  [name.buttonName.tButton] +: {
      selectedIndex: 0,
      symbolWidth: defaultSymbolWidth,
      actions: [
        { action: { symbol: "5" } },
        { action: { character: "=" } },
        { action: { symbol: "≠" } },
      ],
  },

  [name.buttonName.yButton] +: {
      selectedIndex: 2,
      symbolWidth: defaultSymbolWidth,
      actions: [
        { action: { symbol: "6" } },
        { action: { symbol: "≈" } },
        { action: { symbol: "≒" } },
      ],
  },

  [name.buttonName.uButton] +: {
      selectedIndex: 2,
      symbolWidth: defaultSymbolWidth,
      actions: [
        { action: { symbol: "7" } },
        { action: { symbol: "《" } },
        { action: { symbol: "<" } },
      ],
  },

  [name.buttonName.iButton] +: {
      selectedIndex: 2,
      symbolWidth: defaultSymbolWidth,
      actions: [
        { action: { symbol: "8" } },
        { action: { symbol: "》" } },
        { action: { symbol: ">" } },
      ],
  },

  [name.buttonName.oButton] +: {
      selectedIndex: 2,
      symbolWidth: defaultSymbolWidth,
      actions: [
        { action: { symbol: "9" } },
        { action: { symbol: "【" } },
        { action: { symbol: "（" } },
      ],
  },

  [name.buttonName.pButton] +: {
      selectedIndex: 2,
      symbolWidth: defaultSymbolWidth,
      actions: [
        { action: { symbol: "0" } },
        { action: { symbol: "】" } },
        { action: { symbol: "）" } },
      ],
  },

  [name.buttonName.aButton] +: {
      selectedIndex: 0,
      symbolWidth: defaultSymbolWidth,
      actions: [
        { action: { symbol: "'" } },
        { action: { symbol: "＇" } },
        { action: { symbol: "ˉ" } },
      ],
  },

  [name.buttonName.sButton] +: {
      selectedIndex: 0,
      symbolWidth: defaultSymbolWidth,
      actions: [
        { action: { symbol: "ˊ" } },
        { action: { symbol: "ˇ" } },
        { action: { symbol: "ˋ" } },
      ],
  },

  [name.buttonName.dButton] +: {
      selectedIndex: 0,
      symbolWidth: defaultSymbolWidth,
      actions: [
        { action: { symbol: "＃" } },
        { action: { symbol: "·" } },
        { action: { symbol: "•" } },
      ],
  },

  [name.buttonName.fButton] +: {
      selectedIndex: 0,
      symbolWidth: defaultSymbolWidth,
      actions: [
        { action: { symbol: "&" } },
        { action: { symbol: "∞" } },
        { action: { symbol: "π" } },
      ],
  },

  [name.buttonName.gButton] +: {
      selectedIndex: 0,
      symbolWidth: defaultSymbolWidth,
      actions: [
        { action: { symbol: "!" } },
        { action: { symbol: "¡" } },
        { action: { symbol: "﹏" } },
      ],
  },

  [name.buttonName.hButton] +: {
      selectedIndex: 2,
      symbolWidth: defaultSymbolWidth,
      actions: [
        { action: { symbol: "{" } },
        { action: { symbol: "[" } },
        { action: { symbol: "(" } },
      ],
  },

  [name.buttonName.jButton] +: {
      selectedIndex: 2,
      symbolWidth: defaultSymbolWidth,
      actions: [
        { action: { symbol: "}" } },
        { action: { symbol: "]" } },
        { action: { symbol: ")" } },
      ],
  },

  [name.buttonName.kButton] +: {
      selectedIndex: 2,
      symbolWidth: defaultSymbolWidth,
      actions: [
        { action: { symbol: "'" } },
        { action: { character: "‘" } },
        { action: { symbol: "\"" } },
      ],
  },

  [name.buttonName.lButton] +: {
      selectedIndex: 2,
      symbolWidth: defaultSymbolWidth,
      actions: [
        { action: { symbol: "'" } },
        { action: { character: "’" } },
        { action: { symbol: "\"" } },
      ],
  },

  [name.buttonName.zButton] +: {
      selectedIndex: 0,
      symbolWidth: defaultSymbolWidth,
      actions: [
        { action: { symbol: "—" } },
        { action: { symbol: "~" } },
        { action: { symbol: "～" } },
      ],
  },

  [name.buttonName.xButton] +: {
      selectedIndex: 0,
      symbolWidth: defaultSymbolWidth,
      actions: [
        { action: { symbol: "^" } },
        { action: { symbol: "×" } },
        { action: { symbol: "+" } },
      ],
  },

  [name.buttonName.cButton] +: {
      selectedIndex: 0,
      symbolWidth: defaultSymbolWidth,
      actions: [
        { action: { symbol: "\\" } },
        { action: { symbol: "÷" } },
        { action: { symbol: "✓" } },
      ],
  },

  [name.buttonName.vButton] +: {
      selectedIndex: 0,
      symbolWidth: defaultSymbolWidth,
      actions: [
        { action: { symbol: "？" } },
        { action: { symbol: "﹖" } },
        { action: { symbol: "¿" } },
      ],
  },

  [name.buttonName.bButton] +: {
      selectedIndex: 2,
      symbolWidth: defaultSymbolWidth,
      actions: [
        { action: { symbol: "丶" } },
        { action: { symbol: "," } },
        { action: { symbol: "，" } },
      ],
  },

  [name.buttonName.nButton] +: {
      selectedIndex: 2,
      symbolWidth: defaultSymbolWidth,
      actions: [
        { action: { symbol: "." } },
        { action: { symbol: "。" } },
        { action: { symbol: ":" } },
      ],
  },

  [name.buttonName.mButton] +: {
      selectedIndex: 2,
      symbolWidth: defaultSymbolWidth,
      actions: [
        { action: { symbol: "…" } },
        { action: { symbol: "⋯" } },
        { action: { symbol: ";" } },
      ],
  },

  [name.buttonName.shiftButton] +: {
      selectedIndex: 0,
      symbolWidth: defaultSymbolWidth,
      actions: [
        { action: { shortcutCommand: "#RimeSwitcher" } , label: {text: "选单"} },
        { action: { shortcutCommand: "#方案切换" } , label: {text: "方案"} },
        // { action: "nextKeyboard" , label: { systemImageName: "globe.badge.chevron.backward"}},
      ],
  },

  [name.buttonName.ottButton] +: {
      selectedIndex: 0,
      symbolWidth: "0.6em",
      actions: [
        { action: { keyboardType: "numeric_classic" } , label: {text: "数字"} },
        { action: { keyboardType: "symbolic_classic" } , label: {text: "符号"} },
        { action: { keyboardType: "emojis_classic" }, label: {text: "表情"} },
      ],
  },
},

// 拼音9键
[name.layoutName.pinyin_t9]: {
  [name.buttonName.ottButton] +: $.pinyin_26.ottButton,

},

// 数字26键
[name.layoutName.numeric_26]: {
  [name.buttonName.qButton] +: {
    selectedIndex: 0,
    symbolWidth: defaultSymbolWidth,
    actions: [
      { action: { symbol: "1" } },
      { action: { symbol: "一" } },
      { action: { symbol: "壹" } },
      { action: { symbol: "①" } },
      { action: { symbol: "⑴" } },
      { action: { symbol: "⒈" } },
      { action: { symbol: "❶" } },
      { action: { symbol: "㊀" } },
      { action: { symbol: "㈠" } },
    ],
    // gridSymbolRows: {
    //     useGridStyle: useGridStyle,
    //     // ...
    //     moveStep: { horizontal: 20, vertical: 20 },
    //     selected: { row: 0, col: 0 },
    //     symbolRows: [
    //       [0,1,2,3,4,5,6,7,8],

    //     ],
    //   },
  },
  [name.buttonName.wButton] +: {
    selectedIndex: 1,
    symbolWidth: defaultSymbolWidth,
    actions: [
      { action: { symbol: "贰" } },
      { action: { symbol: "2" } },
      { action: { symbol: "二" } },
      { action: { symbol: "②" } },
      { action: { symbol: "⑵" } },
      { action: { symbol: "⒉" } },
      { action: { symbol: "❷" } },
      { action: { symbol: "㊁" } },
      { action: { symbol: "㈡" } },
    ],
    // gridSymbolRows: {
    //     useGridStyle: useGridStyle,
    //     // ...
    //     moveStep: { horizontal: 20, vertical: 20 },
    //     selected: { row: 0, col: 1 },
    //     symbolRows: [
    //       [0,1,2,3,4,5,6,7,8],

    //     ],
    //   },
  },
  [name.buttonName.eButton] +: {
    selectedIndex: 2,
    symbolWidth: defaultSymbolWidth,
    actions: [
      { action: { symbol: "③" } },
      { action: { symbol: "叁" } },
      { action: { symbol: "3" } },
      { action: { symbol: "三" } },
      { action: { symbol: "⑶" } },
      { action: { symbol: "⒊" } },
      { action: { symbol: "❸" } },
      { action: { symbol: "㊂" } },
      { action: { symbol: "㈢" } },
    ],
    // gridSymbolRows: {
    //     useGridStyle: useGridStyle,
    //     // ...
    //     moveStep: { horizontal: 20, vertical: 20 },
    //     selected: { row: 0, col: 2 },
    //     symbolRows: [
    //       [0,1,2,3,4,5,6,7,8],

    //     ],
    //   },
  },
  [name.buttonName.rButton] +: {
    selectedIndex: 3,
    symbolWidth: defaultSymbolWidth,
    actions: [
      { action: { symbol: "⒋" } },
      { action: { symbol: "④" } },
      { action: { symbol: "肆" } },
      { action: { symbol: "4" } },
      { action: { symbol: "四" } },
      { action: { symbol: "⑷" } },
      { action: { symbol: "❹" } },
      { action: { symbol: "㊃" } },
      { action: { symbol: "㈣" } },
    ],
    // gridSymbolRows: {
    //     useGridStyle: useGridStyle,
    //     // ...
    //     moveStep: { horizontal: 20, vertical: 20 },
    //     selected: { row: 0, col: 3 },
    //     symbolRows: [
    //       [0,1,2,3,4,5,6,7,8],

    //     ],
    //   },
  },
  [name.buttonName.tButton] +: {
    selectedIndex: 4,
    symbolWidth: defaultSymbolWidth,
    actions: [
      { action: { symbol: "㊄" } },
      { action: { symbol: "⒌" } },
      { action: { symbol: "⑤" } },
      { action: { symbol: "伍" } },
      { action: { symbol: "5" } },
      { action: { symbol: "五" } },
      { action: { symbol: "⑸" } },
      { action: { symbol: "❺" } },
      { action: { symbol: "㈤" } },
    ],
    // gridSymbolRows: {
    //     useGridStyle: useGridStyle,
    //     // ...
    //     moveStep: { horizontal: 20, vertical: 20 },
    //     selected: { row: 0, col: 4 },
    //     symbolRows: [
    //       [0,1,2,3,4,5,6,7,8],

    //     ],
    //   },
  },
  [name.buttonName.yButton] +: {
    selectedIndex: 6,
    symbolWidth: defaultSymbolWidth,
    actions: [
      { action: { symbol: "㈥" } },
      { action: { symbol: "㊅" } },
      { action: { symbol: "❻" } },
      { action: { symbol: "⒍" } },
      { action: { symbol: "⑥" } },
      { action: { symbol: "陆" } },
      { action: { symbol: "6" } },
      { action: { symbol: "六" } },
      { action: { symbol: "⑹" } },
    ],
    // gridSymbolRows: {
    //     useGridStyle: useGridStyle,
    //     // ...
    //     moveStep: { horizontal: 20, vertical: 20 },
    //     selected: { row: 0, col: 6 },
    //     symbolRows: [
    //       [0,1,2,3,4,5,6,7,8],

    //     ],
    //   },
  },
  [name.buttonName.uButton] +: {
    selectedIndex: 6,
    symbolWidth: defaultSymbolWidth,
    actions: [
      { action: { symbol: "㈦" } },
      { action: { symbol: "㊆" } },
      { action: { symbol: "❼" } },
      { action: { symbol: "⒎" } },
      { action: { symbol: "⑦" } },
      { action: { symbol: "柒" } },
      { action: { symbol: "7" } },
      { action: { symbol: "七" } },
      { action: { symbol: "⑺" } },
    ],
    // gridSymbolRows: {
    //     useGridStyle: useGridStyle,
    //     // ...
    //     moveStep: { horizontal: 20, vertical: 20 },
    //     selected: { row: 0, col: 6 },
    //     symbolRows: [
    //       [0,1,2,3,4,5,6,7,8],

    //     ],
    //   },
  },
  [name.buttonName.iButton] +: {
    selectedIndex: 7,
    symbolWidth: defaultSymbolWidth,
    actions: [
      { action: { symbol: "㈧" } },
      { action: { symbol: "㊇" } },
      { action: { symbol: "❽" } },
      { action: { symbol: "⒏" } },
      { action: { symbol: "⑻" } },
      { action: { symbol: "⑧" } },
      { action: { symbol: "捌" } },
      { action: { symbol: "8" } },
      { action: { symbol: "八" } },
    ],
    // gridSymbolRows: {
    //     useGridStyle: useGridStyle,
    //     // ...
    //     moveStep: { horizontal: 20, vertical: 20 },
    //     selected: { row: 0, col: 7 },
    //     symbolRows: [
    //       [0,1,2,3,4,5,6,7,8],

    //     ],
    //   },
  },
  [name.buttonName.oButton] +: {
    selectedIndex: 8,
    symbolWidth: defaultSymbolWidth,
    actions: [
      { action: { symbol: "㈨" } },
      { action: { symbol: "㊈" } },
      { action: { symbol: "❾" } },
      { action: { symbol: "⒐" } },
      { action: { symbol: "⑼" } },
      { action: { symbol: "⑨" } },
      { action: { symbol: "玖" } },
      { action: { symbol: "九" } },
      { action: { symbol: "9" } },
    ],
    // gridSymbolRows: {
    //     useGridStyle: useGridStyle,
    //     // ...
    //     moveStep: { horizontal: 20, vertical: 20 },
    //     selected: { row: 0, col: 8 },
    //     symbolRows: [
    //       [0,1,2,3,4,5,6,7,8],

    //     ],
    //   },
  },
  [name.buttonName.pButton] +: {
    selectedIndex: 4,
    symbolWidth: defaultSymbolWidth,
    actions: [
      { action: { symbol: "°" } },
      { action: { symbol: "⓿" } },
      { action: { symbol: "⓪" } },
      { action: { symbol: "零" } },
      { action: { symbol: "0" } },
    ],
    // gridSymbolRows: {
    //     useGridStyle: useGridStyle,
    //     // ...
    //     moveStep: { horizontal: 20, vertical: 20 },
    //     selected: { row: 0, col: 4 },
    //     symbolRows: [
    //       [0,1,2,3,4],

    //     ],
    //   },
  },
  [name.buttonName.aButton] +: {
    selectedIndex: 0,
    symbolWidth: defaultSymbolWidth,
    actions: [
      { action: { symbol: "-" } },
      { action: { symbol: "_" } },
      { action: { symbol: "+" } },
      { action: { symbol: "×" } },
      { action: { symbol: "÷" } },
      { action: { symbol: "=" } },
    ],
  },
  [name.buttonName.sButton] +: {
    selectedIndex: 0,
    symbolWidth: defaultSymbolWidth,
    actions: [
      { action: { symbol: "/" } },
      { action: { symbol: "／" } },
      { action: { symbol: "|" } },
      { action: { symbol: "｜" } },
      { action: { symbol: "\\" } },
      { action: { symbol: "＼" } },
    ],
  },
  [name.buttonName.dButton] +: {
    selectedIndex: 0,
    symbolWidth: defaultSymbolWidth,
    actions: [
      { action: { symbol: "：" } },
      { action: { symbol: ":" } },
    ],
  },
  [name.buttonName.fButton] +: {
    selectedIndex: 0,
    symbolWidth: defaultSymbolWidth,
    actions: [
      { action: { symbol: "；" } },
      { action: { symbol: ";" } },
    ],
  },
  [name.buttonName.gButton] +: {
    selectedIndex: 3,
    symbolWidth: defaultSymbolWidth,
    actions: [
      { action: { symbol: "<" } },
      { action: { symbol: "《" } },
      { action: { symbol: "【" } },
      { action: { symbol: "（" } },
      { action: { symbol: "(" } },
      { action: { symbol: "[" } },
      { action: { symbol: "｛" } },
    ],
  },
  [name.buttonName.hButton] +: {
    selectedIndex: 3,
    symbolWidth: defaultSymbolWidth,
    actions: [
      { action: { symbol: ">" } },
      { action: { symbol: "》" } },
      { action: { symbol: "】" } },
      { action: { symbol: "）" } },
      { action: { symbol: ")" } },
      { action: { symbol: "]" } },
      { action: { symbol: "｝" } },
    ],
  },
  [name.buttonName.jButton] +: {
    selectedIndex: 1,
    symbolWidth: defaultSymbolWidth,
    actions: [
      { action: { symbol: "⋯" } },
      { action: { symbol: "…" } },
    ],
  },
  [name.buttonName.kButton] +: {
    selectedIndex: 1,
    symbolWidth: defaultSymbolWidth,
    actions: [
      { action: { symbol: "＠" } },
      { action: { symbol: "@" } },
    ],
  },
  [name.buttonName.lButton] +: {
    selectedIndex: 5,
    symbolWidth: defaultSymbolWidth,
    actions: [
      { action: { symbol: "『" } },
      { action: { symbol: "「" } },
      { action: { symbol: "'" } },
      { action: { symbol: "\"" } },
      { action: { symbol: "‘" } },
      { action: { symbol: "“" } },
    ],
  },
  [name.buttonName.zButton] +: {
    selectedIndex: 5,
    symbolWidth: defaultSymbolWidth,
    actions: [
      { action: { symbol: "』" } },
      { action: { symbol: "」" } },
      { action: { symbol: "'" } },
      { action: { symbol: "\"" } },
      { action: { symbol: "’" } },
      { action: { symbol: "”" } },
    ],
  },
  [name.buttonName.xButton] +: {
    selectedIndex: 0,
    symbolWidth: defaultSymbolWidth,
    actions: [
      { action: { symbol: "。" } },
      { action: { symbol: "°" } },
    ],
  },
  [name.buttonName.cButton] +: {
    selectedIndex: 0,
    symbolWidth: defaultSymbolWidth,
    actions: [
      { action: { symbol: "，" } },
      { action: { symbol: "," } },
    ],
  },
  [name.buttonName.vButton] +: {
    selectedIndex: 0,
    symbolWidth: defaultSymbolWidth,
    actions: [
      { action: { symbol: "、" } },
      { action: { symbol: "`" } },
    ],
  },
  [name.buttonName.bButton] +: {
    selectedIndex: 2,
    symbolWidth: defaultSymbolWidth,
    actions: [
      { action: { symbol: "¿" } },
      { action: { symbol: "?" } },
      { action: { symbol: "？" } },
    ],
  },
  [name.buttonName.nButton] +: {
    selectedIndex: 2,
    symbolWidth: defaultSymbolWidth,
    actions: [
      { action: { symbol: "¡" } },
      { action: { symbol: "!" } },
      { action: { symbol: "！" } },
    ],
  },
  [name.buttonName.mButton] +: {
    selectedIndex: 1,
    symbolWidth: defaultSymbolWidth,
    actions: [
      { action: { symbol: "·" } },
      { action: { symbol: "." } },
    ],
  },


},

// 符号26键
[name.layoutName.symbolic_26]: {
  [name.buttonName.qButton] +: {
    selectedIndex: 0,
    symbolWidth: defaultSymbolWidth,
    actions: [
      { action: { symbol: "_" } },
      { action: { symbol: "＿" } },
    ],
  },
  [name.buttonName.eButton] +: {
    selectedIndex: 0,
    symbolWidth: defaultSymbolWidth,
    actions: [
      { action: { symbol: "～" } },
      { action: { symbol: "~" } },
      { action: { symbol: "—" } },
    ],
  },
  [name.buttonName.rButton] +: {
    selectedIndex: 0,
    symbolWidth: defaultSymbolWidth,
    actions: [
      { action: { symbol: "|" } },
      { action: { symbol: "｜" } },
    ],
  },
  [name.buttonName.tButton] +: {
    selectedIndex: 0,
    symbolWidth: defaultSymbolWidth,
    actions: [
      { action: { symbol: "%" } },
      { action: { symbol: "％" } },
      { action: { symbol: "‰" } },
    ],
  },
  [name.buttonName.pButton] +: {
    selectedIndex: 3,
    symbolWidth: defaultSymbolWidth,
    actions: [
      { action: { symbol: "≈" } },
      { action: { symbol: "≠" } },
      { action: { symbol: "＝" } },
      { action: { symbol: "=" } }, 
    ],
  },
  [name.buttonName.aButton] +: {
    selectedIndex: 0,
    symbolWidth: defaultSymbolWidth,
    actions: [
      { action: { symbol: "【" } },
      { action: { symbol: "［" } },
      { action: { symbol: "[" } },
      { action: { symbol: "〔" } },
    ],
  },
  [name.buttonName.sButton] +: {
    selectedIndex: 0,
    symbolWidth: defaultSymbolWidth,
    actions: [
      { action: { symbol: "】" } },
      { action: { symbol: "］" } },
      { action: { symbol: "]" } },
      { action: { symbol: "〕" } },
    ],
  },
  [name.buttonName.dButton] +: {
    selectedIndex: 0,
    symbolWidth: defaultSymbolWidth,
    actions: [
      { action: { symbol: "｛" } },
      { action: { symbol: "{" } },
    ],
  },
  [name.buttonName.fButton] +: {
    selectedIndex: 0,
    symbolWidth: defaultSymbolWidth,
    actions: [
      { action: { symbol: "｝" } },
      { action: { symbol: "}" } },
    ],
  },
  [name.buttonName.gButton] +: {
    selectedIndex: 0,
    symbolWidth: defaultSymbolWidth,
    actions: [
      { action: { symbol: "《" } },
      { action: { symbol: "〈" } },
      { action: { symbol: "<" } },
      { action: { symbol: "＜" } },
    ],
  },
  [name.buttonName.hButton] +: {
    selectedIndex: 3,
    symbolWidth: defaultSymbolWidth,
    actions: [
      { action: { symbol: "＞" } },
      { action: { symbol: ">" } },
      { action: { symbol: "〉" } },
      { action: { symbol: "》" } },
    ],
  },
  [name.buttonName.jButton] +: {
    selectedIndex: 1,
    symbolWidth: defaultSymbolWidth,
    actions: [
      { action: { symbol: "＃" } },
      { action: { symbol: "#" } },
    ],
  },
  [name.buttonName.kButton] +: {
    selectedIndex: 5,
    symbolWidth: defaultSymbolWidth,
    actions: [
      { action: { symbol: "¢" } },
      { action: { symbol: "฿" } },
      { action: { symbol: "€" } },
      { action: { symbol: "£" } },
      { action: { symbol: "¥" } },
      { action: { symbol: "$" } },
    ],
  },
  [name.buttonName.lButton] +: {
    selectedIndex: 2,
    symbolWidth: defaultSymbolWidth,
    actions: [
      { action: { symbol: "§" } },
      { action: { symbol: "＆" } },
      { action: { symbol: "&" } },
    ],
  },
  [name.buttonName.zButton] +: {
    selectedIndex: 2,
    symbolWidth: defaultSymbolWidth,
    actions: [
      { action: { symbol: "°" } },
      { action: { symbol: "•" } },
      { action: { symbol: "·" } },
    ],
  },
  [name.buttonName.xButton] +: {
    selectedIndex: 0,
    symbolWidth: defaultSymbolWidth,
    actions: [
      { action: { symbol: "「" } },
      { action: { symbol: "『" } },
    ],
  },
  [name.buttonName.cButton] +: {
    selectedIndex: 0,
    symbolWidth: defaultSymbolWidth,
    actions: [
      { action: { symbol: "」" } },
      { action: { symbol: "』" } },
    ],
  },
},



}