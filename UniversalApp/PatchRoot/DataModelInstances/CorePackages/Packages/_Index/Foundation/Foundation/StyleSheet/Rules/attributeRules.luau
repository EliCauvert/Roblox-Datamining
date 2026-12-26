-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 15.4ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local DashModule = require(Foundation.Parent.Dash)
local _ = require(Foundation.Providers.Style.Tokens)
local _ = require(script.Parent.Types)
local CornerRulesModule = require(script.Parent.cornerRules)
local ShadowRulesModule = require(script.Parent.shadowRules)
local TokenAttributePascalNameModule = require(script.Parent.Parent.tokenAttributePascalName)

local function kebabToPascal(Name: string)
	return (Name:gsub("^%-?(.)", function(Text: string): string
		return Text:upper()
	end):gsub("%-(.)", function(Text: string): string
		return Text:upper()
	end))
end

local function getTextPadding(Label, p1): UDim --[[ Line: 41 | Recovered 2 calls inlined by the compiler ]]
	return (UDim.new(0, (Label.TextSize / p1 * (Label.LineHeight * p1) - Label.TextSize) / 2))
end

local function DefaultSizeRules(Label, NominalScale)
	-- upvalues: getTextPadding (copy)
	return {
		{
			tag = "text-size-defaults",
			priority = -1,
			properties = {
				TextSize = "$TextSizeBodyLarge",
				LineHeight = Label.LineHeight
			},
			children = {
				{
					tag = "text-size-defaults",
					pseudo = "UIPadding",
					priority = -1,
					properties = {
						PaddingTop = "$TextPaddingBodyLarge",
						PaddingBottom = "$TextPaddingBodyLarge"
					},
					attributes = {
						{
							name = "TextPaddingBodyLarge",
							value = getTextPadding(Label, NominalScale)
						}
					}
				}
			},
			attributes = { { name = "TextSizeBodyLarge", value = Label.TextSize } }
		}
	}
end

local function ListLayoutSpacingRules(Gaps, Gutters)
	-- upvalues: kebabToPascal (copy), DashModule (copy)
	local List = {}
	
	for _, Gap in Gaps do
		local KebabToPascalResult = kebabToPascal(Gap.name)
		table.insert(List, {
			pseudo = "UIListLayout",
			tag = `gap-{Gap.name}`,
			properties = { Padding = `$Gap{KebabToPascalResult}` },
			attributes = { { name = `Gap{KebabToPascalResult}`, value = Gap.size } }
		})
	end
	local List1 = {}
	
	for _, Gutter in Gutters do
		local KebabToPascalResult = kebabToPascal(Gutter.name)
		table.insert(List1, {
			pseudo = "UIListLayout",
			tag = `gutter-{Gutter.name}`,
			properties = { Padding = `$Gutter{KebabToPascalResult}` },
			attributes = {
				{
					name = `Gutter{KebabToPascalResult}`,
					value = Gutter.size
				}
			}
		})
	end
	return DashModule.joinArrays(List, List1)
end

local function CornerRules(p1)
	-- upvalues: CornerRulesModule (copy), kebabToPascal (copy)
	return CornerRulesModule(p1, function(p2)
		-- upvalues: kebabToPascal (upval)
		local v1 = kebabToPascal(p2.name)
		
		return {
			cornerValue = `$Radius{v1}`,
			attributes = { { name = `Radius{v1}`, value = p2.size } }
		}
	end)
end

local function ShadowRules(p1)
	-- upvalues: ShadowRulesModule (copy)
	return ShadowRulesModule(p1)
end

local function SizeRules(List)
	-- upvalues: kebabToPascal (copy)
	local List1 = {}
	
	for _, Value in List do
		local KebabToPascalResult = kebabToPascal(Value.name)
		table.insert(List1, {
			tag = `size-{Value.name}`,
			properties = { Size = `$Size{KebabToPascalResult}` },
			attributes = {
				{
					name = `Size{KebabToPascalResult}`,
					value = UDim2.new(Value.size, Value.size)
				}
			}
		})
		
		for _, Value1 in List do
			local KebabToPascalResult1 = kebabToPascal(Value1.name)
			table.insert(List1, {
				tag = `size-{Value.name}-{Value1.name}`,
				properties = {
					Size = `$Size{KebabToPascalResult}_{KebabToPascalResult1}`
				},
				attributes = {
					{
						name = `Size{KebabToPascalResult}_{KebabToPascalResult1}`,
						value = UDim2.new(Value.size, Value1.size)
					}
				}
			})
		end
	end
	return List1
