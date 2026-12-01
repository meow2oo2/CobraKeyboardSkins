// lib/utils.libsonnet


local extractCells(obj) =
  if std.objectHas(obj, "Cell") then [obj.Cell]
  else if std.objectHas(obj, "subviews") && std.type(obj.subviews) == "array" then
    std.flattenArrays([extractCells(subview) for subview in obj.subviews])
  else if std.objectHas(obj, "HStack") then extractCells(obj.HStack)
  else if std.objectHas(obj, "VStack") then extractCells(obj.VStack)
  else [];

local removeField(obj, field, include_hidden=false) =
  if std.objectHasEx(obj, field, include_hidden) then (obj - field) else obj;

local removeFields(obj, fields, include_hidden=false) =
  local fieldList =
    if std.type(fields) == "string" then [fields]
    else if std.type(fields) == "array" then fields
    else error "removeFields: 'fields' must be string or array";
  std.foldl(
    function(o, f)
      if std.type(f) != "string" then
        error "removeFields: field name must be string, got %s"
      else removeField(o, f, include_hidden),
    fieldList,  
    obj  
  );

// 递归版本，浅层使用
local objectHasAtPath(obj, path, idx=0) =
  if std.length(path) == 0 then error "path must not be empty"
  else if idx >= std.length(path) then true
  else if obj == null then false
  else if std.type(obj) == "object" && std.type(path[idx]) == "string" && std.objectHas(obj, path[idx]) then
    objectHasAtPath(obj[path[idx]], path, idx + 1)
  else if std.type(obj) == "array" && std.type(path[idx]) == "number" && path[idx] >= 0 && path[idx] < std.length(obj) then
    objectHasAtPath(obj[path[idx]], path, idx + 1)
  else false;

// foldl 迭代版本，深层使用
local objectHasAtPathFoldl(obj, path) =
  if std.length (path) == 0 then error "path must not be empty"
  else
  local step (acc, key) =
  if !acc.valid then acc
  else if acc.current == null then { valid: false, current: null }
  else
  local cur = acc.current;
  if std.type (cur) == "object" && std.type (key) == "string" then
  if std.objectHas (cur, key) then { valid: true, current: cur [key] }
  else { valid: false, current: null }
  else if std.type (cur) == "array" && std.type (key) == "number" then
  if key >= 0 && key < std.length (cur) then { valid: true, current: cur [key] }
  else { valid: false, current: null }
  else { valid: false, current: null };
  local final = std.foldl (step, path, { valid: true, current: obj});
  final.valid;

local objectHasKey(obj, key1, key2) = std.objectHas(obj, key1) && std.objectHas(obj[key1], key2);

local getValueAtPath(obj, path) =
  if std.length(path) == 0 then error "path must not be empty"
  else std.foldl(function(o, key) o[key], path, obj);

local normalizePaths(spec) =
  if std.type(spec) != "array" then
    error "spec must be an array"
  else if std.length(spec) == 0 then
    error "empty path not allowed" 
  else [
    if std.type(item) == "string" then [item] 
    else if std.type(item) == "array" then item 
    else error "must be a strings or numbers"
    for item in spec
  ];

local isEmptyValue(v) = v == null ||
  (std.type(v) == "object" && std.length(std.objectFields(v)) == 0) ||
  (std.type(v) == "array" && std.length(v) == 0);

local extractAtPaths(obj, spec) =
  local paths = normalizePaths(spec);
  local raw = {
    [std.toString(p[std.length(p) - 1])]: getValueAtPath(obj, p)
    for p in paths
    if objectHasAtPath(obj, p)};
  {
    [k]: raw[k]
    for k in std.objectFields(raw)
    if raw[k] != null && !isEmptyValue(raw[k]) // if raw[k] != null
  };

