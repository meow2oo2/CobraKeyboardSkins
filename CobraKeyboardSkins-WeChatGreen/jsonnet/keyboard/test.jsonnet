// test.libsonnet

// jsonnet .\test.jsonnet -o .\test.yaml -J .

local Imports = import '../lib/imports.libsonnet';
local utils = import "../lib/utils.libsonnet";
local pinyin = import 'pinyin_26.jsonnet';
local panel = import 'panel_menu.jsonnet';
local alphabetic_26 = import 'alphabetic.jsonnet'; 
local pinyin_t9 = import 'pinyin_t9.jsonnet'; 
local symbolic_26 = import 'symbolic_26.jsonnet'; 
local numeric_classic = import 'numeric_classic.jsonnet'; 
local numeric_26 = import 'numeric_26.jsonnet'; 

local app = "hskin";
local device = "iPhone";
local orientation = "portrait";
local theme = "light";

local layoutName = Imports.name.layoutName.pinyin_26;

local name = Imports.name.buttonName;


local params = Imports.action(app,layoutName);
local keyboard = Imports.keyboard.createButtons(app, device, orientation, theme);

// Imports.getHeight(device, orientation, "notToolbar")


// numeric_classic("pinyin26")(app, device, orientation, theme)

panel(app, device, orientation, theme)
// symbolic_26(app, device, orientation, theme)
// Imports.buttonStyle.newHintSymbolsSelectedBackgroundStyle(app, device, orientation, theme)
// alphabetic(app, device, orientation, theme)
// pinyin_t9(app, device, orientation, theme, true)
// symbolic_classic(app, device, orientation, theme)
// Imports.getHeight(device, orientation, "notToolbar")
// Imports.toolbar(app, device, orientation, theme, Imports.toolbarAction[layoutName],needCandidates=true,)
// local params = if name.rimeschemaName.alphabetic_26 != null then Imports.action(app,layoutName)
              //  else  Imports.action(app,layoutName, "symbol");


// Imports.buttonStyle.newSystemButtonForegroundStyle(app, device, orientation, theme, params={text:"1as"})





/*

menu
  键盘设置、App跳转、常用语、性能监控
  剪贴板、脚本、字体管理、键盘菜单、皮肤切换、皮肤编辑、Rime页面、触感反馈

  命令面板、方案切换、方案选单、内嵌开关
  左手模式、右手模式、内置符号、内置表情、应用备份、WiFi传输、Rime同步、Rime部署

skin
  编译调整、划动数据、长按数据、工具栏配置、高度调节
  布局模式、颜色主题、字体大小

ios
  商店、tf、信息、电话、相机
  天气、音乐、提醒事项、备忘录、Safari
  设置、地图、计算器、日历、闹钟

快捷指令

srch 2x5
  谷歌、必应、360、百度、搜狗
  GPT、Gemini、DeepSeek、Kimi、豆包
  GitHub、知乎、B站、抖音、小红书、

app 3x5 
  微信、QQ、微博、bilibili、抖音       Telegram、Facebook、YouTube、Instagram、Twitter
  支付宝、拼多多、京东、淘宝、美团      转转、得物、盒马、山姆、朴朴
  高德、Github、酷狗、小红书、闲鱼     云闪付、Spotify、AppRaven、Scripting、Shadowrochet



*/