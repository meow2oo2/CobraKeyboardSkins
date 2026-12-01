// keyboard/panel_app.jsonnet 

local Imports = import '../lib/imports.libsonnet'; 
local utils = import "../lib/utils.libsonnet";


function(app, device, orientation, theme)

local _ = utils.makeParamValidator(app, device, orientation, theme);

local setCenter = if app == "hskin" then {y: 0.35} else {y: 0.5} ;

Imports.floatingPanel(app, device, orientation, theme, 
[
  // 第一行：7、8、9、%、退格
  {action: { character: "7" }, label: {text: '7', center: setCenter}},
  {action: { character: "8" }, label: {text: '8', center: setCenter}},
  {action: { character: "9" }, label: {text: '9', center: setCenter}},
  {action: { character: "!" }, label: {systemImageName: "exclamationmark", fontSize: 18}},
  {action: "backspace", label: {systemImageName: "delete.left", fontSize: 18}},
  
  // 第二行：4、5、6、*、/
  {action: { character: "4" }, label: {text: '4', center: setCenter}},
  {action: { character: "5" }, label: {text: '5', center: setCenter}},
  {action: { character: "6" }, label: {text: '6', center: setCenter}},
  {action: { character: "*" }, label: {systemImageName: "multiply"}},
  {action: { character: "/" }, label: {systemImageName: "divide"}},
  
  // 第三行：1、2、3、+、-
  {action: { character: "1" }, label: {text: '1', center: setCenter}},
  {action: { character: "2" }, label: {text: '2', center: setCenter}},
  {action: { character: "3" }, label: {text: '3', center: setCenter}},
  {action: { character: "+" }, label: {systemImageName: "plus"}},
  {action: { character: "-" }, label: {systemImageName: "minus"}},
  
  // 第四行：0、.、空格、=、AC
  {action: Imports.name.calculator, label: {text: 'AC', fontSize: 18, 
    center: if app == "hskin" then {y: 0.44} else {y: 0.5}}},
  {action: { character: "0" }, label: {text: '0', center: setCenter}},
  {action: { character: "." }, label: {text: '.', center: setCenter}},
  {action: "space", label: {systemImageName: "space", fontSize: 18}},
  {action: { character: "=" }, label: {systemImageName: "equal"}},
], row= 4, col= 5, layoutMode="case1",  needIconStyle=false)


+ {
  keyboardStyle +: {
    insets: { top: 6, bottom: 6, left: 6, right: 6 },
  },
  keyboardBackgroundStyle +: 
    (utils.getColor({
      light:{
        normalColor: "d0d3d9",
        normalBorderColor: "57575765",
        borderSize: 0.5
      },
      dark: {normalColor: "1b2c2d"},
    }, theme)
    + {
      cornerRadius: 16,
    }),
  floatingButtonBackgroundStyle +: {
      cornerRadius: 7,
      insets: { top: 2, bottom: 2, left: 2, right: 2 },
    },

  floatTargetScale: if orientation != 'landscape' then { x: 0.75, y: 0.6 } else { x: 0.45, y: 0.8 },
  floatKeyboardAlpha: 0.1,
  floatKeyboardLockedState: true,
}