end

local function TypographyRules(Typography, NominalScale)
	-- upvalues: kebabToPascal (copy), getTextPadding (copy)
	local List = {}
	
	for i, Label in Typography do
		local KebabToPascalResult = kebabToPascal(i)
		table.insert(List, {
			tag = `text-{i}`,
			properties = {
				FontFace = `$Font{KebabToPascalResult}`,
				TextSize = `$TextSize{KebabToPascalResult}`,
				LineHeight = Label.LineHeight
			},
			attributes = {
				{ name = `Font{KebabToPascalResult}`, value = Label.Font },
				{
					name = `TextSize{KebabToPascalResult}`,
					value = Label.TextSize
				}
			},
			children = {
				{
					pseudo = "UIPadding",
					priority = 0,
					tag = `text-{i}`,
					properties = {
						PaddingTop = `$TextPadding{KebabToPascalResult}`,
						PaddingBottom = `$TextPadding{KebabToPascalResult}`
					},
					attributes = {
						{
							name = `TextPadding{KebabToPascalResult}`,
							value = getTextPadding(Label, NominalScale)
						}
					}
				}
			}
		})
	end
	return List
end

local function PaddingRules(List, List1)
	-- upvalues: kebabToPascal (copy)
	local List2 = {}
	local Config = {
		x = { "PaddingLeft", "PaddingRight" },
		y = { "PaddingTop", "PaddingBottom" },
		top = { "PaddingTop" },
		bottom = { "PaddingBottom" },
		left = { "PaddingLeft" },
		right = { "PaddingRight" }
	}
	
	for _, Value in List do
		local KebabToPascalResult = kebabToPascal(Value.name)
		table.insert(List2, {
			pseudo = "UIPadding",
			tag = `padding-{Value.name}`,
			properties = {
				PaddingTop = `$Padding{KebabToPascalResult}`,
				PaddingBottom = `$Padding{KebabToPascalResult}`,
				PaddingLeft = `$Padding{KebabToPascalResult}`,
				PaddingRight = `$Padding{KebabToPascalResult}`
			},
			attributes = {
				{
					name = `Padding{KebabToPascalResult}`,
					value = Value.size
				}
			}
		})
	end
	for _, Value1 in List1 do
		local KebabToPascalResult = kebabToPascal(Value1.name)
		table.insert(List2, {
			pseudo = "UIPadding",
			tag = `margin-{Value1.name}`,
			properties = {
				PaddingTop = `$Margin{KebabToPascalResult}`,
				PaddingBottom = `$Margin{KebabToPascalResult}`,
				PaddingLeft = `$Margin{KebabToPascalResult}`,
				PaddingRight = `$Margin{KebabToPascalResult}`
			},
			attributes = {
				{
					name = `Margin{KebabToPascalResult}`,
					value = Value1.size
				}
			}
		})
	end
	for i, Value2 in Config do
		for _, Value3 in List do
			local KebabToPascalResult = kebabToPascal(Value3.name)
			local Properties = {}
			
			for _, Value4 in Value2 do
				Properties[Value4] = `$Padding{KebabToPascalResult}`
			end
			table.insert(List2, {
				pseudo = "UIPadding",
				tag = `padding-{i}-{Value3.name}`,
				properties = Properties,
				attributes = {
					{
						name = `Padding{KebabToPascalResult}`,
						value = Value3.size
					}
				}
			})
		end
		for _, Value5 in List1 do
			local KebabToPascalResult = kebabToPascal(Value5.name)
			local Properties = {}
			
			for _, Value6 in Value2 do
				Properties[Value6] = `$Margin{KebabToPascalResult}`
			end
			table.insert(List2, {
				pseudo = "UIPadding",
				tag = `margin-{i}-{Value5.name}`,
				properties = Properties,
				attributes = {
					{
						name = `Margin{KebabToPascalResult}`,
						value = Value5.size
					}
				}
			})
		end
	end
	return List2
