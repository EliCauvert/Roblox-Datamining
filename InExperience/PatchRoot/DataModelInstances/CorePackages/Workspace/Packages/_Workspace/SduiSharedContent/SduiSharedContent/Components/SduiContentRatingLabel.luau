-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.3ms ]]

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local CryoModule = require(Parent.Cryo)
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local _ = require(Parent.SduiCompat)
local FFlagSduiContentRatingLabelIarcSupport = require(Parent.SharedFlags).FFlagSduiContentRatingLabelIarcSupport
local Text = FoundationModule.Text
local Image = FoundationModule.Image
local View = FoundationModule.View
local UseTokensFunction = FoundationModule.Hooks.useTokens
local UseScaledValueFunction = FoundationModule.Hooks.useScaledValue
local v1 = if FFlagSduiContentRatingLabelIarcSupport then ", " else nil
local Callback = if FFlagSduiContentRatingLabelIarcSupport then function(p1, p2, Separator: string): string?
	-- upvalues: CryoModule (copy)
	local JoinResult = CryoModule.List.join(if type(p1) == "table" then p1 else {}, if type(p2) == "table" then p2 else {})
	local FilterResult = CryoModule.List.filter(JoinResult, function(p3): boolean
		return type(p3) == "string" and p3 ~= ""
	end)
	
	if #FilterResult > 0 then
		return table.concat(FilterResult, Separator)
	else
		return nil
	end
end else nil

return ReactModule.memo(function(p1)
	-- upvalues: UseScaledValueFunction (copy), UseTokensFunction (copy), FFlagSduiContentRatingLabelIarcSupport (copy), v1 (copy), Callback (copy), ReactModule (copy), View (copy), FoundationModule (copy), Text (copy), Image (copy)
	local UseScaledValueResult = UseScaledValueFunction(p1.width or 450)
	local UseTokensResult = UseTokensFunction()
	
	if FFlagSduiContentRatingLabelIarcSupport then
		local IsNotTitleMatch: boolean = type(p1.title) == "string" and p1.title ~= ""
		local CallbackResult = Callback(p1.descriptors, p1.interactiveElements, if type(p1.descriptionSeparator) == "string" and p1.descriptionSeparator ~= "" then p1.descriptionSeparator else v1)
		
		return ReactModule.createElement(View, {
			tag = "row align-y-center gap-medium size-full-0 auto-y padding-medium stroke-default radius-medium",
			sizeConstraint = { MaxSize = Vector2.new(UseScaledValueResult, math.huge) },
			onActivated = p1.onActivated,
			stateLayer = {
				affordance = FoundationModule.Enums.StateLayerAffordance.None
			},
			LayoutOrder = p1.layoutOrder,
			testId = p1.testId
		}, {
			RatingIcon = p1.iconComponent,
			TextColumn = if IsNotTitleMatch or CallbackResult then ReactModule.createElement(View, { tag = "col fill auto-y", LayoutOrder = 2 }, {
				RatingTitle = if IsNotTitleMatch then ReactModule.createElement(Text, {
					tag = "size-full-0 auto-y text-wrap text-align-x-left content-emphasis",
					LayoutOrder = 1,
					Text = p1.title,
					fontStyle = p1.titleFontStyle or UseTokensResult.Typography.TitleSmall
				}) else nil,
				RatingDescription = if CallbackResult then ReactModule.createElement(Text, {
					tag = "size-full-0 auto-y text-wrap text-align-x-left content-muted",
					LayoutOrder = 2,
					Text = CallbackResult,
					fontStyle = p1.fontStyle or UseTokensResult.Typography.BodySmall
				}) else nil
			}) else nil
		})
	else
		return ReactModule.createElement(View, {
			tag = "padding-medium gap-large radius-medium row align-y-center stroke-default size-full-0 auto-y",
			onActivated = p1.onActivated,
			stateLayer = {
				affordance = FoundationModule.Enums.StateLayerAffordance.None
			},
			LayoutOrder = p1.layoutOrder
		}, {
			SizeConstraint = ReactModule.createElement("UISizeConstraint", {
				MaxSize = Vector2.new(UseScaledValueResult, math.huge),
				MinSize = Vector2.new(0, UseTokensResult.Size.Size_1700)
			}),
			RatingImage = if p1.image then ReactModule.createElement(Image, {
				tag = "size-1700-1700",
				LayoutOrder = 1,
				Image = p1.image,
				ScaleType = Enum.ScaleType.Fit
			}) else nil,
			RatingText = ReactModule.createElement(Text, {
				tag = "fill auto-y text-wrap text-align-x-left",
				LayoutOrder = 2,
				Text = p1.displayText or "",
				fontStyle = p1.fontStyle
			})
		})
	end
end)