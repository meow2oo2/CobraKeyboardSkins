// javascript.libsonnet
// return 返回样式字段，对应定义的样式名


local buttonStyle = import "buttonStyle.libsonnet";
local name = import '../inputs/name.libsonnet';


// 固定函数签名
local wrapGetText(body) =
  "// JavaScript\n" +
  "function getText() {\n" +
  body + "\n" +
  "}";

local returnKeyTextMap = {
  "1": "前往",
  "2": "搜索",
  "3": "加入",
  "4": "确认",
  "5": "出发",
  "6": "搜索",
  "7": "发送",
  "8": "搜索",
  "9": "完成",
  "10": "呼叫",
  "11": "继续",
};

local returnKeyOrder = ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11"];

local genEnterIf(blueValue, grayValue) =
  "  let type = $getReturnKeyType();\n" +
  "  if (type === 1 || type === 4 || type === 7 || type === 9) {\n" +
  "    return \"" + blueValue + "\";\n" +
  "  }\n" +
  "  return \"" + grayValue + "\";";

local genEnterSwitch() =
  local caseLines = std.map(
    function(typeStr)
      "    case " + typeStr + ":\n      return \"" + returnKeyTextMap[typeStr] + "\";",
    returnKeyOrder
  );
  "  const type = $getReturnKeyType();\n" +
  "  switch (type) {\n" +
  std.join("\n", caseLines) + "\n" +
  "    default:\n      return \"换行\";\n" +
  "  }";

// 二级符号列表锁定开关
local js_symbolicLockState = {
  foregroundStyle: wrapGetText("  return $getSymbolicKeyboardLockState() ? \"" + buttonStyle.lockStyleName + "\" : \"" + buttonStyle.unlockStyleName + "\";")
};


// 中英切换开关
local js_ascii_mode(isText=true) = 
  local style = {
    foregroundStyle: wrapGetText("  return $getRimeOptionState(\"" + name.rimeOptionName.c2e + "\") ? \""+ buttonStyle.enStyleName + "\" : \"" + buttonStyle.cnStyleName + "\";"), // 图片前景
    text: wrapGetText("  return $getRimeOptionState(\"" + name.rimeOptionName.c2e + "\") ? \"英\" : \"中\";")
  };
  if isText then {text: style.text} else {foregroundStyle: style.foregroundStyle};


// 简繁切换开关
local js_traditionalization (isText=true) = 
  local style = {
    foregroundStyle: wrapGetText("  return $getRimeOptionState(\"" + name.rimeOptionName.s2t + "\") ? \"" + buttonStyle.tranStyleName + "\" : \"" + buttonStyle.simpStyleName + "\";"), // 图片前景
    text: wrapGetText("  return $getRimeOptionState(\"" + name.rimeOptionName.s2t + "\") ? \"繁\" : \"简\";")
  };
  if isText then {text: style.text} else {foregroundStyle: style.foregroundStyle};

// prediction预测开关(需方案支持)
local js_prediction (isText=false) = 
  local style = {
    foregroundStyle: wrapGetText("  return $getRimeOptionState(\"" + name.rimeOptionName.prediction + "\") ? \"" + buttonStyle.predOffStyleName + "\" : \"" + buttonStyle.predOnStyleName + "\";"),
    text: wrapGetText("  return $getRimeOptionState(\"" + name.rimeOptionName.prediction + "\") ? \"预测开\" : \"预测关\";")
  };
  if isText then {text: style.text} else {foregroundStyle: style.foregroundStyle};

// 注释显示
local js_comment = {
  text: wrapGetText(
    "  const candidates = $getRimeCandidates();\n" +
    "  if (candidates && candidates.length > 0) {\n" +
    "    return candidates[0].comment ?? '';\n" +
    "  }\n" +
    "  return '';"
  )
};

// 编码显示
local js_preedit = {
  text: wrapGetText("  return $getRimePreedit();")
};

// 候选显示
local js_candidates = {
  text: wrapGetText(
    "  const candidates = $getRimeCandidates();\n" +
    "  if (candidates && candidates.length > 0) {\n" +
    "    return candidates[0].text;\n" +
    "  }\n" +
    "  const preedit = $getRimePreedit();\n" +
    "  return preedit;"
  )
};

