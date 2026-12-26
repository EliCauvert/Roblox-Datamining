-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.5ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local FFlagMomentsCommentRowRedesignModule = require(Moments.Flags.FFlagMomentsCommentRowRedesign)
local FFlagMomentsCommentRowTrailingReactionModule = require(Moments.Flags.FFlagMomentsCommentRowTrailingReaction)
local GetLineHeightsModule = require(script.Parent.getLineHeights)
local Skeleton = FoundationModule.Skeleton
local View = FoundationModule.View
local Radius = FoundationModule.Enums.Radius
local UseTokensFunction = FoundationModule.Hooks.useTokens

return function(Frame)
	-- upvalues: UseTokensFunction (copy), GetLineHeightsModule (copy), FFlagMomentsCommentRowRedesignModule (copy), ReactModule (copy), View (copy), Skeleton (copy), Radius (copy), FFlagMomentsCommentRowTrailingReactionModule (copy)
	local UseTokensResult = UseTokensFunction()
	local Size300 = UseTokensResult.Size.Size_300
	local LineHeightsModule = GetLineHeightsModule(if FFlagMomentsCommentRowRedesignModule then UseTokensResult.Typography.TitleMedium else UseTokensResult.Typography.TitleSmall)
	local Size800 = if FFlagMomentsCommentRowRedesignModule then UseTokensResult.Size.Size_800 else UseTokensResult.Size.Size_700
	local LineHeightsModule1, LineHeightsModule2 = GetLineHeightsModule(UseTokensResult.Typography.BodyMedium)
	local Elements = {}
	
	for LayoutOrder, BodyLineWidth in Frame.bodyLineWidths do
		Elements[`Line{LayoutOrder}`] = ReactModule.createElement(View, {
			tag = "row align-y-center",
			LayoutOrder = LayoutOrder,
			Size = UDim2.new(1, 0, 0, if LayoutOrder == 1 then LineHeightsModule1 else LineHeightsModule2)
		}, {
			Bar = ReactModule.createElement(Skeleton, {
				Size = UDim2.new(BodyLineWidth, 0, 0, Size300),
				radius = Radius.Medium,
				testId = `{Frame.testId}--body-line-{LayoutOrder}`
			})
		})
	end
	return ReactModule.createElement(View, {
		LayoutOrder = Frame.LayoutOrder,
		tag = {
			["row gap-medium size-full-0 auto-y padding-top-small"] = true,
			["padding-bottom-small"] = FFlagMomentsCommentRowRedesignModule
		},
		testId = Frame.testId
	}, {
		Avatar = ReactModule.createElement(Skeleton, {
			LayoutOrder = 1,
			Size = UDim2.fromOffset(Size800, Size800),
			radius = Radius.Circle,
			testId = `{Frame.testId}--avatar`
		}),
		TextColumn = ReactModule.createElement(View, {
			LayoutOrder = 2,
			tag = {
				["col fill auto-y"] = true,
				["gap-xsmall"] = FFlagMomentsCommentRowRedesignModule,
				["gap-small"] = not FFlagMomentsCommentRowRedesignModule
			}
		}, {
			MainContent = ReactModule.createElement(View, {
				LayoutOrder = 1,
				tag = {
					["col size-full-0 auto-y"] = true,
					["gap-xxsmall"] = FFlagMomentsCommentRowRedesignModule,
					["gap-xsmall"] = not FFlagMomentsCommentRowRedesignModule
				}
			}, {
				Header = ReactModule.createElement(View, {
					LayoutOrder = 1,
					tag = "row align-y-center gap-medium",
					Size = UDim2.new(1, 0, 0, LineHeightsModule)
				}, {
					Author = ReactModule.createElement(Skeleton, {
						LayoutOrder = 1,
						Size = UDim2.fromOffset(Frame.authorWidth, Size300),
						radius = Radius.Medium,
						testId = `{Frame.testId}--author`
					}),
					Timestamp = if FFlagMomentsCommentRowRedesignModule then nil else ReactModule.createElement(Skeleton, {
						LayoutOrder = 2,
						Size = UDim2.fromOffset(Frame.timestampWidth, Size300),
						radius = Radius.Medium,
						testId = `{Frame.testId}--timestamp`
					})
				}),
				Body = ReactModule.createElement(View, { LayoutOrder = 2, tag = "col size-full-0 auto-y" }, Elements)
			}),
			Reaction = if FFlagMomentsCommentRowRedesignModule then nil else ReactModule.createElement(View, {
				LayoutOrder = 2,
				tag = "row align-y-center gap-xsmall auto-xy padding-bottom-small",
				testId = `{Frame.testId}--reaction`
			}, {
				Icon = ReactModule.createElement(Skeleton, {
					LayoutOrder = 1,
					Size = UDim2.fromOffset(UseTokensResult.Size.Size_500, UseTokensResult.Size.Size_500),
					radius = Radius.Circle
				}),
				Count = ReactModule.createElement(Skeleton, {
					LayoutOrder = 2,
					Size = UDim2.fromOffset(UseTokensResult.Size.Size_400, Size300),
					radius = Radius.Medium
				})
			}),
			Footer = if FFlagMomentsCommentRowRedesignModule then ReactModule.createElement(View, {
				LayoutOrder = 2,
				tag = "row align-y-center gap-small",
				Size = UDim2.new(1, 0, 0, UseTokensResult.Size.Size_600),
				testId = `{Frame.testId}--footer`
			}, {
				Timestamp = ReactModule.createElement(View, { LayoutOrder = 1, tag = "row align-y-center fill auto-y" }, {
					Bar = ReactModule.createElement(Skeleton, {
						Size = UDim2.fromOffset(Frame.timestampWidth, Size300),
						radius = Radius.Medium,
						testId = `{Frame.testId}--timestamp`
					})
				}),
				Reaction = if FFlagMomentsCommentRowTrailingReactionModule then nil else ReactModule.createElement(View, {
					LayoutOrder = 2,
					tag = "row align-y-center gap-xsmall auto-xy padding-right-small",
					testId = `{Frame.testId}--reaction`
				}, {
					Icon = ReactModule.createElement(Skeleton, {
						LayoutOrder = 1,
						Size = UDim2.fromOffset(UseTokensResult.Size.Size_400, UseTokensResult.Size.Size_400),
						radius = Radius.Circle
					}),
					Count = ReactModule.createElement(Skeleton, {
						LayoutOrder = 2,
						Size = UDim2.fromOffset(UseTokensResult.Size.Size_400, Size300),
						radius = Radius.Medium,
						testId = `{Frame.testId}--reaction-count`
					})
				})
			}) else nil
		}),
		Trailing = if FFlagMomentsCommentRowTrailingReactionModule then ReactModule.createElement(View, {
			LayoutOrder = 3,
			tag = "col align-x-right align-y-center self-stretch auto-x"
		}, {
			Reaction = ReactModule.createElement(View, {
				tag = "row align-y-center gap-xsmall auto-xy",
				padding = {
					right = UDim.new(0, (UseTokensResult.Size.Size_600 - UseTokensResult.Size.Size_400) / 2)
				},
				testId = `{Frame.testId}--reaction`
			}, {
				Icon = ReactModule.createElement(Skeleton, {
					LayoutOrder = 1,
					Size = UDim2.fromOffset(UseTokensResult.Size.Size_400, UseTokensResult.Size.Size_400),
					radius = Radius.Circle
				}),
				Count = ReactModule.createElement(Skeleton, {
					LayoutOrder = 2,
					Size = UDim2.fromOffset(UseTokensResult.Size.Size_400, Size300),
					radius = Radius.Medium,
					testId = `{Frame.testId}--reaction-count`
				})
			})
		}) else nil
	})
end