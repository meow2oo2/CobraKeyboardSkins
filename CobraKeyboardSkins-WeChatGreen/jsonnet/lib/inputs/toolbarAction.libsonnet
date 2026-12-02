//lib/inputs/toolbarAction.libsonnet
local name = import "name.libsonnet";
local actions = import "functionList.libsonnet";

{
  // 这里填 0 时，屏蔽工具栏按钮
  toolbarButtonCount:: 5,

  list(app, layout):
    local keys = actions(app);
    local list = if app == "cskin" then {
      [name.layoutName.pinyin_26]: [
        keys["主菜单"],  //左1
        keys["收起"],    //右1
        keys["app跳转"],
        keys["常用语"],
        keys["剪贴板"],
        keys["脚本"],
        keys["表情"],
        keys["符号"],
        keys["符号栏"],
        keys["预测"],
        keys["右手模式"],
        keys["左手模式"],
        keys["性能"],
        keys["命令"],
        keys["选单"],
        keys["简繁"],
        keys["中英"],
      ],
      [name.layoutName.alphabetic_26]: self.pinyin_26,
    }
    else {
      [name.layoutName.pinyin_26]: [
        keys["主菜单"],  //左1
        keys["收起"],    //右1
        keys["app跳转"],
        keys["常用语"],
        keys["剪贴板"],
        keys["脚本"],
        keys["表情"],
        keys["选单"],
      ],
      [name.layoutName.alphabetic_26]: self.pinyin_26,
    };
    std.get(list, layout, {})
}
