local Parent = script:FindFirstAncestor("Components").Parent.Parent
local BuilderIconsModule = require(Parent.BuilderIcons)
local FoundationModule = require(Parent.Foundation)
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local UnsnappedIconsModule = require(script.Parent.UnsnappedIcons)

local function _(p1)
	return if typeof(p1) == "Color3" then p1 else p1.Color3
end

local _ = function(p1)
	return if typeof(p1) == "Color3" then nil else p1.Transparency
end

local _ = function(p1)
	return if typeof(p1) == "Color3" then { Transparency = 0, Color3 = p1 } else p1
end

local _ = function(p1)
	-- upvalues: BuilderIconsModule (copy)
	local Image = if p1 then p1.Image else nil
	
	return if Image == nil then nil else BuilderIconsModule.Migration.uiblox[Image]
end

local function LegacyIcon(p1)
	-- upvalues: TypedFoundationHooksReactModule (copy), UnsnappedIconsModule (copy), TypedReactModule (copy), FoundationModule (copy)
	local UseTokensResult = TypedFoundationHooksReactModule.useTokens()
	local Width = p1.width
	local ScaledRounded = Width
	
	if not UnsnappedIconsModule[p1.migration.name] then
		local Size600 = UseTokensResult.Size.Size_600
		ScaledRounded = if Size600 <= Width and Width <= 38 * UseTokensResult.Stroke.Standard then Size600 else math.round(Width / UseTokensResult.Size.Size_100) * UseTokensResult.Size.Size_100
	end
	local Color = p1.color
	
	return TypedReactModule.createElement("Frame", {
		LayoutOrder = p1.layoutOrder,
		Size = UDim2.fromOffset(Width, Width),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		[TypedReactModule.Tag] = `data-testid={p1.testId}-box`
	}, {
		Icon = TypedReactModule.createElement(FoundationModule.Icon, {
			name = p1.migration.name,
			variant = p1.migration.variant,
			size = ScaledRounded,
			style = if typeof(Color) == "Color3" then { Transparency = 0, Color3 = Color } else Color,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			testId = p1.testId
		})
	})
end

return function(p1)
	-- upvalues: BuilderIconsModule (copy), TypedReactModule (copy), LegacyIcon (copy)
	local Height = p1.height
	local IconWidth = p1.iconWidth or Height
	local LayoutOrder: number = if p1.iconFirst then -1 else 1
	local HasOnActivated = p1.onActivated ~= nil
	local Icon = p1.icon
	local IconColor = p1.iconColor or p1.textColor
	local TestIdPrefix = p1.testIdPrefix
	local Image = if Icon then Icon.Image else nil
	local UibloxEntry = if Image == nil then nil else BuilderIconsModule.Migration.uiblox[Image]
	local TextColor = p1.textColor
	local TextColor1 = p1.textColor
	
	return TypedReactModule.createElement(if HasOnActivated then "TextButton" else "Frame", {
		Position = p1.position,
		AnchorPoint = p1.anchorPoint,
		AutomaticSize = p1.automaticSize,
		Size = p1.size or UDim2.new(1, 0, 0, Height),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		LayoutOrder = p1.layoutOrder,
		ZIndex = p1.zIndex,
		Text = if HasOnActivated then "" else nil,
		AutoButtonColor = not HasOnActivated and nil,
		[TypedReactModule.Event.Activated] = p1.onActivated,
		Active = HasOnActivated,
		Selectable = p1.selectable,
		[TypedReactModule.Tag] = `data-testid={p1.rootTestId or (if HasOnActivated then TestIdPrefix .. "-button" else TestIdPrefix)}`
	}, {
		UICorner = if p1.cornerRadius then TypedReactModule.createElement("UICorner", { CornerRadius = p1.cornerRadius }) else nil,
		UIListLayout = TypedReactModule.createElement("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			FillDirection = Enum.FillDirection.Horizontal,
			Padding = UDim.new(0, p1.gap or 0),
			HorizontalAlignment = Enum.HorizontalAlignment.Left,
			VerticalAlignment = Enum.VerticalAlignment.Center
		}),
		Text = TypedReactModule.createElement("TextLabel", {
			BackgroundTransparency = 1,
			Text = p1.text or "",
			AutomaticSize = Enum.AutomaticSize.X,
			Size = p1.textSize or UDim2.new(0, 0, 0, Height),
			FontFace = p1.fontStyle.Font,
			TextSize = p1.fontStyle.FontSize,
			TextColor3 = if typeof(TextColor) == "Color3" then TextColor else TextColor.Color3,
			TextTransparency = if typeof(TextColor1) == "Color3" then nil else TextColor1.Transparency,
			TextWrapped = false,
			TextTruncate = Enum.TextTruncate.SplitWord,
			TextXAlignment = Enum.TextXAlignment.Left,
			LayoutOrder = LayoutOrder,
			RichText = if p1.isRichText then true else nil,
			[TypedReactModule.Tag] = `data-testid={TestIdPrefix}-text`
		}, {
			UIFlexItem = if p1.textFlexMode then TypedReactModule.createElement("UIFlexItem", { FlexMode = p1.textFlexMode }) else nil
		}),
		Icon = if Icon == nil then nil elseif UibloxEntry == nil then TypedReactModule.createElement("ImageLabel", {
			LayoutOrder = LayoutOrder * 2,
			Size = UDim2.fromOffset(IconWidth, IconWidth),
			BackgroundTransparency = 1,
			ImageColor3 = if typeof(IconColor) == "Color3" then IconColor else IconColor.Color3,
			ImageTransparency = if typeof(IconColor) == "Color3" then nil else IconColor.Transparency,
			Image = Icon.Image,
			ImageRectOffset = if Icon.imageRect then Icon.imageRect.offset else nil,
			ImageRectSize = if Icon.imageRect then Icon.imageRect.size else nil,
			[TypedReactModule.Tag] = `data-testid={TestIdPrefix}-icon`
		}) else TypedReactModule.createElement(LegacyIcon, {
			migration = UibloxEntry,
			width = IconWidth,
			color = IconColor,
			layoutOrder = LayoutOrder * 2,
			testId = `{TestIdPrefix}-icon`
		})
	})
end