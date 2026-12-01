// lib/templates/fileImage.libsonnet


local name = (import '../imports.libsonnet').name;



local backgroundStyle = {
  // "键盘区背景" : {
  //   normalImage: { file: "anjian26", image: "IMG1" },
  // },
  // "预编辑区背景" : {
  //   normalImage: { file: "anjian26", image: "IMG1" },
  // },
  // "工具栏区背景" : {
  //   normalImage: { file: "anjian26", image: "IMG1" },
  // },
  // "26键字母键背景" : {
  //   normalImage: { file: "anjian26", image: "IMG1" },
  //   highlightImage: { file: "anjian26", image: "IMG2" }, 
  //   insets:{},
  //   contentMode: "scaleToFill" // scaleToFill/scaleAspectFill/scaleAspectFit/center/
  // },
  // "26键功能键背景" : {
  //   normalImage: { file: "anjian26", image: "IMG1" },
  //   highlightImage: { file: "anjian26", image: "IMG2" }, 
  // },
  // "26键蓝色键背景" : {
  //   normalImage: { file: "anjian26", image: "IMG1" },
  //   highlightImage: { file: "anjian26", image: "IMG2" }, 
  // },
  "提示背景" : {
    normalImage: { file: "hint", image: "IMG1" },
    contentMode: "scaleAspectFill",
    targetScale: 0.8,
  }, 
  "长按背景" : {
    normalImage: { file: "hold", image: "IMG1" },
    targetScale: {x: 0.93, y: 0.79},
  },
  // "长按选中背景" : {
  //   normalImage: { file: "anjian26", image: "IMG1" },
  // },
  // "纵向一级分类列表选中背景" : {
  //   normalImage: { file: "anjian26", image: "IMG1" },
  // },
  // "纵向一级分类列表背景" : {
  //   normalImage: { file: "anjian26", image: "IMG1" },
  // },
  // "纵向二级分类列表选中背景" : {
  //   normalImage: { file: "anjian26", image: "IMG1" },
  // },
  // "纵向二级分类列表背景" : {
  //   normalImage: { file: "anjian26", image: "IMG1" },
  // },

};

local extraImageStyle = {

  // "横向候选展开按钮": {
  //   setForegroundImage: {
  //     normalImage: { file: "letter", image: "IMG36" },
  //     highlightImage: { file: "letter", image: "IMG36" },
  //   },
  // },
  // "纵向候选收起按钮": {
  //   setForegroundImage: {
  //     normalImage: { file: "letter", image: "IMG36" },
  //     highlightImage: { file: "letter", image: "IMG36" },
  //   },
  // },
  // "预测关闭按钮": {
  //   setForegroundImage: {
  //     normalImage: { file: "letter", image: "IMG36" },
  //     highlightImage: { file: "letter", image: "IMG36" },
  //   },
  // },
  "comma按钮前景": {
    setForegroundImage: {
      normalImage: { file: "comma", image: "IMG1" },
      highlightImage: { file: "comma", image: "IMG1" },
    },
  },
  "工具栏主按钮前景": {
    setForegroundImage: {
      insets: { top: 3, bottom: 3, left: 5, right: 5 },
      normalImage: { file: "logo", image: "IMG1" },
      highlightImage: { file: "logo", image: "IMG1" },
    },
  },
  // "工具栏收起按钮前景": {
  //   setForegroundImage: {
  //     insets: { top: 3, bottom: 3, left: 5, right: 5 },
  //     normalImage: { file: "logo", image: "IMG1" },
  //     highlightImage: { file: "logo", image: "IMG1" },
  //   },
  // },
  // "纵向候选列表底部PageUp按钮" : {
  //   setBackgroundImage: {
  //     insets: { top: 3, bottom: 3, left: 5, right: 5 },
  //     normalImage: { file: "logo", image: "IMG1" },
  //     highlightImage: { file: "logo", image: "IMG1" },
  //   },
  //   setForegroundImage: {},
  // },
  // "纵向候选列表底部PageDown按钮" : {
  //   setBackgroundImage: {
  //     normalImage: { file: "logo", image: "IMG1" },
  //     highlightImage: { file: "logo", image: "IMG1" },
  //   },
  // },
  // "纵向候选列表底部Return按钮" : {
  //   setBackgroundImage: {
  //     normalImage: { file: "logo", image: "IMG1" },
  //     highlightImage: { file: "logo", image: "IMG1" },
  //   },
  // },
  // "纵向候选列表底部Backspace按钮" : {
  //   setBackgroundImage: {
  //     normalImage: { file: "logo", image: "IMG1" },
  //     highlightImage: { file: "logo", image: "IMG1" },
  //   },
  // },
};

local defaultOffset = {
  targetScale: {}, // 仓专用
  center: {},
};