end

local Config = {
	Content = { "content" },
	Stroke = { "stroke" },
	Shift = { "bg" },
	Surface = { "bg" },
	OverMedia = { "bg" },
	System = { "bg", "content", "stroke" },
	Extended = {},
	Common = {},
	Selection = {},
	State = {},
	None = {}
}

local function GuiObjectDefaultRules()
	return {
		{
			tag = "gui-object-defaults",
			priority = -1,
			properties = { BackgroundTransparency = 1 }
		}
	}
end

local function DefaultFontRules(p1)
	return {
		{
			tag = "text-defaults",
			priority = -1,
			properties = { FontFace = "$FontBodyLarge" },
			attributes = {
				{
					name = "FontBodyLarge",
					value = p1.Typography.BodyLarge.Font
				}
			}
		}
	}
end

local function DefaultColorRules(p1)
	return {
		{
			tag = "text-color-defaults",
			priority = -1,
			properties = {
				TextColor3 = "$ColorContentDefaultColor3",
				TextTransparency = "$ColorContentDefaultTransparency"
			},
			attributes = {
				{
					name = "ColorContentDefaultColor3",
					value = p1.Color.Content.Default.Color3
				},
				{
					name = "ColorContentDefaultTransparency",
					value = p1.Color.Content.Default.Transparency
				}
			}
		}
	}
end

local function BackgroundRules(Colors, Variants)
	-- upvalues: Config (copy), TokenAttributePascalNameModule (copy), kebabToPascal (copy)
	local List = {}
	
	for i, Color in Colors do
		if table.find(Config[i], "bg") then
			for i1, Value in Color do
				local KenAttributePascalNameModule = TokenAttributePascalNameModule(i, i1)
				table.insert(List, {
					tag = `bg-{i1}`,
					properties = {
						BackgroundColor3 = `$Color{i}{KenAttributePascalNameModule}Color3`,
						BackgroundTransparency = `$Color{i}{KenAttributePascalNameModule}Transparency`
					},
					attributes = {
						{
							name = `Color{i}{KenAttributePascalNameModule}Color3`,
							value = Value.Color3
						},
						{
							name = `Color{i}{KenAttributePascalNameModule}Transparency`,
							value = Value.Transparency
						}
					}
				})
			end
		end
	end
	for i1, Variant in Variants do
		local KebabToPascalResult = kebabToPascal(i1)
		table.insert(List, {
			tag = `bg-{i1}`,
			properties = {
				BackgroundColor3 = `$Color{KebabToPascalResult}BackgroundColor3`,
				BackgroundTransparency = `$Color{KebabToPascalResult}BackgroundTransparency`
			},
			attributes = {
				{
					name = `Color{KebabToPascalResult}BackgroundColor3`,
					value = Variant.Background.Color3
				},
				{
					name = `Color{KebabToPascalResult}BackgroundTransparency`,
					value = Variant.Background.Transparency
				}
			}
		})
	end
	return List
end

local function StrokeSizeRules(Strokes)
	-- upvalues: kebabToPascal (copy)
	local List = {}
	
	for _, Stroke in Strokes do
		if Stroke.name ~= "none" then
			local KebabToPascalResult = kebabToPascal(Stroke.name)
			table.insert(List, {
				pseudo = "UIStroke",
				tag = `stroke-{Stroke.name}`,
				properties = { Thickness = `$StrokeThickness{KebabToPascalResult}` },
				attributes = {
					{
						name = `StrokeThickness{KebabToPascalResult}`,
						value = Stroke.size
					}
				}
			})
		end
	end
	return List
end

