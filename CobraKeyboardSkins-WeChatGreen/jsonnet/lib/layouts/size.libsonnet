// lib/layouts/size.libsonnet
// 默认available, 支持百分比percentage, 浮点, 字符串1/4, 85/375

local isLandscapeSplitScreenLayout= (import '../imports.libsonnet').other.isLandscapeSplitScreenLayout;

local table = {
  iPhone: {
    portrait: {
      default: { size: { width: { percentage: "0.1" } }}, 
      t9Key: { size: { width: "1/3" }},

      hintStyleSize: { size: { width: 48, height: 48 }},
      hintStyleFirstRowSize: { size: { width: 42, height: 42 }},
      hintSymbolsSize: { size: { width: 40, height: 48 }},
      hintSymbolsFirstRowSize: { size: { width: 40, height: 45 }},

      candidateStateButtonSize: {size: { width: 45} },
      verticalLastRowStyleSize: {size: { height: 48} },
      toolbarButtonSize: {size: { width: "1/8" } },

      aButton: {size: { width: { percentage: "0.15" } }, bounds: { width: "0.1/0.15", alignment: "right" }},
      lButton: {size: { width: { percentage: "0.15" } }, bounds: { width: "0.1/0.15", alignment: "left" }},
      funcButton +: { size: { width: { percentage: "0.1" } } },

      pinyin_26_shiftButton: {size: { width: { percentage: "0.15" } }, bounds: { width: "0.13/0.15", alignment: "left" }},
      pinyin_26_backspaceButton: {size: { width: { percentage: "0.15" } }, bounds: { width: "0.13/0.15", alignment: "right" }},
      pinyin_26_ottButton: { size: { width: { percentage: "0.2" } }},
      pinyin_26_toggle_LButton: { size: { width: { percentage: "0.1" } }},
      pinyin_26_spaceButton: { size: { width: "available" }},
      pinyin_26_toggle_RButton: { size: { width: { percentage: "0.11" } }},
      pinyin_26_enterButton: { size: { width: { percentage: "0.215" } }},

      symbolic_26_shiftButton: {size: { width: { percentage: "0.14" } }, bounds: { width: "0.13/0.14", alignment: "left" } },
      symbolic_26_backspaceButton: {size: { width: { percentage: "0.14" } }, bounds: { width: "0.13/0.14", alignment: "right" } },
      symbolic_26_ottButton: { size: { width: { percentage: "0.15" } } },
      symbolic_26_lastRowKey: { size: { width: { percentage: "0.12" } } },

      pinyin_t9_ottButton: { size: { height: "1/4" }},
      pinyin_t9_backspaceButton: { size: { height: "1/4" }},
      pinyin_t9_spaceButton: { size: { width: "3/5" }},

    },
    landscape: 
      if !isLandscapeSplitScreenLayout then 
        self.portrait {
          toolbarButtonSize +: {size: { width: "1/15" } },
          pinyin_26_enterButton +: { size: { width: { percentage: "0.2" } }},
        }
      else // 横屏两分模式下参数
        self.portrait {
          default +: {size: { width: { percentage: "0.186" } }}, 
          toolbarButtonSize +: {size: { width: "1/15" } },

          pinyin_26_shiftButton +: {size: { width: { percentage: "0.256" } } },
          pinyin_26_backspaceButton +: {size: { width: { percentage: "0.256" } } },
          pinyin_26_ottButton +: { size: { width: { percentage: "0.35" } }},
          pinyin_26_toggle_LButton +: { size: { width: { percentage: "0.176" } }},
          pinyin_26_spaceButton +: { size: { width: "available" }},
          pinyin_26_toggle_RButton +: { size: { width: { percentage: "0.186" } }},
          pinyin_26_enterButton +: { size: { width: { percentage: "0.35" } }},

          aButton +: {size: { width: { percentage: "0.256" } }, bounds: { width: "0.73/1", alignment: "right" }},
          lButton +: {size: { width: { percentage: "0.256" } }, bounds: { width: "0.73/1", alignment: "left" }},
          tButton +: {size: { width: { percentage: "0.256" } }, bounds: { width: "0.73/1", alignment: "left" }},
          yButton +: {size: { width: { percentage: "0.256" } }, bounds: { width: "0.73/1", alignment: "right" }},
          funcButton +: { size: { width: { percentage: "0.18" } } },

          symbolic_26_shiftButton +: {size: { width: { percentage: "0.3" } } },
          symbolic_26_backspaceButton +: {size: { width: { percentage: "0.3" } } },
          symbolic_26_ottButton +: { size: { width: { percentage: "0.3" } } },
          symbolic_26_lastRowKey +: { size: { width:  "available" } },

        }
  },

  iPad: {
    portrait: $.iPhone.portrait,
    landscape: $.iPhone.landscape,
    floating: self.portrait,
  }};




function(sizeName, device, orientation, default={ size: { width: "available" }})
  std.get(table[device][orientation], sizeName, default)