// 编码+候选显示
local js_preedit_candidates = {
  text: wrapGetText(
    "  const { preedit, candidates } = { preedit: $getRimePreedit(), candidates: $getRimeCandidates() };\n" +
    "  const candidateText = candidates.length > 0 ? candidates[0].text : '';\n" +
    "  return candidateText ? `${preedit}\\n${candidateText}` : preedit;"
  )
};

// 回车键背景样式
local js_enterbackgroundStyle = {
  backgroundStyle: wrapGetText(genEnterIf(buttonStyle.blueButtonBackgroundStyleName, buttonStyle.systemButtonBackgroundStyleName))
};

// 回车键前景样式
local js_enterforegroundStyle = {
  foregroundStyle: wrapGetText(genEnterIf(buttonStyle.blueButtonForegroundStyleName, buttonStyle.systemButtonForegroundStyleName))
};

// 回车键预编辑状态前景样式
local js_enterpreeditStateForegroundStyle = {
  preeditStateForegroundStyle: wrapGetText(genEnterIf(buttonStyle.blueButtonForegroundStyleName, buttonStyle.systemButtonForegroundStyleName))
};

// 回车键未上屏文本
local js_enterpreeditStatetextStyle = {
  text: wrapGetText(genEnterSwitch())
};

// 回车键默认文本
local js_entertextStyle = {
  text: wrapGetText(genEnterSwitch())
};






{
  js_symbolicLockState: js_symbolicLockState,
  js_ascii_mode: js_ascii_mode,
  js_traditionalization: js_traditionalization,
  js_prediction: js_prediction,
  js_comment: js_comment,
  js_preedit: js_preedit,
  js_candidates: js_candidates,
  js_preedit_candidates: js_preedit_candidates,
  js_enterbackgroundStyle: js_enterbackgroundStyle,
  js_enterforegroundStyle: js_enterforegroundStyle,
  js_enterpreeditStateForegroundStyle: js_enterpreeditStateForegroundStyle,
  js_enterpreeditStatetextStyle: js_enterpreeditStatetextStyle,
  js_entertextStyle: js_entertextStyle,

}



























// ================= 常用js ========================


// {
//   // 中英切换
//   js_ascii_mode: {
//     text: |||
//       // JavaScript
//       function getText() {
//         return $getRimeOptionState("ascii_mode") ? "英" : "中";
//       }
//     |||,
//   },

//   // 简繁切换

//   // prediction预测

//   // comment注释回显
//   js_candidate_comment: {
//     text: |||
//       // JavaScript
//       function getText() {
//         const candidates = $getRimeCandidates();
//         if (candidates && candidates.length > 0) {
//           return candidates[0].comment ?? '';
//         }
//         return '';
//       }
//     |||,
//   },
//   // 编码回显
//   js_getRimePreedit: {
//     text: |||
//       // JavaScript
//       function getText() {
//         return $getRimePreedit();
//       }
//     |||,
//   },

//   // 候选回显
//   js_candidates: {
//     text: |||
//       // JavaScript
//       function getText() {
//         const candidates = $getRimeCandidates();
//         if (candidates && candidates.length > 0) {
//           return candidates[0].text;
//         }
//         const preedit = $getRimePreedit();
//         return preedit;
//       }
//     |||,
//   },

//   // 编码候选回显
//   js_preedit_candidates: {
//     text: |||
//       // JavaScript
//       function getText() {
//         const { preedit, candidates } = { preedit: $getRimePreedit(), candidates: $getRimeCandidates() };
//         const candidateText = candidates.length > 0 ? candidates[0].text : '';
//         return candidateText ? `${preedit}\\n${candidateText}` : preedit;
//       }
//     |||,
//   },

//   // 回车键背景
//   js_enterbackgroundStyle: {
//     backgroundStyle: |||
//       // JavaScript
//       function getText() {
//         let type = $getReturnKeyType();
//         if (type === 1 || type === 4 || type === 7 || type === 9) {
//           return "blueSystemButtonBackgroundStyle";
//         }
//         return "systemButtonBackgroundStyle";
//       }
//     |||,
//   },