local function StrokeRules(Colors, Variants)
	-- upvalues: Config (copy), TokenAttributePascalNameModule (copy), kebabToPascal (copy)
	local List = {}
	
	for i, Color in Colors do
		if table.find(Config[i], "stroke") then
			for i1, Value in Color do
				local KenAttributePascalNameModule = TokenAttributePascalNameModule(i, i1)
				table.insert(List, {
					pseudo = "UIStroke",
					tag = `stroke-{i1}`,
					properties = {
						Color = `$Color{i}{KenAttributePascalNameModule}Color3`,
						Transparency = `$Color{i}{KenAttributePascalNameModule}Transparency`
					},
					attributes = {
						{
							name = `Color{i}{KenAttributePascalNameModule}Color3`,
							value = Value.Color3
						},
						{
							name = `Color{i}{KenAttributePascalNameModule}Transparency`,
							value = Value.Transparency
						}
					}
				})
			end
		end
	end
	for i1, Variant in Variants do
		local KebabToPascalResult = kebabToPascal(i1)
		table.insert(List, {
			pseudo = "UIStroke",
			tag = `stroke-{i1}`,
			properties = {
				Color = `$Color{KebabToPascalResult}BorderColor3`,
				Transparency = `$Color{KebabToPascalResult}BorderTransparency`
			},
			attributes = {
				{
					name = `Color{KebabToPascalResult}BorderColor3`,
					value = Variant.Border.Color3
				},
				{
					name = `Color{KebabToPascalResult}BorderTransparency`,
					value = Variant.Border.Transparency
				}
			}
		})
	end
	for i2, BorderStrokePosition in {
		center = Enum.BorderStrokePosition.Center,
		inner = Enum.BorderStrokePosition.Inner,
		outer = Enum.BorderStrokePosition.Outer
	} do
		table.insert(List, {
			pseudo = "UIStroke",
			tag = `stroke-position-{i2}`,
			properties = { BorderStrokePosition = BorderStrokePosition }
		})
	end
	return List
end

local function ContentRules(Colors, Variants)
	-- upvalues: Config (copy), TokenAttributePascalNameModule (copy), kebabToPascal (copy)
	local List = {}
	
	for i, Color in Colors do
		if table.find(Config[i], "content") then
			for i1, Value in Color do
				local KenAttributePascalNameModule = TokenAttributePascalNameModule(i, i1)
				table.insert(List, {
					tag = `content-{i1}`,
					properties = {
						ImageColor3 = `$Color{i}{KenAttributePascalNameModule}Color3`,
						ImageTransparency = `$Color{i}{KenAttributePascalNameModule}Transparency`,
						TextColor3 = `$Color{i}{KenAttributePascalNameModule}Color3`,
						TextTransparency = `$Color{i}{KenAttributePascalNameModule}Transparency`
					},
					attributes = {
						{
							name = `Color{i}{KenAttributePascalNameModule}Color3`,
							value = Value.Color3
						},
						{
							name = `Color{i}{KenAttributePascalNameModule}Transparency`,
							value = Value.Transparency
						}
					}
				})
			end
		end
	end
	for i1, Variant in Variants do
		local KebabToPascalResult = kebabToPascal(i1)
		table.insert(List, {
			tag = `content-{i1}`,
			properties = {
				ImageColor3 = `$Color{KebabToPascalResult}ForegroundColor3`,
				ImageTransparency = `$Color{KebabToPascalResult}ForegroundTransparency`,
				TextColor3 = `$Color{KebabToPascalResult}ForegroundColor3`,
				TextTransparency = `$Color{KebabToPascalResult}ForegroundTransparency`
			},
			attributes = {
				{
					name = `Color{KebabToPascalResult}ForegroundColor3`,
					value = Variant.Foreground.Color3
				},
				{
					name = `Color{KebabToPascalResult}ForegroundTransparency`,
					value = Variant.Foreground.Transparency
				}
			}
		})
	end
	return List
end