local getIn(obj, path, default={}, idx=0) =
  if std.type(path) == "string" then std.get(obj, path, default)
  else if std.type(path) == "array" then
    if idx >= std.length(path) then obj
    else if obj == null then default
    else (
      local head = path[idx];
      if std.type(obj) == "object" && std.type(head) == "string" && std.objectHas(obj, head) then
        getIn(obj[head], path, default, idx + 1)
      else if std.type(obj) == "array" && std.type(head) == "number" && head >= 0 && head < std.length(obj) then
        getIn(obj[head], path, default, idx + 1)
      else default
    )
  else default;

local getInBatch(obj, spec, default={}, filterEmpty=true) =
  if std.type(spec) == "string" then std.get(obj, spec, default)
  else (
  local normalizedPaths = normalizePaths(spec);
  local rawResult = {
    [if std.length(p) == 0 then "" else std.toString(p[std.length(p) - 1])]: getIn(obj, p, default)
    for p in normalizedPaths
  };
  if filterEmpty then {
      [k]: rawResult[k]
      for k in std.objectFields(rawResult) 
      if rawResult[k] != null && !isEmptyValue(rawResult[k])
    }
  else rawResult
);

local getInBatchPlus(obj, spec, flattenValues=true, default={}, filterEmpty=true) =
  if std.type(spec) == "string" then std.get(obj, spec, default)
  else (
    local normalizedPaths = normalizePaths(spec);
    local rawResultsArray = [
      { key: if std.length(p) > 0 then std.toString(p[std.length(p) - 1]) else "_null_path_", value: getIn(obj, p, default) }
      for p in normalizedPaths
    ];
    local filteredResultsArray = if filterEmpty then [ item for item in rawResultsArray if item.value != null && !isEmptyValue(item.value) ] else rawResultsArray;
    if flattenValues then (
      local mergeFn(acc, item) = if std.type(item.value) == "object" then acc + item.value else acc; // 忽略非对象
      std.foldl(mergeFn, filteredResultsArray, {})
    ) else (
      { [item.key]: item.value for item in filteredResultsArray }
    )
  );

local extractProperty(obj, key) =
  if std.objectHas(obj, key) then { [key]: obj[key] }
  else {};
 
local extractProperties(obj, keys) =
  { [key]: obj[key] for key in keys if std.objectHas(obj, key) };
  
local getActionLabel(params={}, key='action', style="style", isUppercase=true) =
  if std.objectHas(params, style) then 
     params[style]
  else if std.objectHas(params, 'text') then
    { text: params.text }
  else if std.objectHas(params, key) then
    local action = params[key];
    if std.type(action) == 'object' then
      if std.objectHas(action, 'character') then
        local text = if isUppercase then std.asciiUpper(action.character) else action.character;
        { text: text }
      else if std.objectHas(action, 'symbol') then
        local text = if isUppercase then std.asciiUpper(action.symbol) else action.symbol;
        { text: text }
      else {}
    else {}
  else {};

// 只支持顶层键字符串
local checkExists(pathsSpec, overrides) =
  std.foldl(
    function(acc, c) acc || std.objectHas(overrides, c),
    pathsSpec,
    false
  );

// 支持深层路径
local checkExistsAtPath(pathsSpec, overrides) =
    std.foldl(
      function(acc, p)
        acc || (
          if std.type(p) == "string" then std.objectHas(overrides, p)
          else objectHasAtPath(overrides, p)
        ),
      pathsSpec,
      false
    );

// 待优化点：当按键使用专用、非图片背景时，传入themeColor会对背景/前景同时生效
local NOT_FOUND = "__NF__"; // 自定义哨兵值 
local getColor(params, theme, color="", image="") =
  local themeColor = std.get(params, theme, NOT_FOUND);
  if themeColor != NOT_FOUND then themeColor
  else if color != "" then
    local colorMap = std.get(params, color, NOT_FOUND);
    if colorMap != NOT_FOUND then std.get(colorMap, theme, colorMap) else std.get(params, image, {})
  else std.get(params, image, {});

