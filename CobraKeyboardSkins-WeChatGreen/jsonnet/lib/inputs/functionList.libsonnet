//lib/inputs/functionList.libsonnet

local name = import "name.libsonnet";
local fileImage = (import "../imports.libsonnet").fileImage;


function(app) 

local getInput(c, h) = if app=="hskin" then h else c;

{
  ["主菜单"]:
    { 
      action: { floatKeyboardType: "panel_menu" },
      icon: fileImage.commentImageStyle("工具栏主按钮前景").setForegroundImage
    },
  ["收起"]:
    { 
      action: "dismissKeyboard",
      icon: { systemImageName: "chevron.down" } 
    },
  ["app跳转"]:
    { 
      action: { floatKeyboardType: "panel_app" }, 
      icon: {systemImageName: "link" } ,
      label: { text: "app跳转" }
    },
  ["符号栏"]:
    { 
      action: { shortcutCommand: "#toggleSymbolBar" }, 
      icon: { systemImageName: "list.bullet.below.rectangle" } ,
      label: { text: "符号栏" }
    },
  ["split"]:
    { 
      action: { shortcutCommand: "#toggleSplitState" }, 
      dynamicConfig: "splitStateDynamicConfig",
      dynamicStyle: "splitStateDynamicStyle",
      label: { text: "split" }
    },
  ["常用语"]:
    { 
      action: { shortcutCommand: "#showPhraseView" }, 
      icon: {systemImageName: "cube", highlightSystemImageName: 'cube.fill' },
      label: { text: "常用语" }
    },
  ["剪贴板"]:
    { 
      action: { shortcutCommand: "#showPasteboardView" }, 
      icon: { systemImageName: "clipboard" } ,
      label: { text: "剪贴板" }
    },
  ["脚本"]:
    { 
      action: { shortcutCommand: "#toggleScriptView" }, 
      icon: { systemImageName: "function" } ,
      label: { text: "脚本" }
    },
  ["表情"]:
    { 
      action: getInput({keyboardType: "emojis"}, {keyboardType: "emojis_classic"}), 
      icon: { systemImageName: "pawprint", highlightSystemImageName: 'pawprint.fill'  } ,
      label: { text: "内置表情" }
    },
  ["右手模式"]:
    { 
      action: { shortcutCommand: "#右手模式" }, 
      icon: { systemImageName: "keyboard.onehanded.right" } ,
      label: { text: "右手模式" }
    },
  ["左手模式"]:
    { 
      action: { shortcutCommand: "#左手模式" }, 
      icon: { systemImageName: "keyboard.onehanded.left" } ,
      label: { text: "左手模式" }
    },
  ["选单"]:
    { 
      action: { shortcutCommand: "#RimeSwitcher" }, 
      icon: { systemImageName: "switch.2" } ,
      label: { text: "SWitcher" }
    },
  ["简繁"]:
    { 
      action: { shortcutCommand: "#简繁切换" },
      dynamicConfig: "s2tToggleForegroundStyleDynamicConfig",
      dynamicStyle: "s2tToggleForegroundStyleDynamicStyle",
      label: { text: "简繁切换" }
    },
  ["中英"]:
    { 
      action: { shortcutCommand: "#中英切换" },
      dynamicConfig: "c2eToggleForegroundStyleDynamicConfig",
      dynamicStyle: "c2eToggleForegroundStyleDynamicStyle",
      label: { text: "中英切换" }
    },
  ["预测"]:
    { 
      action: getInput(
        {rimeOption: name.rimeOptionName.prediction}, 
        {sendKeys: name.sendKeys.prediction}
      ),
      dynamicConfig: "predictionToggleForegroundStyleDynamicConfig",
      dynamicStyle: "predictionToggleForegroundStyleDynamicStyle",
      label: { text: "开启预测" }
    },
  ["快符"]:
    { 
      action: name.quickSym,
      icon: { systemImageName: 'bolt', },
    },
  ["性能"]:
    {
      action: { shortcutCommand: '#keyboardPerformance' },
      icon: { systemImageName: "speedometer" },
      label: { text: "键盘性能" }
    },
  ["方案切换"]:
    {
      action: { shortcutCommand: '#方案切换' },
      icon: { systemImageName: "list.bullet.rectangle" },
      label: { text: "方案切换" }
    },
  ["皮肤"]:
    {
      action: getInput(
        { openURL: 'hamster3://com.ihsiao.apps.hamster3/keyboardSkins' },
        { openURL: 'hamster://dev.fuxiao.app.hamster/keyboardSkins' }
      ),
      icon: { systemImageName: "tshirt" },
      label: { text: "皮肤切换" }
    },
  ["部署"]:
    {
      action: getInput(
        { openURL: 'hamster3://com.ihsiao.apps.hamster3/rime?action=deploy' },
        { openURL: 'hamster://dev.fuxiao.app.hamster/rime' }
      ),
      icon: { systemImageName: "slider.horizontal.2.arrow.trianglehead.counterclockwise" },
      label: { text: "Rime部署" }
    },
  ["内嵌"]:
    {
      action: { shortcutCommand: '#toggleEmbeddedInputMode' },
      icon: { systemImageName: "square.and.pencil" },
      label: { text: "开启内嵌" }
    },
  ["命令"]:
    {
      action: { shortcutCommand: '#toggleCommandView' },
      icon: { systemImageName: "terminal" },
      label: { text: "命令面板" }
    },
  ["菜单"]:
    {
      action: { shortcutCommand: '#keyboardMenu' },
      icon: { systemImageName: "menubar.dock.rectangle" },
      label: { text: "键盘菜单" }
    },
  ["符号"]:
    {
      action: getInput({ keyboardType: 'symbolic', }, {keyboardType: 'symbolic_classic'}),
      icon: { systemImageName: "plus.forwardslash.minus" },
      label: { text: "内置符号" }
    },
  ["剪切"]:
    {
      action: getInput(
        {
          combine: [
            { shortcutCommand: '#selectText' },
            { shortcutCommand: '#cut' }
          ]
        },
        {shortcutCommand: '#剪切' } 
      ),
      icon: { systemImageName: "scissors" },
    },
  ["粘贴"]:
    {
      action: getInput(
        { shortcutCommand: '#paste' },
        { shortcutCommand: '#粘贴' }
      ),
      icon: { systemImageName: "doc.on.clipboard" },
    },
  ["复制"]:
    {
      action: getInput(
        {
          combine: [
            { shortcutCommand: '#selectText' },
            { shortcutCommand: '#copy' }
          ]
        },
        { shortcutCommand: '#复制' }
      ),
      icon: { systemImageName: "doc.on.doc" },
    },
  ["skin编辑"]:
    {
      action: { floatKeyboardType: "panel_skin" },
      icon: { systemImageName: "wand.and.stars"},
      label: { text: "皮肤编辑" }
    },
  ["app首页"]:
    { 
      action: getInput("settings", "systemSettings"),
      icon: { systemImageName: "slider.horizontal.3"} ,
      label: { text: "首页" }
    },
  ["Rime页面"]:
    {
      action: getInput(
        { openURL: 'hamster3://com.ihsiao.apps.hamster3/rime' },
        { openURL: 'hamster://dev.fuxiao.app.hamster/rime' }
      ),
      icon: { systemImageName: "r.square.on.square" },
      label: { text: "Rime页面" }
    },
  ["键盘设置"]:
    {
      action: getInput(
        { openURL: 'hamster3://com.ihsiao.apps.hamster3/keyboardSettings' },
        { openURL: 'hamster://dev.fuxiao.app.hamster/keyboardSettings' }
      ),
      icon: { systemImageName: "keyboard" },
      label: { text: "键盘设置" }
    },
  ["触感反馈"]:
    {
      action: getInput(
        { openURL: 'hamster3://com.ihsiao.apps.hamster3/feedback' },
        { openURL: 'hamster://dev.fuxiao.app.hamster/feedback' }
      ),
      icon: { systemImageName: "waveform" },
      label: { text: "触感反馈" }
    },
  ["备份"]:
    {
      action: getInput(
        { openURL: 'hamster3://com.ihsiao.apps.hamster3/backup' },
        { openURL: 'hamster://dev.fuxiao.app.hamster/backup' }
      ),
      icon: { systemImageName: "arrow.triangle.2.circlepath.icloud" },
      label: { text: "备份" }
    },
  ["WiFi传输"]:
    {
      action: getInput(
        { openURL: 'hamster3://com.ihsiao.apps.hamster3/wifi' },
        { openURL: 'hamster://dev.fuxiao.app.hamster/uploadInputSchema' }
      ),
      icon: { systemImageName: "wifi" },
      label: { text: "WiFi传输" }
    },
  ["同步"]:
    {
      action: { openURL: 'hamster3://com.ihsiao.apps.hamster3/rime?action=sync' },
      icon: { systemImageName: "arrow.triangle.2.circlepath" },
      label: { text: "Rime同步" }
    },
  ["主文件"]:
    {
      action: { openURL: 'hamster3://com.ihsiao.apps.hamster3/finder?action=openSkinsFile&fileURL=jsonnet/main.jsonnet' },
      icon: { systemImageName: "doc.badge.gearshape" },
      label: { text: "主文件" }
    },
  ["划动数据"]:
    {
      action: { openURL: 'hamster3://com.ihsiao.apps.hamster3/finder?action=openSkinsFile&fileURL=jsonnet/lib/inputs/swipe.libsonnet' },
      icon: { systemImageName: "hand.draw" },
      label: { text: "划动数据" }
    },
  ["长按数据"]:
    {
      action: { openURL: 'hamster3://com.ihsiao.apps.hamster3/finder?action=openSkinsFile&fileURL=jsonnet/lib/inputs/hintSymbols.libsonnet' },
      icon: { systemImageName: "hand.tap" },
      label: { text: "长按数据" }
    },
  ["工具栏配置"]:
    {
      action: { openURL: 'hamster3://com.ihsiao.apps.hamster3/finder?action=openSkinsFile&fileURL=jsonnet/lib/inputs/toolbarAction.libsonnet' },
      icon: { systemImageName: "rectangle.grid.2x2" },
      label: { text: "工具栏配置" }
    },
  ["高度调节"]:
    {
      action: { openURL: 'hamster3://com.ihsiao.apps.hamster3/finder?action=openSkinsFile&fileURL=jsonnet/lib/layouts/height.libsonnet' },
      icon: { systemImageName: "arrow.up.and.down" },
      label: { text: "高度调节" }
    },
  ["布局模式"]:
    {
      action: { openURL: 'hamster3://com.ihsiao.apps.hamster3/finder?action=openSkinsFile&fileURL=jsonnet/lib/basic/other.libsonnet' },
      icon: { systemImageName: "rectangle.split.2x1" },
      label: { text: "布局模式" }
    },
  ["颜色主题"]:
    {
      action: { openURL: 'hamster3://com.ihsiao.apps.hamster3/finder?action=openSkinsFile&fileURL=jsonnet/lib/basic/color.libsonnet' },
      icon: { systemImageName: "paintpalette" },
      label: { text: "颜色主题" }
    },
  ["字体大小"]:
    {
      action: { openURL: 'hamster3://com.ihsiao.apps.hamster3/finder?action=openSkinsFile&fileURL=jsonnet/lib/basic/font.libsonnet' },
      icon: { systemImageName: "textformat.size" },
      label: { text: "字体大小" }
    },
  ["字体管理"]:
    {
      action: { openURL: 'hamster3://com.ihsiao.apps.hamster3/fonts' },
      icon: { systemImageName: "textformat" },
      label: { text: "字体管理" }
    },
  ["微信"]: {
    action: { openURL: 'weixin://' },
    icon: { systemImageName: "message" },
    label: { text: "微信" }
  },
  ["QQ"]: {
    action: { openURL: 'mqq://' },
    icon: { systemImageName: "bubble.left.and.bubble.right" },
    label: { text: "QQ" }
  },
  ["微博"]: {
    action: { openURL: 'sinaweibo://' },
    icon: { systemImageName: "quote.bubble" },
    label: { text: "微博" }
  },
  ["bilibili"]: {
    action: { openURL: 'bilibili://' },
    icon: { systemImageName: "play.rectangle" },
    label: { text: "bilibili" }
  },
  ["抖音"]: {
    action: { openURL: 'snssdk1128://' },
    icon: { systemImageName: "music.note.tv" },
    label: { text: "抖音" }
  },
  ["Telegram"]: {
    action: { openURL: 'tg://' },
    icon: { systemImageName: "paperplane" },
    label: { text: "Telegram" }
  },
  ["Facebook"]: {
    action: { openURL: 'fb://' },
    icon: { systemImageName: "f.square" },
    label: { text: "Facebook" }
  },
  ["YouTube"]: {
    action: { openURL: 'youtube://' },
    icon: { systemImageName: "play.square" },
    label: { text: "YouTube" }
  },
  ["Instagram"]: {
    action: { openURL: 'instagram://' },
    icon: { systemImageName: "camera" },
    label: { text: "Instagram" }
  },
  ["Twitter"]: {
    action: { openURL: 'twitter://' },
    icon: { systemImageName: "bird" },
    label: { text: "Twitter" }
  },
  ["支付宝"]: {
    action: { openURL: 'alipay://' },
    icon: { systemImageName: "yensign.circle" },
    label: { text: "支付宝" }
  },
  ["拼多多"]: {
    action: { openURL: 'pinduoduo://' },
    icon: { systemImageName: "cart" },
    label: { text: "拼多多" }
  },
  ["京东"]: {
    action: { openURL: 'openapp.jdmobile://' },
    icon: { systemImageName: "box.truck" },
    label: { text: "京东" }
  },
  ["淘宝"]: {
    action: { openURL: 'taobao://' },
    icon: { systemImageName: "bag" },
    label: { text: "淘宝" }
  },
  ["美团"]: {
    action: { openURL: 'imeituan://' },
    icon: { systemImageName: "fork.knife" },
    label: { text: "美团" }
  },
  ["转转"]: {
    action: { openURL: 'zhuanzhuan://' },
    icon: { systemImageName: "repeat" },
    label: { text: "转转" }
  },
  ["得物"]: {
    action: { openURL: 'dewuapp://' },
    icon: { systemImageName: "tag" },
    label: { text: "得物" }
  },
  ["盒马"]: {
    action: { openURL: 'wdkhema://' },
    icon: { systemImageName: "basket" },
    label: { text: "盒马" }
  },
  ["山姆"]: {
    action: { openURL: 'samsclub://' },
    icon: { systemImageName: "storefront" },
    label: { text: "山姆" }
  },
  ["朴朴"]: {
    action: { openURL: 'pupumall://' },
    icon: { systemImageName: "cart.badge.plus" },
    label: { text: "朴朴" }
  },
  ["高德"]: {
    action: { openURL: 'iosamap://' },
    icon: { systemImageName: "map" },
    label: { text: "高德" }
  },
  ["Github"]: {
    action: { openURL: 'github://' },
    icon: { systemImageName: "server.rack" },
    label: { text: "Github" }
  },
  ["酷狗"]: {
    action: { openURL: 'kugou://' },
    icon: { systemImageName: "music.note" },
    label: { text: "酷狗" }
  },
  ["小红书"]: {
    action: { openURL: 'xhsdiscover://' },
    icon: { systemImageName: "book" },
    label: { text: "小红书" }
  },
  ["闲鱼"]: {
    action: { openURL: 'fleamarket://' },
    icon: { systemImageName: "arrow.2.squarepath" },
    label: { text: "闲鱼" }
  },
  ["云闪付"]: {
    action: { openURL: 'upwallet://' },
    icon: { systemImageName: "creditcard" },
    label: { text: "云闪付" }
  },
  ["Spotify"]: {
    action: { openURL: 'spotify://' },
    icon: { systemImageName: "wave.3.up.circle" },
    label: { text: "Spotify" }
  },
  ["AppRaven"]: {
    action: { openURL: 'appraven://' },
    icon: { systemImageName: "swift" },
    label: { text: "AppRaven" }
  },
  ["Scripting"]: {
    action: { openURL: 'scripting://' },
    icon: { systemImageName: "chevron.left.forwardslash.chevron.right" },
    label: { text: "Scripting" }
  },
  ["Shadowrochet"]: {
    action: { openURL: 'shadowrocket://' },
    icon: { systemImageName: "balloon" },
    label: { text: "Shadowrochet" }
  }


}










/*

可接受参数：
  常用：action、bg、icon、label、dynamicConfig、dynamicStyle、
  不常用：theme、setForegroundColor、setForegroundImage

*/