//   // 回车键前景判断
//   js_enterforegroundStyle: {
//     foregroundStyle: |||
//       // JavaScript
//       function getText() {
//         let type = $getReturnKeyType();
//         if (type === 1 || type === 4 || type === 7 || type === 9) {
//           return "enterButtonWhiteForegroundStyle";
//         }
//         return "enterButtonBlackForegroundStyle";
//       }
//     |||,
//   },

//   // 回车键未上屏显示判断
//   js_enterpreeditStateForegroundStyle: {
//     preeditStateForegroundStyle: |||
//       // JavaScript
//       function getText() {
//         let type = $getReturnKeyType();
//         if (type === 1 || type === 4 || type === 7 || type === 9) {
//           return "enterpreeditStateWhiteForegroundStyle";
//         }
//         return "enterpreeditStateBlackForegroundStyle";
//       }
//     |||,
//   },

//   // 回车键未上屏显示判断-搜索➡确认
//   js_enterpreeditStatetextStyle: {
//     text: |||
//       // JavaScript
//       function getText() {
//         const type = $getReturnKeyType();
//         switch (type) {
//           case 1:
//             return "前往";
//           case 2:
//             return "搜索";
//           case 3:
//             return "加入";
//           case 4:
//             return "确认";
//           case 5:
//             return "出发";
//           case 6:
//             return "确认";
//           case 7:
//             return "发送";
//           case 8:
//             return "搜索";
//           case 9:
//             return "完成";
//           case 10:
//             return "呼叫";
//           case 11:
//             return "继续";
//           default:
//             return "换行";
//         }
//       }
//     |||,
//   },

//   // 回车键建议显示文字
//   js_entertextStyle: {
//     text: |||
//       // JavaScript
//       function getText() {
//         const type = $getReturnKeyType();
//         switch (type) {
//           case 1:
//             return "前往";
//           case 2:
//             return "搜索";
//           case 3:
//             return "加入";
//           case 4:
//             return "确认";
//           case 5:
//             return "出发";
//           case 6:
//             return "搜索";
//           case 7:
//             return "发送";
//           case 8:
//             return "搜索";
//           case 9:
//             return "完成";
//           case 10:
//             return "呼叫";
//           case 11:
//             return "继续";
//           default:
//             return "换行";
//         }
//       }
//     |||,
//   },
// }





// ============================ 小鹤双拼动态辅码 =================================






   
// Q
//   text: |-
//     // JavaScript
//     function getText() {
//         const preedit = $getRimePreedit();
//         if (!preedit || preedit.length === 0) return "q";
//         const lastOne = preedit[preedit.length - 1];
//         let cleanLength = 0;
//         for (let i = 0; i < preedit.length; i++) {
//             if (/^[a-zA-Z]$/.test(preedit[i])) cleanLength++;
//         }
//         if (cleanLength % 2 === 0) return "q";
//         const initials = "jqxmnld";
//         return (cleanLength % 2 !== 0 && initials.indexOf(lastOne) !== -1) ? "iu" : "q";
//     }

// W
//   text: |-
//     // JavaScript
//     function getText() {
//         const preedit = $getRimePreedit();
//         if (!preedit || preedit.length === 0) return "w";
//         const lastOne = preedit[preedit.length - 1];
//         let cleanLength = 0;
//         for (let i = 0; i < preedit.length; i++) {
//             if (/^[a-zA-Z]$/.test(preedit[i])) cleanLength++;
//         }
//         if (cleanLength % 2 === 0) return "w";
//         const initials = "bpmfdtnlgkhwvui";
//         return (cleanLength % 2 !== 0 && initials.indexOf(lastOne) !== -1) ? "ei" : "w";
//     }

// E

// R
//   text: |-
//     // JavaScript
//     function getText() {
//         const preedit = $getRimePreedit();
//         if (!preedit || preedit.length === 0) return "r";
//         const lastOne = preedit[preedit.length - 1];
//         let cleanLength = 0;
//         for (let i = 0; i < preedit.length; i++) {
//             if (/^[a-zA-Z]$/.test(preedit[i])) cleanLength++;
//         }
//         if (cleanLength % 2 === 0) return "r";
//         const initials = "dtnlgkhjqxzcsrvui";
//         return (cleanLength % 2 !== 0 && initials.indexOf(lastOne) !== -1) ? "uan" : "r";
//     }

