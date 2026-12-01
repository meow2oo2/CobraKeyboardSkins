// lib/layouts/layout.libsonnet

local button = (import '../../imports.libsonnet').name.buttonName;


{
  iPhone:{
    portrait: {
      keyboardLayout: [
        {
          VStack: {
            style: "narrowVStackStyle",
            subviews: [
              {
                Cell: button.t9SymButton,
              },
              {
                Cell: button.ottButton,
              },
            ],
          },
        },
        {
          VStack: {
            subviews: [
              {
                HStack: {
                  subviews: [
                    {
                      Cell: button.oneButton,
                    },
                    {
                      Cell: button.twoButton,
                    },
                    {
                      Cell: button.threeButton,
                    },
                  ],
                },
              },
              {
                HStack: {
                  subviews: [
                    {
                      Cell: button.fourButton,
                    },
                    {
                      Cell: button.fiveButton,
                    },
                    {
                      Cell: button.sixButton,
                    },
                  ],
                },
              },
              {
                HStack: {
                  subviews: [
                    {
                      Cell: button.sevenButton,
                    },
                    {
                      Cell: button.eightButton,
                    },
                    {
                      Cell: button.nineButton,
                    },
                  ],
                },
              },
              {
                HStack: {
                  subviews: [
                    {
                      Cell: button.toggle_LButton,
                    },
                    {
                      Cell: button.spaceButton,
                    },
                    {
                      Cell: button.toggle_RButton,
                    },
                  ],
                },
              },
            ],
          },
        },
        {
          VStack: {
            style: "narrowVStackStyle",
            subviews: [
              {
                Cell: button.backspaceButton,
              },
              {
                Cell: button.fun_RButton,
              },
              {
                Cell: button.enterButton,
              },
            ],
          },
        },
      ],
      narrowVStackStyle: {size: {width: { percentage: 0.18 }}},
    },
    landscape: {
      keyboardLayout: [
        {
          VStack: {
            style: "halfVStackStyle",
            subviews: [
              {
                VStack: {
                  style: "narrowVStackStylex",
                  subviews: [
                    {
                      Cell: button.t9SymButton,
                    },
                  ],
                },
              },
              {
                VStack: {
                  subviews: [
                    {
                      Cell: button.verticalCandidatesButton,
                    },
                  ],
                },
              },
            ],
          },
        },
        {
          VStack: {
            // style: "halfVStackStyle",
            subviews: [
              {
                VStack: {
                  style: "narrowVStackStyle",
                  subviews: [
                    {
                      Cell: button.t9SymButton,
                    },
                    {
                      Cell: button.ottButton,
                    },
                  ],
                },
              },
              {
                VStack: {
                  subviews: [
                    {
                      HStack: {
                        subviews: [
                          {
                            Cell: button.oneButton,
                          },
                          {
                            Cell: button.twoButton,
                          },
                          {
                            Cell: button.threeButton,
                          },
                        ],
                      },
                    },
                    {
                      HStack: {
                        subviews: [
                          {
                            Cell: button.fourButton,
                          },
                          {
                            Cell: button.fiveButton,
                          },
                          {
                            Cell: button.sixButton,
                          },
                        ],
                      },
                    },
                    {
                      HStack: {
                        subviews: [
                          {
                            Cell: button.sevenButton,
                          },
                          {
                            Cell: button.eightButton,
                          },
                          {
                            Cell: button.nineButton,
                          },
                        ],
                      },
                    },
                    {
                      HStack: {
                        subviews: [
                          {
                            Cell: button.toggle_LButton,
                          },
                          {
                            Cell: button.spaceButton,
                          },
                          {
                            Cell: button.toggle_RButton,
                          },
                        ],
                      },
                    },
                  ],
                },
              },
              {
                VStack: {
                  style: "narrowVStackStyle",
                  subviews: [
                    {
                      Cell: button.backspaceButton,
                    },
                    {
                      Cell: button.fun_RButton,
                    },
                    {
                      Cell: button.enterButton,
                    },
                  ],
                },
              },
            ],
          },
        },
      ],
      halfVStackStyle: {size: {width: { percentage: 0.45 }}},
      narrowVStackStyle: {size: {width: { percentage: 0.17 }}},
      narrowVStackStylex: {size: {width: { percentage: 0.18 }}},
    }
  },
  iPad: {
    portrait: $.iPhone.portrait,
    landscape: $.iPhone.landscape,
    floating: self.portrait,
  },
}