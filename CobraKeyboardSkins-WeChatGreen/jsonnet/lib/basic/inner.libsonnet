// /lib/basic/inner.libsonnet


local table = { 
  cskin: {
    iPhone:{
      portrait: {
        "预编辑区内距": { left: 6 },
        // "工具栏区内距": { top: 8, bottom: 4, left: 3, right: 3 },
        // "键盘区内距": { top: 8, bottom: 4, left: 3, right: 3 },

        // "工具栏按钮背景内距": { top: 8, bottom: 0, left: 3, right: 3 },
        // "工具栏按钮前景内距": { top: 8, bottom: 0, left: 3, right: 3 },

        "键盘按键背景内距": { top: 7, bottom: 5, left: 3, right: 3 },
        // "键盘按键前景内距": { top: 8, bottom: 0, left: 3, right: 3 },

        // "提示背景内距": { top: 7, bottom: -7},
        // "提示前景内距": { top: 8, bottom: 0, left: 3, right: 3 },

        "长按符号列表内距": {},
        // "长按背景内距": {},
        "长按选中背景内距": { top: 3, bottom: 3, left: 3, right: 3 }, 

        // "横向候选布局内距": {}, 
        "横向候选列表内距": { top: 6, bottom: 0, left: 2, right: 2 }, 
        "横向候选区域内距": { top: 2, bottom: 1, left: 0, right: 0 },

        // "纵向候选布局内距": {},
        // "纵向候选列表内距": { top: 8, bottom: 0, left: 3, right: 3 }, 
        "纵向候选区域内距": {top: 6, bottom: 6, left: 3, right: 3},

        // "横向划动列表内距": { top: 8, bottom: 0, left: 3, right: 3 },
        // "横向列表选中内距": { top: 8, bottom: 0, left: 3, right: 3 },

        // "一级纵向分类列表内距": { top: 8, bottom: 0, left: 3, right: 3 },
        // "一级纵向分类列表选中内距": { top: 8, bottom: 0, left: 3, right: 3 },
        // "二级纵向分类列表选中内距": { top: 8, bottom: 0, left: 3, right: 3 },

        "浮动键盘区内距": { top: 10, bottom: 25, left: 10, right: 10 },
        "浮动键盘按键背景内距": { top: 10, bottom: 10, left: 10, right: 10 },

      },
      landscape: self.portrait{
        "预编辑区内距" +: { left: 12 },
        "浮动键盘区内距" +: { top: 10, bottom: 10, left: 10, right: 10 },
      }
    },
    iPad: {
      portrait: $.cskin.iPhone.portrait,
      landscape: $.cskin.iPhone.landscape,
      floating: self.portrait,
    },
  },
  hskin: $.cskin {
    iPhone +: {
      portrait +: {
        "长按背景内距": { top: 7, bottom: 5, left: 3, right: 3 }, 
        "长按选中背景内距": { top: 6, bottom: 6, left: 3, right: 3 }, 
        "浮动键盘区内距" +: { top: 6, bottom: 6, left: 6, right: 6 },
        "浮动键盘按键背景内距": { top: 6, bottom: 6, left: 6, right: 6 },
      }
    }
  }
};


function(innerName, app="cskin", device="iPhone", orientation="portrait")

  std.get(
    table[app][device][orientation],
    innerName,
    {}
  )