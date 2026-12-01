// lib/layouts/layout.libsonnet

local button = (import '../../imports.libsonnet').name.buttonName;
local other = (import '../../imports.libsonnet').other;

{
  iPhone:{
    portrait: {
      keyboardLayout: [
        {
          HStack: {
            subviews: [
              { Cell: button.qButton },
              { Cell: button.wButton },
              { Cell: button.eButton },
              { Cell: button.rButton },
              { Cell: button.tButton },
              { Cell: button.yButton },
              { Cell: button.uButton },
              { Cell: button.iButton },
              { Cell: button.oButton },
              { Cell: button.pButton }
            ]
          }
        },
        {
          HStack: {
            subviews: [
              { Cell: button.aButton },
              { Cell: button.sButton },
              { Cell: button.dButton },
              { Cell: button.fButton },
              { Cell: button.gButton },
              { Cell: button.hButton },
              { Cell: button.jButton },
              { Cell: button.kButton },
              { Cell: button.lButton },
            ]
          }
        },
        {
          HStack: {
            subviews: [
              { Cell: button.shiftButton },
              { Cell: button.zButton },
              { Cell: button.xButton },
              { Cell: button.cButton },
              { Cell: button.vButton },
              { Cell: button.bButton },
              { Cell: button.nButton },
              { Cell: button.mButton },
              { Cell: button.backspaceButton }
            ]
          }
        },
        {
          HStack: {
            subviews: [
              { Cell: button.ottButton }
            ]
            + (if other.needEmojisButtonOfPinyinKeyboard then [{ Cell: "emojisButton" }] else [])
            + [
              { Cell: button.toggle_LButton },
              { Cell: button.spaceButton },
              { Cell: button.toggle_RButton },
              { Cell: button.enterButton }
            ]
          }
        }
      ]
    },
    landscape: self.portrait // { }
  },
  iPad: {
    portrait: $.iPhone.portrait,
    landscape: $.iPhone.landscape,
    floating: self.portrait,
  },
}