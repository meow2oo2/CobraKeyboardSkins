// /lib/basic/font.libsonnet


local table = {
  iPhone:{
    portrait: {
      "候选区索引字体大小": 16,
      "候选区候选字体大小": 20,
      "候选区注释字体大小": 16,

      "预编辑区编码字体大小": 13,

      "工具栏区按钮text前景字体大小": 16.5,
      "工具栏区按钮SF前景字体大小": 16.5,

      "字母键前景字体大小": 20,
      "shift状态字母前景字体大小": 21,
      "功能键text前景字体大小": 16,
      "功能键SF前景字体大小": 20,

      "上划前景字体大小": 11,
      "下划前景字体大小": 8,

      "气泡前景字体大小": 20,

      "长按前景字体大小": 14,

      "全半角标前景字体大小": 8,

      "浮动键盘按钮text前景字体大小": 11,
      "浮动键盘按钮SF前景字体大小": 20,

    },
    landscape: self.portrait
  },
  iPad: {
    portrait: $.iPhone.portrait,
    landscape: $.iPhone.landscape,
    floating: self.portrait,
  },
};


function(fontSize, device="iPhone", orientation="portrait")

  std.get(
    table[device][orientation],
    fontSize,
    error "fontSize not found" + fontSize
  )




/*

字体相关：

fontSize:
    以 em 结尾。表示字体大小为标准字体大小的倍数。示例：fontSize: 1.5em，表示字体大小为标准字体大小的 1.5 倍。

    设备系列字体大小参考	             设备
    14	                      iPhone SE, 8 等小屏设备
    15	                      iPhone X, XS, 11 Pro, 12 mini 等中屏设备
    16	                      iPhone Plus, XS Max, 11, 11 Pro Max 等大屏设备
    17	                      iPad

fontWeight：
    值              	说明
    ultraLight	
    thin	
    light	
    regular          	默认值
    medium	
    semibold	
    bold	
    heavy	
    black	

*/