local function DeprecatedColorRules(Colors)
	-- upvalues: TokenAttributePascalNameModule (copy)
	local List = {}
	
	for Text, Value in Colors.System do
		local Segment = Text:sub(8)
		local System = TokenAttributePascalNameModule("System", Text)
		table.insert(List, {
			tag = `bg-{Segment}`,
			properties = {
				BackgroundColor3 = `$ColorSystem{System}Color3`,
				BackgroundTransparency = `$ColorSystem{System}Transparency`
			},
			attributes = {
				{ name = `ColorSystem{System}Color3`, value = Value.Color3 },
				{
					name = `ColorSystem{System}Transparency`,
					value = Value.Transparency
				}
			},
			deprecatedFor = `bg-{Text}`
		})
		
		if Segment ~= "emphasis" then
			table.insert(List, {
				tag = `content-{Segment}`,
				properties = {
					ImageColor3 = `$ColorSystem{System}Color3`,
					ImageTransparency = `$ColorSystem{System}Transparency`,
					TextColor3 = `$ColorSystem{System}Color3`,
					TextTransparency = `$ColorSystem{System}Transparency`
				},
				attributes = {
					{ name = `ColorSystem{System}Color3`, value = Value.Color3 },
					{
						name = `ColorSystem{System}Transparency`,
						value = Value.Transparency
					}
				},
				deprecatedFor = `content-{Text}`
			})
			table.insert(List, {
				pseudo = "UIStroke",
				tag = `stroke-{Segment}`,
				properties = {
					Color = `$ColorSystem{System}Color3`,
					Transparency = `$ColorSystem{System}Transparency`
				},
				attributes = {
					{ name = `ColorSystem{System}Color3`, value = Value.Color3 },
					{
						name = `ColorSystem{System}Transparency`,
						value = Value.Transparency
					}
				},
				deprecatedFor = `stroke-{Text}`
			})
		end
	end
	return List
end

local function EngineDefaultBypassRules()
	return {
		{
			tag = "x-default-transparency",
			properties = { BackgroundTransparency = 0 }
		},
		{
			tag = "x-default-text-size",
			properties = { TextSize = 8 }
		}
	}
end

local function ListLayoutRules()
	-- upvalues: DashModule (copy)
	local List = {
		{
			tag = "row",
			pseudo = "UIListLayout",
			properties = {
				FillDirection = Enum.FillDirection.Horizontal,
				SortOrder = Enum.SortOrder.LayoutOrder
			}
		},
		{
			tag = "col",
			pseudo = "UIListLayout",
			properties = {
				FillDirection = Enum.FillDirection.Vertical,
				SortOrder = Enum.SortOrder.LayoutOrder
			}
		}
	}
	local List1 = {
		{
			tag = "align-x-left",
			pseudo = "UIListLayout",
			properties = { HorizontalAlignment = Enum.HorizontalAlignment.Left }
		},
		{
			tag = "align-x-center",
			pseudo = "UIListLayout",
			properties = { HorizontalAlignment = Enum.HorizontalAlignment.Center }
		},
		{
			tag = "align-x-right",
			pseudo = "UIListLayout",
			properties = { HorizontalAlignment = Enum.HorizontalAlignment.Right }
		},
		{
			tag = "align-y-top",
			pseudo = "UIListLayout",
			properties = { VerticalAlignment = Enum.VerticalAlignment.Top }
		},
		{
			tag = "align-y-center",
			pseudo = "UIListLayout",
			properties = { VerticalAlignment = Enum.VerticalAlignment.Center }
		},
		{
			tag = "align-y-bottom",
			pseudo = "UIListLayout",
			properties = { VerticalAlignment = Enum.VerticalAlignment.Bottom }
		}
	}
	local List2 = {
		{
			tag = "wrap",
			pseudo = "UIListLayout",
			properties = { Wraps = true }
		},
		{
			tag = "no-wrap",
			pseudo = "UIListLayout",
			properties = { Wraps = false }
		}
	}
	local List3 = {}
	
	for i, HorizontalFlex in {
		none = Enum.UIFlexAlignment.None,
		fill = Enum.UIFlexAlignment.Fill,
		around = Enum.UIFlexAlignment.SpaceAround,
		between = Enum.UIFlexAlignment.SpaceBetween,
		evenly = Enum.UIFlexAlignment.SpaceEvenly
	} do
		table.insert(List3, {
			pseudo = "UIListLayout",
			tag = `flex-{i}`,
			properties = {
				HorizontalFlex = HorizontalFlex,
				VerticalFlex = HorizontalFlex
			}
		})
		table.insert(List3, {
			pseudo = "UIListLayout",
			tag = `flex-x-{i}`,
			properties = { HorizontalFlex = HorizontalFlex }
		})
		table.insert(List3, {
			pseudo = "UIListLayout",
			tag = `flex-y-{i}`,
			properties = { VerticalFlex = HorizontalFlex }
		})
	end
	local List4 = {}
	
	for i1, ItemLineAlignment in {
		auto = Enum.ItemLineAlignment.Automatic,
		start = Enum.ItemLineAlignment.Start,
		center = Enum.ItemLineAlignment.Center,
		["end"] = Enum.ItemLineAlignment.End,
		stretch = Enum.ItemLineAlignment.Stretch
	} do
		table.insert(List4, {
			pseudo = "UIListLayout",
			tag = `items-{i1}`,
			properties = { ItemLineAlignment = ItemLineAlignment }
		})
	end
	return DashModule.joinArrays(List, List1, List2, List3, List4)