local newTypelessStyle(overrides={}) =
  local imageGroup = ["normalImage", "highlightImage", "contentMode", "targetScale"];
  local textGroup = ["fontSize", "fontWeight", "normalColor", "highlightColor", "systemImageName", "assetImageName", "text"];
  local commonKeys = ["insets", "center", "animation"];
  local hasImageField = checkExists(imageGroup, overrides);
  local hasTextField = checkExists(textGroup, overrides);
  local pickKeys = if hasImageField then commonKeys + imageGroup
    else if hasTextField then commonKeys + textGroup
    else commonKeys + imageGroup + textGroup;
  local base = extractProperties(overrides, pickKeys);
  local shouldAdjustCenter = std.objectHas(base, "text") && std.objectHas(base, "center") &&
    std.type(base.center) == "object" && std.objectHas(base.center, "y");
  if shouldAdjustCenter then
    base {center +: {y: base.center.y + 0.3 }}
    // base{ center +: {y: (if std.type(base.center.y) == "string" then std.parseJson(base.center.y) else base.center.y) + 0.3 }}
  else base;

local newOriginalStyle(overrides={}) =
  { type: "original" } + extractProperties(overrides, [
    "textColor", "normalColor", "highlightColor", "normalBorderColor", "highlightBorderColor", "shadowColor",
    "normalLowerEdgeColor", "highlightLowerEdgeColor", "normalShadowColor", "highlightShadowColor",
    "insets", "cornerRadius", "borderSize", "shadowRadius", "shadowOffset", "animation"
  ]);

local newGeometryStyle(overrides={}) =
  local type = { buttonStyleType: "geometry" };
  local hasNormalGrad = std.objectHas(overrides, "normalColor") && std.type(overrides.normalColor) == "array" && std.length(overrides.normalColor) >= 2;
  local hasHighlightGrad = std.objectHas(overrides, "highlightColor") && std.type(overrides.highlightColor) == "array" && std.length(overrides.highlightColor) >= 2;
  local addGrad = hasNormalGrad || hasHighlightGrad;
  local hasAnyBorderColor = checkExists(["normalBorderColor", "highlightBorderColor"], overrides);
  local hasAnyShadowColor = checkExists(["normalShadowColor", "highlightShadowColor"], overrides);
  local base = [
    "normalColor", "highlightColor", "normalLowerEdgeColor", "highlightLowerEdgeColor",
    "normalBorderColor", "highlightBorderColor", "normalShadowColor", "highlightShadowColor", 
    "insets", "cornerRadius"
  ] + (if hasAnyBorderColor then ["borderSize"] else [])
    + (if hasAnyShadowColor then ["shadowRadius", "shadowOffset", "shadowOpacity"] else [])
    + (if addGrad then ["colorGradientType", "colorLocation", "colorStartPoint", "colorEndPoint"] else []);
  local merged = type + extractProperties(overrides, base);
  if addGrad then {
    colorGradientType: "radial",
    colorLocation: [0, 1],
    colorStartPoint: { x: 0.5, y: 0 },
    colorEndPoint: { x: 0.5, y: 1 }
  } + merged else merged;

local newFileImageStyle(overrides={}) =
  { buttonStyleType: "fileImage" } + extractProperties(overrides, [
    "insets", "center", "normalImage", "highlightImage", "contentMode"
  ]);

local newSystemImageStyle(overrides={}) =
  { buttonStyleType: "systemImage" } + extractProperties(overrides, [
    "insets", "normalColor", "highlightColor", "contentMode",
    "center", "fontSize", "fontWeight", "systemImageName", "highlightSystemImageName"
  ]);

local newAssetImageStyle(overrides={}) =
  { buttonStyleType: "assetImage" } + extractProperties(overrides, [
    "insets", "normalColor", "highlightColor", "contentMode",
    "center", "fontSize", "fontWeight", "assetImageName"
  ]);

