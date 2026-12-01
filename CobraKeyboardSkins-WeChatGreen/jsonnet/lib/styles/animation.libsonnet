// lib/effects/animation.libsonnet

// cskin可选动画
local cskinAnimation = {

  // 放大或缩小的动画
  scaleAnimation : {
    animationType: "scale",
    isAutoReverse: true,
    scale: 0.87,
    pressDuration: 40,
    releaseDuration: 80
  },

  // // 用于替代 apng 图片类型的动画
  // cartoonAnimation : {
  //   animationType: "cartoon",
  //   fps: 60,
  //   images: [
  //     std.format("cartoon_%02d.png", i)
  //     for i in std.range(1, 28)
  //   ],
  //   zPosition: "below", // above
  //   // targetScale: { x: 0, y: 0 },
  //   // center: { x: 0, y: 0 },
  // },

  // // 用于替换之前 emit 动画
  // physicsAnimation : {
  //   animationType: "physics",
  //   duration: 600,
  //   randomImage: true,
  //   targetScale: 0.3,
  //   images: [
  //     "01.png",
  //     "02.png"
  //   ],
  //   startPosition: { x: 0, y: 0 },
  //   startRandomPosition: { x: 0, y: 0 },
  //   endPosition: { x: 0, y: -10 },
  //   endRandomPosition: { x: 100, y: 0 },
  //   randomPosition: { x: 0, y: 0 },
  //   useOpacity: true,
  //   startOpacity: 1.0,
  //   endOpacity: 0.1,
  //   useRotation: true,
  //   startAngle: 0,
  //   endAngle: 360,
  //   randomAngle: 50
  // },



  // // ==================变换动画transform====================



  // badgeFloatUp: {
  //   animationType: "transform",
  //   target: "qButtonBadgeForegroundStyle", // 不设target，会和scale动画冲突
  //   trigger: "press",
  //   duration: 200,
  //   delay: 0,
  //   timing: "easeOut",
  //   repeatCount: 1,
  //   autoreverses: false,
  //   restoreOnFinish: true,
  //   holdUntilRelease: false,
  //   releaseDuration: 120,
  //   anchorPoint: { x: 0.5, y: 1.0 },
  //   positionUnit: "point",
  //   startPosition: { x: 0, y: 0 },
  //   endPosition: { x: 0, y: -9 },
  //   startScale: 1.0,
  //   endScale: 1.2,
  //   useRotation: false,
  //   startAngle: 0,
  //   endAngle: 0,
  //   useOpacity: true,
  //   startOpacity: 1.0,
  //   endOpacity: 0.0,
  //   detached: false,
  // },

  // // 保持：按下缩到 85% 并停住，松手用 120ms 弹回
  // capHold: {
  //   animationType: "transform",
  //   target: "mButtonBackgroundStyle",
  //   holdUntilRelease: true,
  //   duration: 80,
  //   releaseDuration: 120,
  //   endScale: 0.85,
  // },

  // // 1. 绕底边缩放，模拟按键被"压下去"
  // pressDown: {
  //   animationType: "transform",
  //   duration: 80,
  //   anchorPoint: { x: 0.5, y: 1.0 },
  //   startScale: 1.0,
  //   endScale: 0.9,
  //   autoreverses: true,
  // },
  
  // // 2. 只让字形轻微下沉，键帽不动
  // glyphSink: {
  //   animationType: "transform",
  //   target: "qButtonForegroundStyle",
  //   duration: 60,
  //   endPosition: { x: 0, y: 2 },
  //   autoreverses: true,
  // },
  
  // // 3. 抬起时角标闪一下
  // badgeBlink: {
  //   animationType: "transform",
  //   target: "qButtonBadgeForegroundStyle",
  //   trigger: "release",
  //   duration: 150,
  //   useOpacity: true,
  //   startOpacity: 0.2,
  //   endOpacity: 1.0,
  // },
  

};

// hskin可选动画
local hskinAnimation = {

  // 仓按键背景动画

  // bounds动画
  animation_bg : [
    {
      type: "bounds",
      duration: 40,
      repeatCount: 1,
      fromScale: 1,
      toScale: 0.87,
    },
    {
      type: "bounds",
      duration: 80,
      repeatCount: 1,
      fromScale: 0.87,
      toScale: 1,
    },
    // // apng 动画
    // {
    //   type: "apng",
    //   file: "apng",
    //   // zPosition: "", // above/below/1/-1
    //   // useCellVisibleSize: false, 
    //   // targetScale: ""
    // },
    // // emit 动画
    // {
    //   type: "emit",
    //   file: ["01", "02", "03", "04"],
    //   duration: 1000,
    //   targetScale: 0.3,
    //   enableRandomImage: true,
    //   randomPositionX: 20,
    //   randomPositionY: 15,
    //   rotationBegin: 0,
    //   rotationEnd: 6.25,
    //   randomRotation: 2,
    //   alphaBegin: 1,
    //   alphaEnd: 0.3
    // }
  ],

  // 仓按键前景动画
  animation_fg : [
    {
      type: "bounds",
      duration: 40,
      repeatCount: 1,
      fromScale: 1,
      toScale: 0.87,
    },
    {
      type: "bounds",
      duration: 80,
      repeatCount: 1,
      fromScale: 0.87,
      toScale: 1,
    },
    // // apng 动画
    // {
    //   type: "apng",
    //   file: "apng",
    //   // zPosition: "", // above/below/1/-1
    //   // useCellVisibleSize: false, 
    //   // targetScale: ""
    // },
    // // emit 动画
    // {
    //   type: "emit",
    //   file: ["01", "02", "03", "04"],
    //   duration: 1000,
    //   targetScale: 0.3,
    //   enableRandomImage: true,
    //   randomPositionX: 20,
    //   randomPositionY: 15,
    //   rotationBegin: 0,
    //   rotationEnd: 6.25,
    //   randomRotation: 2,
    //   alphaBegin: 1,
    //   alphaEnd: 0.3
    // }
  ],

};

local cskinAnimationName = [
  "scaleAnimation",
  // "cartoonAnimation",
  // "physicsAnimation"
  // ...
];
local hskinBackgroundAnimationName = "animation_bg";
local hskinForegroundAnimationName = "animation_fg";

local getAnimMap = function(app="cskin")
  if app == "cskin" then cskinAnimation
  else if app == "hskin" then hskinAnimation
  else error std.format("Unknown app: %s", app);

local getAnimation = function(animationName, app="cskin") {
  [animationName]: std.get(getAnimMap(app), animationName, {})
};

local getAnimKeys = function(keyList, app="cskin")
  local allKeys = std.objectFields(getAnimMap(app));
  local targetKeys = if std.isString(keyList) then [keyList] 
    else if std.isArray(keyList) then keyList 
    else error "keyList参数错误";
  [k for k in targetKeys if std.member(allKeys, k)];



{
  cskinAnimationName: cskinAnimationName,
  hskinBackgroundAnimationName:hskinBackgroundAnimationName,
  hskinForegroundAnimationName: hskinForegroundAnimationName,

  cskinAnimation: cskinAnimation,
  hskinAnimation: hskinAnimation,
  
  getAnimMap: getAnimMap,
  getAnimation: getAnimation,
  getAnimKeys: getAnimKeys,
}




