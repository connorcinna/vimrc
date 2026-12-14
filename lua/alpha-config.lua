local header = {
	type = "text",
	val = {
		[[                           ^"::i+<~>;:,",:::^                        ]],
		[[                       ^,:l[t(/fjjrxr({)))f/;"^                      ]],
		[[    ^,,^^           ":~nOCt(rncUCL00Jz((rcJQXl,                      ]],
		[[    ,tdx!:"^      ^,!wq0v)ncU00v|fcOLYtx0qbbpQI"                     ]],
		[[   ^:fpqwmJ?:,^^  ,~pmCnrz0mj l/n<I|mQvJw)<!?Y?:^                    ]],
		[[   ^:]mmmmmmZ0fl:;_pZLJYLpbb[.>cL)IjYv]+1)umu]r:^                    ]],
		[[    ,!000000OZwqqLmUzf[+~+~<-{/))jXY(xpabQx[tOt;^                    ]],
		[[    "IXUJCQ0QCUJOddLx{[]-_-?[{/xuJOq0CJXzcXJvj//?;:^                 ]],
		[[    ^;jYYUCLCJCLZbbQnf/tfrnzCOqpqX|)1}[_<<<<}wapJXu;"                ]],
		[[    ^:1UXXLZmwwqdZcZUYJQZwppdp0vft{}]-~<<~+_--(mohv;^       ^^^^     ]],
		[[     ^,I)LCZwOQCCQZqqmwqppm0CXcnx/)1}]-__-?[1}]/O#{:^      ^;]i,     ]],
		[[        ":>cOwwmwwmwbbdpUuuvxt/{1[{)11{{}[}{)1{1fXz>:"^   ^;?-?:^    ]],
		[[          ^,;{Zmwqw0qpCnxkp/1_I+}}}1))))1{{1))1)|fJLJ(;:"":_l,il,    ]],
		[[             ",::,;lUjxoz1]<,^;\]\]\]jx](1--??][[[\]\]}|xccrrf(1;    ]],
		[[                  ,-cu*(?+l"^:]I^;^[<-+~~~~~~?-_?--]<;       ^^~I^   ]],
		[[                  :(YMt]+!II>[t}<l LO,h88WajU~~h{O8*ilI:"^^^",l]I,   ]],
		[[                 ^:Upu_+_??-+~_>Ut^ut{[]??-?][)txnfrcv!;I!<<!I:,^    ]],
		[[                 ^iOpc(?+~~<>>~kz-+[/ttjvUUcXJJCLLLQOQY?;,"^         ]],
		[[                 ,]OvZ*8%%8W*Z(]{(/rzYXYYYznxncuuYQOmOr:^            ]],
		[[                 ,>mCvnxncXz|?[|fjnuunxjf/{-+_?]}jcJQCz;^            ]],
		[[                  ,:|CXvnt1}1(/trftt|/({{}[][{(///xXLq}:^            ]],
		[[                   ^,;fOJ/|jjjft||((()))1)((fxcYnxvXJQI,             ]],
		[[                     ^,;/wcxjt/((((|t/tffjnvcULJXYUC0x;^             ]],
		[[                       ^,;)UYYXXXXzvunt|{?+>lIIII;;::,"              ]],
		[[                         ^",:,,,,""^^^^^^                            ]],
		[[                                                                     ]],
		[[                                                                     ]],
		[[                             Something need doing?                   ]],
	},
	opts = {
		position = "center",
		hl = "Number",
	},
}

local default_terminal = {
	type = "terminal",
	command = nil,
	width = 69,
	height = 8,
	opts = {
		redraw = true,
		window_config = {},
	},
}
local footer = {
	type = "text",
	val = "",
	opts = {
		position = "center",
		hl = "Number",
	},
}
local section = {
	terminal = default_terminal,
	header = header,
	buttons = {
		type = "group",
		val = {},
		opts = {
			spacing = 1,
		},
	},
	footer = footer,
}
local config = {
	layout = {
		{ type = "padding", val = 2 },
		section.header,
		{ type = "padding", val = 2 },
		section.buttons,
		section.footer,
	},
	opts = {
		margin = 5,
	},
}
return { config = config }