local newTextStyle(overrides={}) =
  { buttonStyleType: "text" } + extractProperties(overrides, [
    "insets", "normalColor", "highlightColor", "textColor",
    "center", "fontSize", "fontWeight", "text",
    "badgeFontSize", "badgeNormalColor", "badgeHighlightColor"
  ]);

local newManuStyle(overrides={}, app="cskin") =
  if app == "cskin" then
    local bst = overrides.buttonStyleType;
    if bst == "geometry" then newGeometryStyle(overrides)
    else if bst == "text" then newTextStyle(overrides)
    else if bst == "fileImage" then newFileImageStyle(overrides)
    else if bst == "systemImage" then newSystemImageStyle(overrides)
    else if bst == "assetImage" then newAssetImageStyle(overrides)
    else {}
  else if app == "hskin" then
    local hasSpecificImageOrText = checkExists([
      "normalImage", "highlightImage", "systemImageName", "highlightSystemImageName", "assetImageName", "text", "fontSize"
    ], overrides);
    if hasSpecificImageOrText then newTypelessStyle(overrides) else newOriginalStyle(overrides)
  else error "Unsupported app: " + app;

local newAutoStyle(overrides={}, app="cskin") =
  if app == "cskin" then
    local hasStyleType = std.objectHas(overrides, 'buttonStyleType');
    local hasColor = checkExists(["normalColor", "highlightColor"], overrides);
    local hasImage = checkExists(["normalImage", "highlightImage"], overrides);
    local hasSystemImageName = checkExists(["systemImageName", "highlightSystemImageName"], overrides);
    local hasAssetImageName = std.objectHas(overrides, "assetImageName");
    local hasText = std.objectHas(overrides, "text");
    local hasFontSize = std.objectHas(overrides, "fontSize");
    local hasTextColor = std.objectHas(overrides, "textColor");
    if hasStyleType then newManuStyle(overrides, app)
    else if hasImage then newFileImageStyle(overrides)
    else if hasColor then
      if hasSystemImageName then newSystemImageStyle(overrides)
      else if hasAssetImageName then newAssetImageStyle(overrides)
      else if hasText || hasFontSize || hasTextColor then newTextStyle(overrides)
      else newGeometryStyle(overrides)
    else error "无图片也无颜色, 无法自动生成样式, 请检查传入参数"
  else if app == "hskin" then
    local hasSpecificImageOrText = checkExists([
         "normalImage", "highlightImage", "systemImageName", "highlightSystemImageName", "assetImageName", "text", "fontSize"
      ], overrides);
    if hasSpecificImageOrText then newTypelessStyle(overrides)
    else newOriginalStyle(overrides)
  else error "Unsupported app: " + app;

local newStyleFactory(baseStyle, styleName=null) =
  function(app="cskin", overrides={}) 
    local computedStyle = newAutoStyle(baseStyle + overrides, app) ;
    if styleName == null then computedStyle else { [styleName]: computedStyle };

local newBackgroundStyle(style, styleName='backgroundStyle') = { [styleName]: style };
local newForegroundStyle(style, styleName='foregroundStyle') = { [styleName]: [style] };

local makeParamValidator(
  validapps=["cskin", "hskin"],
  validDevices=["iPhone", "iPad"],
  validThemes=["light", "dark"],
  validOrientationsByDevice={
    iPhone: ["portrait", "landscape"],
    iPad: ["portrait", "landscape", "floating"],
  }) =
  function(app, device, orientation, theme)
    if !std.member(validapps, app) then error "!app"
    else if !std.member(validDevices, device) then error "!device"
    else if !std.member(validThemes, theme) then error "!theme"
    else if !(std.member(validOrientationsByDevice[device], orientation)) then error "!orientation"
    else true;


