-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.0ms ]]

local Parent = script:FindFirstAncestor("GameFilters").Parent
local _ = require(Parent.DiscoveryTypes)
local FoundationModule = require(Parent.Foundation)
local RadioGroup = FoundationModule.RadioGroup
local View = FoundationModule.View
local Badge = FoundationModule.Badge
local Text = FoundationModule.Text
local ReactModule = require(Parent.React)
local FFlagLuaAppChartsFilterOptionTextTag = require(Parent.SharedFlags).FFlagLuaAppChartsFilterOptionTextTag
local UseTokensFunction = FoundationModule.Hooks.useTokens

return function(Frame: Frame)
	-- upvalues: UseTokensFunction (copy), ReactModule (copy), FFlagLuaAppChartsFilterOptionTextTag (copy), RadioGroup (copy), View (copy), Text (copy), Badge (copy), FoundationModule (copy)
	local UseTokensResult = UseTokensFunction()
	local XXLarge = UseTokensResult.Padding.XXLarge
	local Data = {
		Padding = ReactModule.createElement("UIPadding", {
			PaddingTop = UDim.new(0, UseTokensResult.Padding.Medium),
			PaddingBottom = UDim.new(0, UseTokensResult.Padding.Medium)
		}),
		SizeConstraint = if FFlagLuaAppChartsFilterOptionTextTag then nil else ReactModule.createElement("UISizeConstraint", {
			MaxSize = Frame.containerMaxWidthBinding:map(function(p1): Vector2
				-- upvalues: XXLarge (copy)
				return Vector2.new(p1 - 3 * XXLarge, math.huge)
			end)
		}),
		Layout = if FFlagLuaAppChartsFilterOptionTextTag then ReactModule.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Vertical,
			HorizontalFlex = Enum.UIFlexAlignment.Fill
		}) else nil
	}
	
	for LayoutOrder, Option in Frame.options do
		local IsNotOptionContextTagMatch = if FFlagLuaAppChartsFilterOptionTextTag then Option.optionContextTag ~= nil and Option.optionContextTag ~= "" else nil
		table.insert(Data, if FFlagLuaAppChartsFilterOptionTextTag then ReactModule.createElement(RadioGroup.Item, {
			value = Option.optionId,
			LayoutOrder = LayoutOrder,
			label = ReactModule.createElement(View, {
				tag = "size-0 auto-xy row gap-medium flex-between align-y-center fill"
			}, {
				OptionItem = ReactModule.createElement(Text, {
					LayoutOrder = 1,
					tag = {
						["auto-xy content-default gui-object-defaults size-0 text-color-defaults text-defaults text-size-defaults text-title-medium text-truncate-split text-align-x-left text-align-y-center shrink"] = true,
						["text-wrap"] = true
					},
					Text = Option.optionDisplayName,
					textStyle = if Frame.selectedOptionId == Option.optionId then UseTokensResult.Color.Content.Emphasis else UseTokensResult.Color.Content.Default
				}, {
					SizeConstraint = ReactModule.createElement("UISizeConstraint", {
						MaxSize = Vector2.new(UseTokensResult.Size.Size_3000 * 3, math.huge)
					})
				}),
				ContextTag = IsNotOptionContextTagMatch and ReactModule.createElement(View, { tag = "auto-xy size-0", LayoutOrder = 2 }, {
					Badge = ReactModule.createElement(Badge, {
						variant = FoundationModule.Enums.BadgeVariant.Neutral,
						text = Option.optionContextTag
					}),
					SizeConstraint = ReactModule.createElement("UISizeConstraint", {
						MaxSize = Vector2.new(UseTokensResult.Size.Size_3000, math.huge)
					})
				}) or nil
			})
		}) else ReactModule.createElement(RadioGroup.Item, {
			value = Option.optionId,
			label = Option.optionDisplayName
		}))
	end
	if FFlagLuaAppChartsFilterOptionTextTag then
		return ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			LayoutOrder = Frame.LayoutOrder,
			AutomaticSize = Enum.AutomaticSize.X,
			Size = Frame.Size
		}, {
			Padding = ReactModule.createElement("UIPadding", {
				PaddingLeft = UDim.new(0, XXLarge),
				PaddingRight = UDim.new(0, XXLarge)
			}),
			ScrollingFrame = ReactModule.createElement("ScrollingFrame", {
				AutomaticCanvasSize = Enum.AutomaticSize.XY,
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				CanvasSize = UDim2.fromScale(0, 0),
				ClipsDescendants = true,
				ElasticBehavior = Enum.ElasticBehavior.Always,
				ScrollBarThickness = 0,
				ScrollingDirection = Enum.ScrollingDirection.Y,
				Selectable = false,
				AutomaticSize = Enum.AutomaticSize.X,
				Size = UDim2.fromScale(1, 1),
				[ReactModule.Change.AbsoluteCanvasSize] = Frame.onCanvasSizeChanged
			}, {
				RadioGroup = ReactModule.createElement(RadioGroup.Root, {
					value = Frame.selectedOptionId,
					onValueChanged = Frame.onSelectedOptionChanged
				}, Data),
				Layout = ReactModule.createElement("UIListLayout", {
					FillDirection = Enum.FillDirection.Vertical,
					HorizontalFlex = Enum.UIFlexAlignment.Fill
				})
			})
		})
	else
		return ReactModule.createElement("ScrollingFrame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ClipsDescendants = true,
			ScrollBarThickness = 0,
			Selectable = false,
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			CanvasSize = UDim2.fromScale(1, 0),
			ElasticBehavior = Enum.ElasticBehavior.Always,
			LayoutOrder = Frame.LayoutOrder,
			ScrollingDirection = Enum.ScrollingDirection.Y,
			Size = Frame.Size
		}, {
			MenuFrame = ReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				AutomaticSize = Enum.AutomaticSize.XY,
				[ReactModule.Change.AbsoluteSize] = function(Frame1)
					-- upvalues: Frame (copy)
					Frame.onCanvasSizeChanged(Frame1.AbsoluteSize)
				end
			}, {
				Padding = ReactModule.createElement("UIPadding", {
					PaddingLeft = UDim.new(0, XXLarge),
					PaddingRight = UDim.new(0, XXLarge)
				}),
				RadioGroup = ReactModule.createElement(RadioGroup.Root, {
					value = Frame.selectedOptionId,
					onValueChanged = Frame.onSelectedOptionChanged
				}, Data)
			})
		})
	end
end