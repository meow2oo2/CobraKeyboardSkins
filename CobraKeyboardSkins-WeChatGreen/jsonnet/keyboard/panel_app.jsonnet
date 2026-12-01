// keyboard/panel_app.jsonnet 

local Imports = import '../lib/imports.libsonnet'; 
local utils = import "../lib/utils.libsonnet";


function(app, device, orientation, theme)

local _ = utils.makeParamValidator(app, device, orientation, theme);

local functionList = Imports.functionList(app); 

local keys = function(name)
  functionList[name] + { 
    label +: { fontSize: 9, center: if app == "hskin" then {y: 0.84} else {y: 0.78} },
    icon +: { center: if app == "hskin" then {y: 0.4} else {y: 0.42} },
  };

Imports.floatingPanel(app, device, orientation, theme, 
if app == "cskin" then [
  keys("微信"),
  keys("QQ"),
  keys("微博"),
  keys("bilibili"),
  keys("抖音"),
  keys("Telegram"),
  keys("Facebook"),
  keys("YouTube"),
  keys("Instagram"),
  keys("Twitter"),
  keys("支付宝"),
  keys("拼多多"),
  keys("京东"),
  keys("淘宝"),
  keys("美团"),
  keys("转转"),
  keys("得物"),
  keys("盒马"),
  keys("山姆"),
  keys("朴朴"),
  keys("高德"),
  keys("Github"),
  keys("酷狗"),
  keys("小红书"),
  keys("闲鱼"),
  keys("云闪付"),
  keys("Spotify"),
  keys("AppRaven"),
  keys("Scripting"),
  keys("Shadowrochet") + {label +: { fontSize:6}},
] else [
  keys("微信"),
  keys("QQ"),
  keys("微博"),
  keys("bilibili"),
  keys("抖音"),
  keys("支付宝"),
  keys("拼多多"),
  keys("京东"),
  keys("淘宝"),
  keys("美团"),
  keys("高德"),
  keys("Github"),
  keys("酷狗"),
  keys("小红书"),
  keys("闲鱼"),
], row= 3, col= 5, landMaxCols = 5)

+ {
  keyboardStyle +: {
    insets: { top: 5, bottom: 5, left: 5, right: 5 },
  },
  keyboardBackgroundStyle +: 
    (utils.getColor({
      light:{normalColor: "d0d3d9"},
      dark: {normalColor: "1b2c2d"},
    }, theme)
    + {
      cornerRadius: 16,
    }),
  floatingButtonBackgroundStyle +: {
      cornerRadius: 9,
      insets: { top: 3, bottom: 3, left: 3, right: 3 },
    },

  floatTargetScale: if orientation != 'landscape' then { x: 0.75, y: 0.6 } else { x: 0.45, y: 0.8 },
  floatKeyboardAlpha: 0.1,
  floatKeyboardLockedState: false,
}