local buttonImageStyle = {
  // [name.layoutName.pinyin_26]: {
  //   [name.buttonName.qButton] +: { 
  //     setForegroundImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setUppercasedImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setCapsLockedImage: self.setUppercasedImage,
  //     hintForegroundStyle: {
  //       normalImage: { file: "letter", image: "IMG36" }
  //     },
  //     setBackgroundImage: backgroundStyle["26键字母背景"],
  //   },
  //   [name.buttonName.wButton] +: { 
  //     setForegroundImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setUppercasedImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setCapsLockedImage: self.setUppercasedImage,
  //     hintForegroundStyle: {
  //       normalImage: { file: "letter", image: "IMG36" }
  //     },
  //     setBackgroundImage: backgroundStyle["26键字母背景"],
  //   },
  //   [name.buttonName.eButton] +: { 
  //     setForegroundImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setUppercasedImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setCapsLockedImage: self.setUppercasedImage,
  //     hintForegroundStyle: {
  //       normalImage: { file: "letter", image: "IMG36" }
  //     },
  //     setBackgroundImage: backgroundStyle["26键字母背景"],
  //   },
  //   [name.buttonName.rButton] +: { 
  //     setForegroundImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setUppercasedImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setCapsLockedImage: self.setUppercasedImage,
  //     hintForegroundStyle: {
  //       normalImage: { file: "letter", image: "IMG36" }
  //     },
  //     setBackgroundImage: backgroundStyle["26键字母背景"],
  //   },
  //   [name.buttonName.tButton] +: { 
  //     setForegroundImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setUppercasedImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setCapsLockedImage: self.setUppercasedImage,
  //     hintForegroundStyle: {
  //       normalImage: { file: "letter", image: "IMG36" }
  //     },
  //     setBackgroundImage: backgroundStyle["26键字母背景"],
  //   },
  //   [name.buttonName.yButton] +: { 
  //     setForegroundImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setUppercasedImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setCapsLockedImage: self.setUppercasedImage,
  //     hintForegroundStyle: {
  //       normalImage: { file: "letter", image: "IMG36" }
  //     },
  //     setBackgroundImage: backgroundStyle["26键字母背景"],
  //   },
  //   [name.buttonName.uButton] +: { 
  //     setForegroundImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setUppercasedImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setCapsLockedImage: self.setUppercasedImage,
  //     hintForegroundStyle: {
  //       normalImage: { file: "letter", image: "IMG36" }
  //     },
  //     setBackgroundImage: backgroundStyle["26键字母背景"],
  //   },
  //   [name.buttonName.iButton] +: { 
  //     setForegroundImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setUppercasedImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setCapsLockedImage: self.setUppercasedImage,
  //     hintForegroundStyle: {
  //       normalImage: { file: "letter", image: "IMG36" }
  //     },
  //     setBackgroundImage: backgroundStyle["26键字母背景"],
  //   },
  //   [name.buttonName.oButton] +: { 
  //     setForegroundImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setUppercasedImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setCapsLockedImage: self.setUppercasedImage,
  //     hintForegroundStyle: {
  //       normalImage: { file: "letter", image: "IMG36" }
  //     },
  //     setBackgroundImage: backgroundStyle["26键字母背景"],
  //   },
  //   [name.buttonName.pButton] +: { 
  //     setForegroundImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setUppercasedImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setCapsLockedImage: self.setUppercasedImage,
  //     hintForegroundStyle: {
  //       normalImage: { file: "letter", image: "IMG36" }
  //     },
  //     setBackgroundImage: backgroundStyle["26键字母背景"],
  //   },
  //   [name.buttonName.aButton] +: { 
  //     setForegroundImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setUppercasedImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setCapsLockedImage: self.setUppercasedImage,
  //     hintForegroundStyle: {
  //       normalImage: { file: "letter", image: "IMG36" }
  //     },
  //     setBackgroundImage: backgroundStyle["26键字母背景"],
  //   },
  //   [name.buttonName.sButton] +: { 
  //     setForegroundImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setUppercasedImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setCapsLockedImage: self.setUppercasedImage,
  //     hintForegroundStyle: {
  //       normalImage: { file: "letter", image: "IMG36" }
  //     },
  //     setBackgroundImage: backgroundStyle["26键字母背景"],
  //   },
  //   [name.buttonName.dButton] +: { 
  //     setForegroundImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setUppercasedImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setCapsLockedImage: self.setUppercasedImage,
  //     hintForegroundStyle: {
  //       normalImage: { file: "letter", image: "IMG36" }
  //     },
  //     setBackgroundImage: backgroundStyle["26键字母背景"],
  //   },
  //   [name.buttonName.fButton] +: { 
  //     setForegroundImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setUppercasedImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setCapsLockedImage: self.setUppercasedImage,
  //     hintForegroundStyle: {
  //       normalImage: { file: "letter", image: "IMG36" }
  //     },
  //     setBackgroundImage: backgroundStyle["26键字母背景"],
  //   },
  //   [name.buttonName.gButton] +: { 
  //     setForegroundImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setUppercasedImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setCapsLockedImage: self.setUppercasedImage,
  //     hintForegroundStyle: {
  //       normalImage: { file: "letter", image: "IMG36" }
  //     },
  //     setBackgroundImage: backgroundStyle["26键字母背景"],
  //   },
  //   [name.buttonName.hButton] +: { 
  //     setForegroundImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setUppercasedImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setCapsLockedImage: self.setUppercasedImage,
  //     hintForegroundStyle: {
  //       normalImage: { file: "letter", image: "IMG36" }
  //     },
  //     setBackgroundImage: backgroundStyle["26键字母背景"],
  //   },
  //   [name.buttonName.jButton] +: { 
  //     setForegroundImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setUppercasedImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setCapsLockedImage: self.setUppercasedImage,
  //     hintForegroundStyle: {
  //       normalImage: { file: "letter", image: "IMG36" }
  //     },
  //     setBackgroundImage: backgroundStyle["26键字母背景"],
  //   },
  //   [name.buttonName.kButton] +: { 
  //     setForegroundImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setUppercasedImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setCapsLockedImage: self.setUppercasedImage,
  //     hintForegroundStyle: {
  //       normalImage: { file: "letter", image: "IMG36" }
  //     },
  //     setBackgroundImage: backgroundStyle["26键字母背景"],
  //   },
  //   [name.buttonName.lButton] +: { 
  //     setForegroundImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setUppercasedImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setCapsLockedImage: self.setUppercasedImage,
  //     hintForegroundStyle: {
  //       normalImage: { file: "letter", image: "IMG36" }
  //     },
  //     setBackgroundImage: backgroundStyle["26键字母背景"],
  //   },
  //   [name.buttonName.zButton] +: { 
  //     setForegroundImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setUppercasedImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setCapsLockedImage: self.setUppercasedImage,
  //     hintForegroundStyle: {
  //       normalImage: { file: "letter", image: "IMG36" }
  //     },
  //     setBackgroundImage: backgroundStyle["26键字母背景"],
  //   },
  //   [name.buttonName.xButton] +: { 
  //     setForegroundImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setUppercasedImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setCapsLockedImage: self.setUppercasedImage,
  //     hintForegroundStyle: {
  //       normalImage: { file: "letter", image: "IMG36" }
  //     },
  //     setBackgroundImage: backgroundStyle["26键字母背景"],
  //   },
  //   [name.buttonName.cButton] +: { 
  //     setForegroundImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setUppercasedImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setCapsLockedImage: self.setUppercasedImage,
  //     hintForegroundStyle: {
  //       normalImage: { file: "letter", image: "IMG36" }
  //     },
  //     setBackgroundImage: backgroundStyle["26键字母背景"],
  //   },
  //   [name.buttonName.vButton] +: { 
  //     setForegroundImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setUppercasedImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setCapsLockedImage: self.setUppercasedImage,
  //     hintForegroundStyle: {
  //       normalImage: { file: "letter", image: "IMG36" }
  //     },
  //     setBackgroundImage: backgroundStyle["26键字母背景"],
  //   },
  //   [name.buttonName.bButton] +: { 
  //     setForegroundImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setUppercasedImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setCapsLockedImage: self.setUppercasedImage,
  //     hintForegroundStyle: {
  //       normalImage: { file: "letter", image: "IMG36" }
  //     },
  //     setBackgroundImage: backgroundStyle["26键字母背景"],
  //   },
  //   [name.buttonName.nButton] +: { 
  //     setForegroundImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setUppercasedImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setCapsLockedImage: self.setUppercasedImage,
  //     hintForegroundStyle: {
  //       normalImage: { file: "letter", image: "IMG36" }
  //     },
  //     setBackgroundImage: backgroundStyle["26键字母背景"],
  //   },
  //   [name.buttonName.mButton] +: { 
  //     setForegroundImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setUppercasedImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setCapsLockedImage: self.setUppercasedImage,
  //     hintForegroundStyle: {
  //       normalImage: { file: "letter", image: "IMG36" }
  //     },
  //     setBackgroundImage: backgroundStyle["26键字母背景"],
  //   },


  //   [name.buttonName.shiftButton] +: { 
  //     setForegroundImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setUppercasedImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //     setCapsLockedImage: self.setUppercasedImage,
  //     hintForegroundStyle: {
  //       normalImage: { file: "letter", image: "IMG36" }
  //     },
  //     setBackgroundImage: backgroundStyle["26键字母背景"],
  //   },
  //   [name.buttonName.backspaceButton] +: { 
  //     setForegroundImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //   },
  //   [name.buttonName.ottButton] +: { 
  //     setForegroundImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //   },
  //   [name.buttonName.spaceButton] +: { 
  //     setForegroundImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //   },
  //   [name.buttonName.enterButton] +: { 
  //     setForegroundImage: {
  //       normalImage: { file: "letter", image: "IMG36" },
  //       highlightImage: { file: "letter", image: "IMG36" },
  //       targetScale: defaultOffset.targetScale,
  //       center: defaultOffset.center
  //     },
  //   },

  // },
  
  
};


local commentImageStyle(styleName) = std.get(backgroundStyle + extraImageStyle, styleName, {});

{
  commentImageStyle: commentImageStyle,
  buttonImageStyle: buttonImageStyle
}