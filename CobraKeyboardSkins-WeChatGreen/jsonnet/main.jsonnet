
local app = "cskin";                      // cskin、hskin
local device = "iPhone";                  // iPhone、iPad
local pinyinKeyboardType = "pinyin_26";   // pinyin_26、pinyin_t9


local Imports = import 'lib/imports.libsonnet';
local layoutName = Imports.name.layoutName;

local srcMap = {
  [layoutName.pinyin_26]: import 'keyboard/pinyin_26.jsonnet',
  [layoutName.pinyin_t9]: import 'keyboard/pinyin_t9.jsonnet',
};

local keyboardName = Imports.name.keyboardName;

// 新增键盘在此处中追加
local components = [
  {
    keyboardName: keyboardName.pinyin,
    source: srcMap[pinyinKeyboardType]
  },
  {
    keyboardName: keyboardName.alphabetic,
    source: import 'keyboard/alphabetic.jsonnet'
  },
  {
    keyboardName: keyboardName.numeric_classic,
    source: import 'keyboard/numeric_classic.jsonnet'
  },
  {
    keyboardName: keyboardName.symbolic_classic,
    source: import 'keyboard/symbolic_classic.jsonnet'
  },
  {
    keyboardName: keyboardName.emojis_classic,
    source: import 'keyboard/emojis_classic.jsonnet'
  },
  {
    keyboardName: keyboardName.numeric_26,
    source: import 'keyboard/numeric_26.jsonnet'
  },
  {
    keyboardName: keyboardName.symbolic_26,
    source: import 'keyboard/symbolic_26.jsonnet'
  },
  {
    keyboardName: keyboardName.panel_menu,
    source: import 'keyboard/panel_menu.jsonnet'
  },
  {
    keyboardName: keyboardName.panel_app,
    source: import 'keyboard/panel_app.jsonnet'
  },
  {
    keyboardName: keyboardName.panel_calc,
    source: import 'keyboard/panel_calc.jsonnet'
  },
  {
    keyboardName: keyboardName.panel_skin,
    source: import 'keyboard/panel_skin.jsonnet'
  },

];

local themes = ["light", "dark"];
local orientations = if device == "iPad" then 
  ["portrait", "landscape", "floating"] else ["portrait", "landscape"];
local suffixMap = { portrait: "port", landscape: "land", floating: "float" };

local buildConfig = function(comp) 
  local layout = { 
    [device]: { 
      portrait: comp.keyboardName + "_" + suffixMap.portrait,
      landscape: comp.keyboardName + "_" + suffixMap.landscape
    } + (
      if std.member(orientations, "floating") then { 
        floating: comp.keyboardName + "_" + suffixMap.floating } else {}
    )
  };
  { [comp.keyboardName]: layout };

local finalConfig = {

  name: "微信绿键盘",
  author: "meow",

} + std.foldl(function(acc, comp) acc + buildConfig(comp), components, {});

local getfileName = function(kbName, orient) 
  kbName + "_" + suffixMap[orient];

local outputFiles = function(comp) 
  {
    [theme + "/" + getfileName(comp.keyboardName, orient) + ".yaml"]:
      std.manifestYamlDoc(comp.source(app, device, orient, theme), indent_array_in_object=true, quote_keys=false)
    for theme in themes
    for orient in orientations
  };

local finalOutputFiles = std.foldl(function(acc, comp) acc + outputFiles(comp), components, {});



{
  pinyinKeyboardType:: pinyinKeyboardType,
  ["config.yaml"]: std.manifestYamlDoc(finalConfig, indent_array_in_object=true, quote_keys=false)
} + finalOutputFiles





// fontFace: // fonts目录，配置一样
// keySound: // 元书不支持resources音频存放路径，且存放路径为sound，仓为sounds，url路径不一样

// 这里用 std.toString 代替 std.manifestYamlDoc 是为了避免 jsonnet 在处理非常大的内容时耗时太严重

// 拼音主键盘14键、17键、18键等扩展，在srcMap处导入