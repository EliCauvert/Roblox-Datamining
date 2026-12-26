-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.4ms ]]

local Parent = script:FindFirstAncestor("MarkdownCore").Parent
local ReactModule = require(Parent.React)
local DashModule = require(Parent.Dash)
local FoundationModule = require(Parent.Foundation)
local MapFunction = DashModule.map
local FlagsModule = require(script:FindFirstAncestor("MarkdownCore").Flags)
local View = FoundationModule.View
local Image = FoundationModule.Image
local Text = FoundationModule.Text
local Label = {
	ItemOffset = 12,
	MarkerImage = "rbxasset://textures/StudioSharedUI/dot.png",
	MarkerSize = 4,
	Padding = 6,
	LineHeight = 18,
	TextSize = 18,
	ItemIndentation = 0,
	Font = Enum.Font.BuilderSans,
	TextColor = Color3.fromRGB(0, 0, 0),
	SubItemStyle = { ItemIndentation = 20, ItemOffset = 12 }
}

local function calculateItemOffset(p1, p2)
	return p2 + p1
end

local function isOrdered(Prefix: string): boolean --[[ Line: 101 | Recovered 1 call inlined by the compiler ]]
	return Prefix and (not Prefix:find("^*") and not Prefix:find("^-"))
end

return function(Frame)
	-- upvalues: FoundationModule (copy), Label (copy), FlagsModule (copy), MapFunction (copy), ReactModule (copy), Text (copy), View (copy), Image (copy), DashModule (copy), isOrdered (copy)
	local UseTokensResult = FoundationModule.Hooks.useTokens()
	local TextWrapped = Frame.TextWrapped
	local TextTruncate = Frame.TextTruncate
	local ListStyle = Frame.ListStyle or Label
	local Items = Frame.Items
	local ItemIndentation = ListStyle.ItemIndentation or Label.ItemIndentation
	local _UDim2 = UDim2.new(1, -((ListStyle.MarkerSize or Label.MarkerSize) + UseTokensResult.Gap.Small), 0, 0)
	local _Font = nil
	local TextSize = nil
	local TextColor = nil
	local LineHeight = nil
	
	if FlagsModule.FFlagMarkdownAssistantParity then
		local BodyMedium = UseTokensResult.Typography.BodyMedium
		_Font = ListStyle.Font or BodyMedium.Font
		TextSize = ListStyle.TextSize or BodyMedium.FontSize
		TextColor = ListStyle.TextColor or UseTokensResult.Color.Content.Default.Color3
		LineHeight = ListStyle.LineHeight or TextSize * BodyMedium.LineHeight
	else
		_Font = ListStyle.Font or Label.Font
		TextSize = ListStyle.TextSize or Label.TextSize
		TextColor = ListStyle.TextColor or Label.TextColor
		LineHeight = ListStyle.LineHeight or Label.LineHeight
	end
	local MapResult = MapFunction(Items, function(ContentElement, LayoutOrder)
		-- upvalues: ItemIndentation (copy), ListStyle (copy), Label (upval), ReactModule (upval), Text (upval), _Font (ref), TextSize (ref), _UDim2 (copy), TextColor (ref), TextTruncate (copy), TextWrapped (copy), View (upval), LineHeight (ref), Image (upval), isOrdered (upval)
		local MarkerImage = ListStyle.MarkerImage or Label.MarkerImage
		local UIPadding = nil
		local Prefix = nil
		local Element = nil
		
		if type(ContentElement) == "string" then
			Element = ReactModule.createElement(Text, {
				LayoutOrder = 2,
				AutomaticSize = Enum.AutomaticSize.XY,
				fontStyle = { Font = _Font, FontSize = TextSize },
				Size = _UDim2,
				Text = ContentElement,
				textStyle = { Color3 = TextColor },
				TextTruncate = TextTruncate,
				TextWrapped = TextWrapped,
				Padding = ListStyle.Padding or Label.Padding,
				TextXAlignment = Enum.TextXAlignment.Left
			})
		elseif typeof(ContentElement) == "table" and ContentElement.Text then
			Prefix = ContentElement.Prefix
			local SubItemStyle = ListStyle.SubItemStyle
			local _UDim2_1 = UDim2.new(1, -SubItemStyle.ItemOffset or Label.SubItemStyle.ItemOffset, 0, 0)
			local ItemIndentation1 = SubItemStyle.ItemIndentation or ItemIndentation
			MarkerImage = SubItemStyle.MarkerStyle or MarkerImage
			
			if ItemIndentation1 then
				UIPadding = ReactModule.createElement("UIPadding", { PaddingLeft = UDim.new(0, ItemIndentation1) })
			end
			Element = ReactModule.createElement(Text, {
				LayoutOrder = 2,
				AutomaticSize = Enum.AutomaticSize.XY,
				Size = _UDim2_1,
				textStyle = { Color3 = TextColor },
				fontStyle = { Font = _Font, FontSize = TextSize },
				Text = ContentElement.Text,
				TextWrapped = TextWrapped,
				TextTruncate = TextTruncate,
				TextXAlignment = Enum.TextXAlignment.Left
			})
		elseif typeof(ContentElement) == "table" and ContentElement.Item then
			Prefix = ContentElement.Prefix
			Element = ReactModule.createElement(View, { tag = "auto-y", LayoutOrder = 2, Size = _UDim2 }, { ContentElement = ContentElement.Item })
		else
			Element = ReactModule.createElement(View, { tag = "auto-y", LayoutOrder = 2, Size = _UDim2 }, { ContentElement = ContentElement })
		end
		return ReactModule.createElement(View, {
			testId = "--markdown--bullet-list-item",
			tag = "gap-xsmall auto-xy row align-x-left align-y-top",
			key = tostring(LayoutOrder),
			LayoutOrder = LayoutOrder
		}, {
			Marker = ReactModule.createElement(View, {
				LayoutOrder = 1,
				Size = UDim2.fromOffset(ListStyle.MarkerSize or Label.MarkerSize, LineHeight)
			}, {
				Image = if isOrdered(Prefix) then ReactModule.createElement(Text, {
					tag = "position-center-left anchor-center-left",
					Text = `{Prefix}.`,
					fontStyle = { Font = _Font, FontSize = TextSize },
					textStyle = { Color3 = TextColor },
					Size = UDim2.fromOffset(ListStyle.MarkerSize or Label.MarkerSize, ListStyle.MarkerSize or Label.MarkerSize)
				}) else ReactModule.createElement(Image, {
					tag = "position-center-left anchor-center-left",
					LayoutOrder = 1,
					Image = MarkerImage,
					imageStyle = { Color3 = TextColor },
					Size = UDim2.fromOffset(ListStyle.MarkerSize or Label.MarkerSize, ListStyle.MarkerSize or Label.MarkerSize)
				})
			}),
			Content = Element,
			Padding = UIPadding
		})
	end)
	local Size = Frame.Size
	
	return ReactModule.createElement(View, {
		testId = "--markdown--bullet-list",
		tag = "col align-x-left gap-xsmall",
		AutomaticSize = if Size and (Size.X.Scale > 0 or Size.X.Offset > 0) then Enum.AutomaticSize.Y else Enum.AutomaticSize.XY,
		backgroundStyle = { Transparency = 1 },
		LayoutOrder = Frame.LayoutOrder or 1,
		Position = Frame.Position,
		Size = Size
	}, DashModule.assign(MapResult, Frame.children or {}))
end