// T
//   text: |-
//     // JavaScript
//     function getText() {
//         const preedit = $getRimePreedit();
//         if (!preedit || preedit.length === 0) return "t";
//         const lastOne = preedit[preedit.length - 1];
//         let cleanLength = 0;
//         for (let i = 0; i < preedit.length; i++) {
//             if (/^[a-zA-Z]$/.test(preedit[i])) cleanLength++;
//         }
//         if (cleanLength % 2 === 0) return "t";
//         const initials = "nljqxy";
//         return (cleanLength % 2 !== 0 && initials.indexOf(lastOne) !== -1) ? "ue" : "t";
//     }

// Y
//   text: |-
//     // JavaScript
//     function getText() {
//         const preedit = $getRimePreedit();
//         if (!preedit || preedit.length === 0) return "y";
//         const lastOne = preedit[preedit.length - 1];
//         let cleanLength = 0;
//         for (let i = 0; i < preedit.length; i++) {
//             if (/^[a-zA-Z]$/.test(preedit[i])) cleanLength++;
//         }
//         if (cleanLength % 2 === 0) return "y";
//         const initials = "dtlgkhjqxzcsrvui";
//         return (cleanLength % 2 !== 0 && initials.indexOf(lastOne) !== -1) ? "un" : "y";
//     }

// U

// I

// O
//   text: |-
//     // JavaScript
//     function getText() {
//         const preedit = $getRimePreedit();
//         if (!preedit || preedit.length === 0) return "o";
//         const lastOne = preedit[preedit.length - 1];
//         let cleanLength = 0;
//         for (let i = 0; i < preedit.length; i++) {
//             if (/^[a-zA-Z]$/.test(preedit[i])) cleanLength++;
//         }
//         if (cleanLength % 2 === 0) return "o";
//         const initials = "dtnlgkhzcsrvui";
//         return (cleanLength % 2 !== 0 && initials.indexOf(lastOne) !== -1) ? "uo" : "o";
//     }

// P
//   text: |-
//     // JavaScript
//     function getText() {
//         const preedit = $getRimePreedit();
//         if (!preedit || preedit.length === 0) return "p";
//         const lastOne = preedit[preedit.length - 1];
//         let cleanLength = 0;
//         for (let i = 0; i < preedit.length; i++) {
//             if (/^[a-zA-Z]$/.test(preedit[i])) cleanLength++;
//         }
//         if (cleanLength % 2 === 0) return "p";
//         const initials = "pbmdtnljqxy";
//         return (cleanLength % 2 !== 0 && initials.indexOf(lastOne) !== -1) ? "ie" : "p";
//     }

// A

// S
//   text: |-
//     // JavaScript
//     function getText() {
//         const preedit = $getRimePreedit();
//         if (!preedit || preedit.length === 0) return "s";
//         const lastOne = preedit[preedit.length - 1];
//         let cleanLength = 0;
//         for (let i = 0; i < preedit.length; i++) {
//             if (/^[a-zA-Z]$/.test(preedit[i])) cleanLength++;
//         }
//         if (cleanLength % 2 === 0) return "s";
//         const initials = "gkhdtnlzcsvijqxy";
//         return (cleanLength % 2 !== 0 && initials.indexOf(lastOne) !== -1) ? "ong\niong" : "s";
//     }

// D
//   text: |-
//     // JavaScript
//     function getText() {
//         const preedit = $getRimePreedit();
//         if (!preedit || preedit.length === 0) return "d";
//         const lastOne = preedit[preedit.length - 1];
//         let cleanLength = 0;
//         for (let i = 0; i < preedit.length; i++) {
//             if (/^[a-zA-Z]$/.test(preedit[i])) cleanLength++;
//         }
//         if (cleanLength % 2 === 0) return "d";
//         const initials = "bpmfdtnlgkhzcsrvuiyw";
//         return (cleanLength % 2 !== 0 && initials.indexOf(lastOne) !== -1) ? "an" : "d";
//     }