local getProcessedActionData(data, mode='raw') =
  if !(mode == 'character' || mode == 'symbol') then data else
  local fromField = if mode == 'character' then 'symbol' else 'character';
  local transformActionValue(val) =
    if std.type(val) == 'object' && std.length(std.objectFields(val)) == 1 && std.objectFields(val)[0] == fromField then
      { [mode]: val[fromField] }
    else val;
  local process(obj) =
    if std.type(obj) == 'object' then
      { [key]:
          if key == 'action' || key == 'uppercasedStateAction' then transformActionValue(obj[key])
          else process(obj[key])
        for key in std.objectFields(obj) }
    else obj;
  process(data);

local isHalfWidthPunctuation = [
  // 半角 ASCII 可打印符号 (0x21 - 0x7E)
  "!", "\"", "#", "$", "%", "&", "'", "(", ")", "*", "+", ",", "-", ".", "/", ":", ";", 
  "<", "=", ">", "?", "@", "[", "\\", "]", "^", "_", "`", "{", "|", "}", "~",

  // 常用西文补充标点与引号
  "‘", "’", "“", "”", "‚", "‛", "„", "‟", "‹", "›", "«", "»", "¡", "¿", 
  "ª", "º", "¶", "§", "¨", "¯", "·", "¸", "¦",

  // 半角片假名标点符号 (U+FF61 - U+FF65)
  "｡", "｢", "｣", "､", "･",
];

local isFullWidthPunctuation = [
  // 全角 ASCII 符号 (U+FF01 - U+FF5E)
  "！", "＂", "＃", "＄", "％", "＆", "＇", "（", "）", "＊", "＋", "，", "－", "．", "／", 
  "：", "；", "＜", "＝", "＞", "？", "＠", "［", "＼", "］", "＾", "＿", "｀", "｛", "｜", "｝", "～",

  // CJK 专用标点符号 (U+3000 - U+303F)
  "。", "、", "・", "·", "〈", "〉", "《", "》", "「", "」", "『", "』", "【", "】", "〔", "〕", 
  "〖", "〗", "〘", "〙", "〚", "〛", "〝", "〞", "〟", "〠", "—", "―", "〜", "～",
];

local extraSymbolBadgeStyle(action) =
  local charToCheck = if std.type(action) == "object" then (
    if std.objectHas(action, "character") && std.length(action.character) == 1 then action.character
    else if std.objectHas(action, "symbol") && std.length(action.symbol) == 1 then action.symbol
    else null
  ) else null;
  
  if charToCheck != null then
    if std.member(isHalfWidthPunctuation, charToCheck) then ["halfStyle"]
    else if std.member(isFullWidthPunctuation, charToCheck) then ["fullStyle"]
    else []
  else [];



{
  getIn: getIn,
  getInBatch: getInBatch,
  getInBatchPlus: getInBatchPlus,
  extractCells: extractCells,
  removeField: removeField,
  removeFields: removeFields,
  objectHasAtPath: objectHasAtPath,
  objectHasAtPathFoldl: objectHasAtPathFoldl,
  objectHasKey: objectHasKey,
  checkExists: checkExists,
  checkExistsAtPath: checkExistsAtPath,
  extractAtPaths: extractAtPaths,
  getColor: getColor,
  extractProperty: extractProperty,
  extractProperties: extractProperties, 
  getActionLabel: getActionLabel,
  newTypelessStyle: newTypelessStyle,
  newOriginalStyle: newOriginalStyle,
  newGeometryStyle: newGeometryStyle,
  newFileImageStyle: newFileImageStyle,
  newSystemImageStyle: newSystemImageStyle,
  newAssetImageStyle: newAssetImageStyle,
  newTextStyle: newTextStyle,
  newManuStyle: newManuStyle,
  newAutoStyle: newAutoStyle,
  newStyleFactory: newStyleFactory,
  newBackgroundStyle: newBackgroundStyle,
  newForegroundStyle: newForegroundStyle,
  makeParamValidator:makeParamValidator,
  getProcessedActionData: getProcessedActionData,
  extraSymbolBadgeStyle: extraSymbolBadgeStyle
}