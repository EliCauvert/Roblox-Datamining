-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local Parent = script.Parent.Parent.Parent.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)

return ReactModule.memo(function(Frame: Frame)
	-- upvalues: FoundationModule (copy), ReactModule (copy)
	local UseTokensResult = FoundationModule.Hooks.useTokens()
	local Diameter = if Frame.iconDiameter then Frame.diameter else UseTokensResult.Size.Size_600
	local IconDiameter = Frame.iconDiameter or UseTokensResult.Size.Size_400
	local NoAssetId: boolean = Frame.showBackground ~= false and Frame.assetId == nil
	local Surface100 = if NoAssetId and not Frame.inverted then UseTokensResult.Color.Surface.Surface_100 else UseTokensResult.Color.Content.Emphasis
	local Surface100_1 = if Frame.inverted then UseTokensResult.Color.Surface.Surface_100 else UseTokensResult.Color.Content.Muted
	local A: number = if Frame.disabled then 0.5 else 1
	
	return ReactModule.createElement(FoundationModule.View, {
		Size = UDim2.fromOffset(Diameter, Diameter),
		scale = if Frame.diameter == Diameter then nil else Frame.diameter / Diameter,
		Position = Frame.Position,
		AnchorPoint = Frame.AnchorPoint,
		LayoutOrder = Frame.LayoutOrder,
		tag = {
			["align-x-center align-y-center radius-circle"] = NoAssetId,
			["align-x-center align-y-center"] = not NoAssetId
		},
		backgroundStyle = if NoAssetId then {
			Color3 = Surface100_1.Color3,
			Transparency = 1 - (1 - Surface100_1.Transparency) * A
		} else UseTokensResult.Color.None,
		testId = Frame.testId .. "Container"
	}, {
		Icon = if Frame.assetId == nil then ReactModule.createElement(FoundationModule.Icon, {
			name = Frame.name,
			variant = FoundationModule.Enums.IconVariant.Filled,
			size = IconDiameter,
			style = Surface100,
			testId = Frame.testId
		}) else ReactModule.createElement("ImageLabel", {
			Size = UDim2.fromScale(1, 1),
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			BackgroundTransparency = 1,
			Image = Frame.assetId,
			ImageTransparency = 1 - A,
			ScaleType = Enum.ScaleType.Fit,
			[ReactModule.Tag] = "data-testid=" .. Frame.testId
		})
	})
end)