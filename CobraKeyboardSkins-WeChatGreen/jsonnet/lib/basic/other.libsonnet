// /lib/basic/other.libsonnet


{
  // 是否开启气泡检测与自动位置调整
  checkIfOverflowsParentHeight : true, 

  // 键盘字母大写显示，只对26键拼音键盘生效
  isUppercase : true,

  // 九键是否使用横向拼音列表，开启后不再有预编辑区
  isT9HorizontalSymbols: false,

  // 是否开启横屏键盘两分布局（包括主键盘、26键数字/符号键盘）
  isLandscapeSplitScreenLayout: true,

  // 工具栏风格，可选：case1：滑动列表+不满铺、case2：滑动列表+满铺、case3：普通按键样式+带动画
  toolbarCase: "case1", 

  // 纵向候选面板风格，可选：simple：简约，只有收起按钮，classic：经典，底部四个按钮, default: 内置, 候选字筛选面板
  verticalCandidateType: "simple" ,

  // 数字/符号键盘模式，可选：auto：默认、classic：经典一二级分类、grid26：平铺网格26键
  auxNumOrSymKeyboardMode: "auto",

  // 竖屏拼音键盘显示表情按钮
  needEmojisButtonOfPinyinKeyboard: false,

  // 竖屏拼音键盘显示分号按钮，可选：none：不显示、centerRight：中右、bottomLeft：左下、bottomRight：右下
  // semicolonButtonOfPinyinKeyboard: "none", // 此功能未做

  "背景色通用参数":{
    cornerRadius: 7,
    borderSize: 1,
    shadowRadius: 3,
    shadowOffset: { x: 0, y: 3 },
    shadowOpacity: 0.8,
  },

  "渐变色通用参数": {
    colorGradientType: "axial", // radial, conic
    colorLocation: [0, 1],
    colorStartPoint: { x: 0.5, y: 0 },
    colorEndPoint: { x: 0.5, y: 1 },
  },

  "候选列表其他参数": {
    "横向候选字间隙": 6 , 
    "候选字选中背景圆角": 7,
    "纵向候选列表区域背景圆角": 9,
    "竖屏横向候选显示字数阈值": 8,
    "横屏横向候选显示字数阈值": 15,
    "竖屏纵向候选列表显示行数": 5,
    "横屏纵向候选列表显示行数": 5,
    "竖屏纵向候选列表显示列数": 6,
    "横屏纵向候选列表显示列数": 8,
  },

}










/*

  一些可覆盖预设配置的标识字段：

  light/dark，{}
    当按键使用专用、非图片背景时，传入themeColor会对背景/前景同时生效

  setBackgroundColor/setBackgroundImage, {}
    设定单个按键背景色，两者作用类似，前者优先

  setForegroundColor/setForegroundImage
    设定单个按键前景色，两者作用类似，前者优先
  
  hintForegroundStyle, {}
    设定单个按键气泡前景

*/