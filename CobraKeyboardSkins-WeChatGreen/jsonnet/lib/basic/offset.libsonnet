// /lib/basic/offset.libsonnet


local table = {
  cskin: {
    iPhone:{
      portrait: {
        // "工具栏按钮背景偏移": {},
        "工具栏按钮text前景偏移": { y: 0.48 }, 
        // "工具栏按钮SF前景偏移": {y: 0.5},

        // "按键背景偏移": {},
        "按键text前景偏移": {y: 0.52 },
        // "按键SF前景偏移": {},

        "上划前景偏移": { x: 0.78, y: 0.3 },
        "下划前景偏移": { x: 0.5, y: 0.82 },

        // "提示气泡背景偏移": {},
        "提示气泡前景偏移": {y: 0.38},

        // "长按背景偏移": {},
        "长按前景偏移": {y: 0.5},
        // "长按选中背景偏移": {},

        "符号角标前景偏移": { x: 0.78, y: 0.2 },

        "浮动键盘按钮text前景偏移": { y: 0.75 }, 
        "浮动键盘按钮SF前景偏移": { y: 0.45 },
        

      },
      landscape: self.portrait
    },
    iPad: {
      portrait: $.cskin.iPhone.portrait,
      landscape: $.cskin.iPhone.landscape,
      floating: self.portrait,
    }
  },
  hskin: $.cskin {
    iPhone +: {
      portrait +: {
        "提示气泡前景偏移": {y: 0.48},
        "符号角标前景偏移": { x: 0.68, y: 0.35 },
        "浮动键盘按钮SF前景偏移": { y: 0.4 },
        "浮动键盘按钮text前景偏移": { y: 0.82 }, 
      }
    }
  }
};


function(offsetName, app="cskin", device="iPhone", orientation="portrait")

  std.get(
    table[app][device][orientation],
    offsetName,
    {}
  )