// /lib/basic/color.libsonnet 


local colorStatic = {
  "键盘区背景" : {
    light: { normalColor: "312C2D01" },
    dark:  { normalColor: "2d2c3101" },
  },

  "字母键背景" : {
    light: {
      normalColor: "feffff",
      highlightColor: "00103429",
      normalLowerEdgeColor: "0000004D",
      highlightLowerEdgeColor: "0000004D",
    },
    dark: {
      normalColor: "d1d1d165",
      highlightColor: "ffffff19",
      normalLowerEdgeColor: "00000080",
      highlightLowerEdgeColor: "00000080",
    },
  },

  "功能键背景" : {
    light: {
      normalColor: "00103429",
      highlightColor: "feffff",
      normalLowerEdgeColor: "0000004D",
      highlightLowerEdgeColor: "0000004D",
    },
    dark: {
      normalColor: "ffffff19",
      highlightColor: "d1d1d165",
      normalLowerEdgeColor: "00000080",
      highlightLowerEdgeColor: "00000080",
    },
  },

  "蓝色键背景" : {
    light: {
      normalColor: "23C891",
      highlightColor: "feffff",
      normalLowerEdgeColor: "0000004D",
      highlightLowerEdgeColor: "0000004D",
    },
    dark: {
      normalColor: "23C891",
      highlightColor: "d1d1d165",
      normalLowerEdgeColor: "00000080",
      highlightLowerEdgeColor: "00000080",
    },
  },

  "提示背景" : {
    light: {
      // normalColor: "ffffff03",
      // normalBorderColor: "000000", 
    },
    dark: {
      // normalColor: "00000003",
      // normalBorderColor: "000000", 
    },
  },

  "字母按键前景" : {
    light: {
      normalColor: "000000",
      highlightColor: "000000",
    },
    dark: {
      normalColor: "feffff",
      highlightColor: "feffff",
    },
  },

  "uppercased前景" : self["字母按键前景"],
  "capsLocked前景" : self["字母按键前景"],

  "功能键前景" : {
    light: {
      normalColor: "000000",
      highlightColor: "000000",
    },
    dark: {
      normalColor: "feffff",
      highlightColor: "feffff",
    },
  },

  "蓝色键前景" : {
    light: {
      normalColor: "feffff",
      highlightColor: "000000",
    },
    dark: {
      normalColor: "feffff",
      highlightColor: "feffff",
    },
  },

  "上划前景" : {
    light: {
      normalColor: "433C3C01",
      highlightColor: "433C3C99",
    },
    dark: {
      normalColor: "feffff01",
      highlightColor: "ffffff",
    },
  },

  "下划前景" : {
    light: {
      normalColor: "433C3C01",
      highlightColor: "433C3C99",
    },
    dark: {
      normalColor: "feffff01",
      highlightColor: "ffffff",
    },
  },

  "提示前景" : {
    light: {
      normalColor: "000000",
    },
    dark: {
      normalColor: "ffffff",
    },
  },

  "长按前景" : {
    light: {
      normalColor: "000000",
      highlightColor: "feffff",
    },
    dark: {
      normalColor: "feffff",
      highlightColor: "ffffff",
    },
  },

  "工具栏按钮背景" : {
    light: {
      normalColor: "feffff",
      highlightColor: "00103429",
    },
    dark: {
      normalColor: "ffffff33",
      highlightColor: "d1d1d165",
    },
  },

  "工具栏按钮前景" : {
    light: {
      normalColor: "4F4F4FC4",
      highlightColor: "00B552",
    },
    dark: {
      normalColor: "D2D2D2CC",
      highlightColor: "00E582",
    },
  },

  "浮动键盘图标前景" : {
    light: {
      normalColor: "000000",
      highlightColor: "00B552",
    },
    dark: {
      normalColor: "feffff",
      highlightColor: "00E582",
    },
  },

  "浮动键盘文字前景" : {
    light: {
      normalColor: "575757",
      highlightColor: "00B552",
    },
    dark: {
      normalColor: "feffffcc",
      highlightColor: "00E582",
    },
  },

  "预编辑区前景" : {
    light: {
      normalColor: "000000",
      // textColor: "000000",
    },
    dark: {
      normalColor: "feffff",
      // textColor: "feffff",
    },
  },

  "全半角标前景" : {
    light: {
      normalColor: "57575791",
      highlightColor: "feffff",
    },
    dark: {
      normalColor: "fefefe66",
      highlightColor: "feffff",
    }
  },

  "候选字颜色" : {
    light: {
      highlightBackgroundColor: "FCFFFFE0",
      preferredBackgroundColor: "FCFFFFE0",
      preferredIndexColor: "5f5f5fff",
      preferredTextColor: "00B552FF",
      preferredCommentColor: "505050ff",
      indexColor: "5f5f5fff",
      textColor: "303030ff",
      commentColor: "505050ff",
    },
    dark: {
      highlightBackgroundColor: "d1d1d165",
      preferredBackgroundColor: "d1d1d165",
      preferredIndexColor: "dfdfdfff",
      preferredTextColor: "00E582ff",
      preferredCommentColor: "dfdfdf",
      indexColor: "5c5c5c",
      textColor: "dfdfdf",
      commentColor: "cfcfcf",
    },
  },

  "候选展开收起按钮前景": {
    light: {
      normalColor: "000000",
      highlightColor: "000000",
    },
    dark: {
      normalColor: "feffff",
      highlightColor: "feffff",
    },
  },

  "纵向候选区域样式": {
    light: {
      separatorColor: "ADADAD",
      backgroundColor: "13364800",
    },
    dark: {
      separatorColor: "383838",
      backgroundColor: "00000000",
    },
  },
};



function(colorName, theme, app="cskin")
  local colorKey(c, h) = if app == "hskin" then h else c;
  local dynamicPatches = {
    "长按背景" : {
      light: {
        normalColor: "FCFCFE",
        normalBorderColor: "d2d2d3e6",
        [colorKey("normalShadowColor", "shadowColor")]: "797B7E",
      },
      dark: {
        normalColor: "78797AFC",
        normalBorderColor: "6E6E6E4D",
        [colorKey("normalShadowColor", "shadowColor")]: "00000050", 
      },
    },
    "长按选中背景": {
      light: { [colorKey("highlightColor", "normalColor")]: "23c891" },
      dark:  { [colorKey("highlightColor", "normalColor")]: "23c891" },
    },
  };

  local color = colorStatic + dynamicPatches;

  std.get(
    std.get(color, colorName, error "Unknown colorName"),
    theme,
    error "theme not found: " + theme
  )