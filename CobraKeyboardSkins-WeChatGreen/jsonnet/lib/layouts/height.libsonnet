// lib/layouts/height.libsonnet


local dimensions = {
  iPhone: {
    portrait: {preedit: "1.78vh", toolbar: "5.33vh", keyboard: "25.59vh"},
    landscape: {preedit: "2.31vh", toolbar: "10.26vh", keyboard: "46.15vh"},
  },
  iPad: {
    portrait: {preedit: "3.53vh", toolbar: "4.71vh", keyboard: "30.12vh"},
    landscape: {preedit: "3.53vh", toolbar: "4.71vh", keyboard: "40.47vh"},
    floating: {preedit: "2.94vh", toolbar: "4.12vh", keyboard: "25.41vh"},
  },
};

local sumHeights =
  local fromVh(s) = std.parseJson(std.substr(s, 0, std.length(s) - 2));
  local sumVh(arr) =
    if std.length(arr) == 0 then "0vh"
    else
      local sum = std.foldl(
        function(acc, v) acc + fromVh(v),
        arr,
        0
      );
      std.format("%.2f", sum) + "vh"; // std.toString(sum) + "vh";
  function(arr)
    if std.length(arr) == 0 then 0
    else if std.type(arr[0]) == "string" then sumVh(arr) 
    else std.sum(arr);

local getHeight = function(data) {
  default: {
    preeditHeight: data.preedit,
    toolbarHeight: data.toolbar,
    keyboardHeight: data.keyboard,
  },
  notToolbar: {
    preeditHeight: data.preedit,
    keyboardHeight: sumHeights([data.toolbar, data.keyboard]),
  },
  notPreedit: {
    toolbarHeight: sumHeights([data.preedit, data.toolbar]),
    keyboardHeight: data.keyboard,
  },
  onlyKeyboard: {
    keyboardHeight: sumHeights([data.toolbar, data.keyboard]),
  },
};

function(device, orientation, heightType="default") 

  std.get(
    getHeight(
      dimensions[device][orientation]
    ), 
    heightType, 
    {}
  )





/*

根据以下参数换算成vh单位的高度值：

    // portrait: {preedit: 15, toolbar: 45, keyboard: 216},
    // landscape: {preedit: 9, toolbar: 40, keyboard: 180},

    // portrait: {preedit: 30, toolbar: 40, keyboard: 256},
    // landscape: {preedit: 30, toolbar: 40, keyboard: 344},
    // floating: {preedit: 25, toolbar: 35, keyboard: 216},

iPhone设备系列屏幕point参考:

    机型	                                                  竖屏 pt (w × h)	屏幕总高度 pt
    iPhone SE2 / SE3 / 6/7/8	                              375 × 667	667
    iPhone X / XS / 11 Pro / 12 mini	                      375 × 812	812
    iPhone XR / 11 / XS Max / 11Pro Max	                    414 × 896	896
    iPhone12 / 12 Pro /13 /13 Pro /14	                      390 × 844	844
    iPhone12 Pro Max /13 Pro Max /14 Plus	                  428 × 926	926
    iPhone14 Pro / 15 /15 Pro /16	                          393 × 852	852
    iPhone14 Pro Max /15 Plus /15 Pro Max /16 Plus	        430 × 932	932
    iPhone16 Pro /17	                                      402 × 874	874
    iPhone16 Pro Max /17 Pro Max	                          440 × 956	956


*/