// F
//   text: |-
//     // JavaScript
//     function getText() {
//         const preedit = $getRimePreedit();
//         if (!preedit || preedit.length === 0) return "f";
//         const lastOne = preedit[preedit.length - 1];
//         let cleanLength = 0;
//         for (let i = 0; i < preedit.length; i++) {
//             if (/^[a-zA-Z]$/.test(preedit[i])) cleanLength++;
//         }
//         if (cleanLength % 2 === 0) return "f";
//         const initials = "dgkhnwzcsvuirbpmf";
//         return (cleanLength % 2 !== 0 && initials.indexOf(lastOne) !== -1) ? "en" : "f";
//     }

// G
//   text: |-
//     // JavaScript
//     function getText() {
//         const preedit = $getRimePreedit();
//         if (!preedit || preedit.length === 0) return "g";
//         const lastOne = preedit[preedit.length - 1];
//         let cleanLength = 0;
//         for (let i = 0; i < preedit.length; i++) {
//             if (/^[a-zA-Z]$/.test(preedit[i])) cleanLength++;
//         }
//         if (cleanLength % 2 === 0) return "g";
//         const initials = "bpmfdtnlgkhzcsvuiw";
//         return (cleanLength % 2 !== 0 && initials.indexOf(lastOne) !== -1) ? "eng" : "g";
//     }

// H
//   text: |-
//     // JavaScript
//     function getText() {
//         const preedit = $getRimePreedit();
//         if (!preedit || preedit.length === 0) return "h";
//         const lastOne = preedit[preedit.length - 1];
//         let cleanLength = 0;
//         for (let i = 0; i < preedit.length; i++) {
//             if (/^[a-zA-Z]$/.test(preedit[i])) cleanLength++;
//         }
//         if (cleanLength % 2 === 0) return "h";
//         const initials = "pbmfdtnlgkhzcsvuiyw";
//         return (cleanLength % 2 !== 0 && initials.indexOf(lastOne) !== -1) ? "ang" : "h";
//     }

// J
//   text: |-
//     // JavaScript
//     function getText() {
//         const preedit = $getRimePreedit();
//         if (!preedit || preedit.length === 0) return "j";
//         const lastOne = preedit[preedit.length - 1];
//         let cleanLength = 0;
//         for (let i = 0; i < preedit.length; i++) {
//             if (/^[a-zA-Z]$/.test(preedit[i])) cleanLength++;
//         }
//         if (cleanLength % 2 === 0) return "j";
//         const initials = "pbmfdtnlgkhzcsvuiyw";
//         return (cleanLength % 2 !== 0 && initials.indexOf(lastOne) !== -1) ? "an" : "j";
//     }

// K
//   text: |-
//     // JavaScript
//     function getText() {
//         const preedit = $getRimePreedit();
//         if (!preedit || preedit.length === 0) return "k";
//         const lastOne = preedit[preedit.length - 1];
//         let cleanLength = 0;
//         for (let i = 0; i < preedit.length; i++) {
//             if (/^[a-zA-Z]$/.test(preedit[i])) cleanLength++;
//         }
//         if (cleanLength % 2 === 0) return "k";
//         const initials = "gkhybpmdtnlvuijqx";
//         return (cleanLength % 2 !== 0 && initials.indexOf(lastOne) !== -1) ? "uai\ning" : "k";
//     }

// L
//   text: |-
//     // JavaScript
//     function getText() {
//         const preedit = $getRimePreedit();
//         if (!preedit || preedit.length === 0) return "l";
//         const lastOne = preedit[preedit.length - 1];
//         let cleanLength = 0;
//         for (let i = 0; i < preedit.length; i++) {
//             if (/^[a-zA-Z]$/.test(preedit[i])) cleanLength++;
//         }
//         if (cleanLength % 2 === 0) return "l";
//         const initials = "nljqxvuigkh";
//         return (cleanLength % 2 !== 0 && initials.indexOf(lastOne) !== -1) ? "uang\niang" : "l";
//     }

// Z
//   text: |-
//     // JavaScript
//     function getText() {
//         const preedit = $getRimePreedit();
//         if (!preedit || preedit.length === 0) return "z";
//         const lastOne = preedit[preedit.length - 1];
//         let cleanLength = 0;
//         for (let i = 0; i < preedit.length; i++) {
//             if (/^[a-zA-Z]$/.test(preedit[i])) cleanLength++;
//         }
//         if (cleanLength % 2 === 0) return "z";
//         const initials = "ypmfdtnlgkhzcsvui";
//         return (cleanLength % 2 !== 0 && initials.indexOf(lastOne) !== -1) ? "ou" : "z";
//     }

