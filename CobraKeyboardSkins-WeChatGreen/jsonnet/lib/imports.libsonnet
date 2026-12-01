// lib/imports.libsonnet
{
  color : import '../lib/basic/color.libsonnet',
  other : import '../lib/basic/other.libsonnet',
  font : import '../lib/basic/font.libsonnet',
  inner : import '../lib/basic/inner.libsonnet', 
  offset : import '../lib/basic/offset.libsonnet',

  preedit: import "../lib/processors/preeditBlock.libsonnet",  
  toolbar: import "../lib/processors/toolbarBlock.libsonnet",
  keyboard: import "../lib/processors/keyboardBlock.libsonnet",
  floatingPanel: import "../lib/processors/floatingPanel.libsonnet",

  name : import "../lib/inputs/name.libsonnet",
  action : import "../lib/inputs/action.libsonnet",
  swipe : import "../lib/inputs/swipe.libsonnet", 
  hintSymbols : import "../lib/inputs/hintSymbols.libsonnet", 
  functionList : import '../lib/inputs/functionList.libsonnet', 
  toolbarAction : import '../lib/inputs/toolbarAction.libsonnet', 
  dataSource : import '../lib/inputs/dataSource.libsonnet',

  getSize: import "../lib/layouts/size.libsonnet", 
  getHeight: import "../lib/layouts/height.libsonnet",
  getLayout: import "../lib/layouts/layout.libsonnet",

  animation : import "../lib/styles/animation.libsonnet",
  buttonStyle : import "../lib/styles/buttonStyle.libsonnet", 
  dynamicStyle : import "../lib/styles/dynamicStyle.libsonnet",
  fileImage: import '../lib/styles/fileImage.libsonnet',

  notification : import "../lib/styles/notification.libsonnet",
  conditionStyle : import "../lib/styles/conditionStyle.libsonnet",
  javascript : import "../lib/styles/javascript.libsonnet",
  
  pinyinKeyboardType: (import '../main.jsonnet').pinyinKeyboardType,
}