end

local function FlexItemRules()
	-- upvalues: DashModule (copy)
	local List = {
		{
			tag = "grow",
			pseudo = "UIFlexItem",
			properties = { FlexMode = Enum.UIFlexMode.Grow }
		},
		{
			tag = "shrink",
			pseudo = "UIFlexItem",
			properties = { FlexMode = Enum.UIFlexMode.Shrink }
		},
		{
			tag = "fill",
			pseudo = "UIFlexItem",
			properties = { FlexMode = Enum.UIFlexMode.Fill }
		},
		{
			tag = "no-flex",
			pseudo = "UIFlexItem",
			properties = { FlexMode = Enum.UIFlexMode.None }
		}
	}
	local List1 = {}
	local List2 = {}
	
	for GrowRatio in {
		1,
		2,
		3,
		4,
		5
	} do
		table.insert(List1, {
			pseudo = "UIFlexItem",
			tag = `grow-{GrowRatio}`,
			properties = { FlexMode = Enum.UIFlexMode.Custom, GrowRatio = GrowRatio }
		})
		table.insert(List2, {
			pseudo = "UIFlexItem",
			tag = `shrink-{GrowRatio}`,
			properties = {
				FlexMode = Enum.UIFlexMode.Custom,
				ShrinkRatio = GrowRatio
			}
		})
	end
	local List3 = {}
	
	for i, ItemLineAlignment in {
		auto = Enum.ItemLineAlignment.Automatic,
		start = Enum.ItemLineAlignment.Start,
		center = Enum.ItemLineAlignment.Center,
		["end"] = Enum.ItemLineAlignment.End,
		stretch = Enum.ItemLineAlignment.Stretch
	} do
		table.insert(List3, {
			pseudo = "UIFlexItem",
			tag = `self-{i}`,
			properties = { ItemLineAlignment = ItemLineAlignment }
		})
	end
	return DashModule.joinArrays(List, List1, List2, List3)
end

local function TextRules()
	local List = {}
	
	for i, TextXAlignment in {
		left = Enum.TextXAlignment.Left,
		center = Enum.TextXAlignment.Center,
		right = Enum.TextXAlignment.Right
	} do
		table.insert(List, {
			tag = `text-align-x-{i}`,
			properties = { TextXAlignment = TextXAlignment }
		})
	end
	for i1, TextYAlignment in {
		top = Enum.TextYAlignment.Top,
		center = Enum.TextYAlignment.Center,
		bottom = Enum.TextYAlignment.Bottom
	} do
		table.insert(List, {
			tag = `text-align-y-{i1}`,
			properties = { TextYAlignment = TextYAlignment }
		})
	end
	for i2, TextTruncate in {
		none = Enum.TextTruncate.None,
		["end"] = Enum.TextTruncate.AtEnd,
		split = Enum.TextTruncate.SplitWord
	} do
		table.insert(List, {
			tag = `text-truncate-{i2}`,
			properties = { TextTruncate = TextTruncate }
		})
	end
	table.insert(List, { tag = "text-wrap", properties = { TextWrapped = true } })
	table.insert(List, {
		tag = "text-no-wrap",
		properties = { TextWrapped = false }
	})
	
	return List
end

local function AutomaticSizeRules()
	local List = {}
	
	for i, AutomaticSize in {
		none = Enum.AutomaticSize.None,
		x = Enum.AutomaticSize.X,
		y = Enum.AutomaticSize.Y,
		xy = Enum.AutomaticSize.XY
	} do
		table.insert(List, {
			tag = `auto-{i}`,
			properties = { AutomaticSize = AutomaticSize }
		})
	end
	return List
end