// X
//   text: |-
//     // JavaScript
//     function getText() {
//         const preedit = $getRimePreedit();
//         if (!preedit || preedit.length === 0) return "x";
//         const lastOne = preedit[preedit.length - 1];
//         let cleanLength = 0;
//         for (let i = 0; i < preedit.length; i++) {
//             if (/^[a-zA-Z]$/.test(preedit[i])) cleanLength++;
//         }
//         if (cleanLength % 2 === 0) return "x";
//         const initials = "dljqxgkhvui";
//         return (cleanLength % 2 !== 0 && initials.indexOf(lastOne) !== -1) ? "ua\ia" : "x";
//     }

// C
//   text: |-
//     // JavaScript
//     function getText() {
//         const preedit = $getRimePreedit();
//         if (!preedit || preedit.length === 0) return "c";
//         const lastOne = preedit[preedit.length - 1];
//         let cleanLength = 0;
//         for (let i = 0; i < preedit.length; i++) {
//             if (/^[a-zA-Z]$/.test(preedit[i])) cleanLength++;
//         }
//         if (cleanLength % 2 === 0) return "c";
//         const initials = "bpmdtnlgkhyrzcsvui";
//         return (cleanLength % 2 !== 0 && initials.indexOf(lastOne) !== -1) ? "ao" : "c";
//     }

// V
//   text: |-
//     // JavaScript
//     function getText() {
//         const preedit = $getRimePreedit();
//         if (!preedit || preedit.length === 0) return "v";
//         const lastOne = preedit[preedit.length - 1];
//         let cleanLength = 0;
//         for (let i = 0; i < preedit.length; i++) {
//             if (/^[a-zA-Z]$/.test(preedit[i])) cleanLength++;
//         }
//         if (cleanLength % 2 === 0) return "v";
//         const initials = "dtgkhzcsvui";
//         return (cleanLength % 2 !== 0 && initials.indexOf(lastOne) !== -1) ? "ui" : "v";
//     }

// B
//   text: |-
//     // JavaScript
//     function getText() {
//         const preedit = $getRimePreedit();
//         if (!preedit || preedit.length === 0) return "b";
//         const lastOne = preedit[preedit.length - 1];
//         let cleanLength = 0;
//         for (let i = 0; i < preedit.length; i++) {
//             if (/^[a-zA-Z]$/.test(preedit[i])) cleanLength++;
//         }
//         if (cleanLength % 2 === 0) return "b";
//         const initials = "ybpmnljqx";
//         return (cleanLength % 2 !== 0 && initials.indexOf(lastOne) !== -1) ? "in" : "b";
//     }

// N
//   text: |-
//     // JavaScript
//     function getText() {
//         const preedit = $getRimePreedit();
//         if (!preedit || preedit.length === 0) return "n";
//         const lastOne = preedit[preedit.length - 1];
//         let cleanLength = 0;
//         for (let i = 0; i < preedit.length; i++) {
//             if (/^[a-zA-Z]$/.test(preedit[i])) cleanLength++;
//         }
//         if (cleanLength % 2 === 0) return "n";
//         const initials = "bpmdtnljqx";
//         return (cleanLength % 2 !== 0 && initials.indexOf(lastOne) !== -1) ? "iao" : "n";
//     }

// M
//   text: |-
//     // JavaScript
//     function getText() {
//         const preedit = $getRimePreedit();
//         if (!preedit || preedit.length === 0) return "m";
//         const lastOne = preedit[preedit.length - 1];
//         let cleanLength = 0;
//         for (let i = 0; i < preedit.length; i++) {
//             if (/^[a-zA-Z]$/.test(preedit[i])) cleanLength++;
//         }
//         if (cleanLength % 2 === 0) return "m";
//         const initials = "bpmdtnljqx";
//         return (cleanLength % 2 !== 0 && initials.indexOf(lastOne) !== -1) ? "ian" : "m";
//     }


