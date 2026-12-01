// lib/layouts/layout.libsonnet


local layoutTemplate = {
  std_26key:     import 'layoutTemplate/std_26key.libsonnet', // 标准26键布局
  split_26key:   import 'layoutTemplate/split_26key.libsonnet', // 横屏两分26键布局
  std_t9key:     import 'layoutTemplate/std_t9key.libsonnet',
  std_sym_26:    import 'layoutTemplate/std_sym_26.libsonnet',
  split_sym_26:  import 'layoutTemplate/split_sym_26.libsonnet',

};

function(device, orientation, layoutType="std_26key")

  local layoutData = std.get(layoutTemplate, layoutType, error "Unknown layout type: " + layoutType);
  
  layoutData[device][orientation]
  + {
    keyboardStyle: {
      backgroundStyle: "keyboardBackgroundStyle"
    }
  }