local function PositionRules()
	local List = {}
	local Config = { top = 0, center = 0.5, bottom = 1 }
	
	for i, Value in { left = 0, center = 0.5, right = 1 } do
		for i1, Value1 in Config do
			table.insert(List, {
				tag = `position-{i1}-{i}`,
				properties = { Position = UDim2.fromScale(Value, Value1) }
			})
		end
	end
	return List
end

local function AnchorPointRules()
	local List = {}
	local Config = { top = 0, center = 0.5, bottom = 1 }
	
	for i, Value in { left = 0, center = 0.5, right = 1 } do
		for i1, Value1 in Config do
			table.insert(List, {
				tag = `anchor-{i1}-{i}`,
				properties = { AnchorPoint = Vector2.new(Value, Value1) }
			})
		end
	end
	return List
end

local function ClipsDescendantRules()
	return {
		{ tag = "clip", properties = { ClipsDescendants = true } },
		{
			tag = "no-clip",
			properties = { ClipsDescendants = false }
		}
	}
end

local function roundDecimals(Scale, A: number): number
	local B = 10 ^ A
	
	return math.round(Scale * B) / B
end

local function AspectRatioRules()
	local List = {}
	
	for _, Value in {
		{ 1, 1 },
		{ 5, 4 },
		{ 4, 3 },
		{ 3, 2 },
		{ 16, 9 },
		{ 2, 1 }
	} do
		table.insert(List, {
			pseudo = "UIAspectRatioConstraint",
			tag = `aspect-{Value[1]}-{Value[2]}`,
			properties = {
				AspectRatio = math.round(Value[1] / Value[2] * 1000) / 1000
			}
		})
		
		if Value[1] ~= Value[2] then
			table.insert(List, {
				pseudo = "UIAspectRatioConstraint",
				tag = `aspect-{Value[2]}-{Value[1]}`,
				properties = {
					AspectRatio = math.round(Value[2] / Value[1] * 1000) / 1000
				}
			})
		end
	end
	return List
end

return {
	rulesGenerator = function(p1, p2)
		-- upvalues: DashModule (copy), GuiObjectDefaultRules (copy), EngineDefaultBypassRules (copy), FlexItemRules (copy), TextRules (copy), AutomaticSizeRules (copy), PositionRules (copy), AnchorPointRules (copy), ClipsDescendantRules (copy), AspectRatioRules (copy), ListLayoutRules (copy), ListLayoutSpacingRules (copy), CornerRulesModule (copy), kebabToPascal (copy), ShadowRulesModule (copy), SizeRules (copy), StrokeSizeRules (copy), PaddingRules (copy), DefaultColorRules (copy), DeprecatedColorRules (copy), BackgroundRules (copy), StrokeRules (copy), ContentRules (copy), DefaultFontRules (copy), DefaultSizeRules (copy), TypographyRules (copy)
		local Colors = p2.colors
		local Variants = p2.variants
		local Typography = p2.typography
		
		return DashModule.joinArrays(GuiObjectDefaultRules(), EngineDefaultBypassRules(), FlexItemRules(), TextRules(), AutomaticSizeRules(), PositionRules(), AnchorPointRules(), ClipsDescendantRules(), (AspectRatioRules())), DashModule.joinArrays(ListLayoutRules(), ListLayoutSpacingRules(p2.gaps, p2.gutters), CornerRulesModule(p2.radii, function(p3)
			-- upvalues: kebabToPascal (upval)
			local v1 = kebabToPascal(p3.name)
			
			return {
				cornerValue = `$Radius{v1}`,
				attributes = { { name = `Radius{v1}`, value = p3.size } }
			}
		end), ShadowRulesModule(p1), SizeRules(p2.sizes), StrokeSizeRules(p2.strokes), (PaddingRules(p2.paddings, p2.margins))), DashModule.joinArrays(DefaultColorRules(p1), DeprecatedColorRules(Colors), BackgroundRules(Colors, Variants), StrokeRules(Colors, Variants), (ContentRules(Colors, Variants))), (DashModule.joinArrays(DefaultFontRules(p1), DefaultSizeRules(Typography["body-large"], p1.Config.Text.NominalScale), (TypographyRules(Typography, p1.Config.Text.NominalScale))))
	end
}