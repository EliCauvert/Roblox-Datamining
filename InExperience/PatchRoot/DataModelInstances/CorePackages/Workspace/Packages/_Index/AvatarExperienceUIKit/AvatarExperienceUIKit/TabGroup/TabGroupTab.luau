-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local AvatarExperienceUIKit = script:FindFirstAncestor("AvatarExperienceUIKit")
local Parent = AvatarExperienceUIKit.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local UseTokensFunction = FoundationModule.Hooks.useTokens
local GetFixedTabHeightModule = require(AvatarExperienceUIKit.Utils.getFixedTabHeight)
local AvatarExperienceFlagsModule = require(Parent.AvatarExperienceFlags)
local FFlagAXCategoryMenuVisualFixes = AvatarExperienceFlagsModule.FFlagAXCategoryMenuVisualFixes
local FFlagAXCategoryTabFullRowTapArea = AvatarExperienceFlagsModule.FFlagAXCategoryTabFullRowTapArea
local FFlagLuaAppAddTestIdsForArrow = require(Parent.SharedFlags).FFlagLuaAppAddTestIdsForArrow
local Text = FoundationModule.Text
local View = FoundationModule.View
local Properties = { Transparency = 1 }
local Data = {
	FillDirection = Enum.FillDirection.Vertical,
	HorizontalAlignment = Enum.HorizontalAlignment.Left,
	VerticalAlignment = Enum.VerticalAlignment.Center,
	SortOrder = Enum.SortOrder.LayoutOrder
}
local Properties1 = { Transparency = 1 }
local Config = { offset = 0 }

return (ReactModule.forwardRef(function(Frame, Ref)
	-- upvalues: UseTokensFunction (copy), ReactModule (copy), View (copy), Properties (copy), FFlagAXCategoryMenuVisualFixes (copy), GetFixedTabHeightModule (copy), Data (copy), FFlagAXCategoryTabFullRowTapArea (copy), Config (copy), FFlagLuaAppAddTestIdsForArrow (copy), Text (copy), Properties1 (copy)
	local UseTokensResult = UseTokensFunction()
	local ActiveTextStyle = if Frame.isActive then Frame.activeTextStyle or UseTokensResult.Color.Content.Emphasis else Frame.textStyle or UseTokensResult.Color.Content.Muted
	local FontStyle = Frame.fontStyle or UseTokensResult.Typography.TitleLarge
	local Padding = Frame.padding or Vector2.new(UseTokensResult.Padding.Small, UseTokensResult.Padding.Medium)
	
	return ReactModule.createElement(View, {
		ref = Ref,
		onActivated = Frame.onActivated,
		backgroundStyle = Properties,
		padding = if FFlagAXCategoryMenuVisualFixes then Vector2.new(Padding.X, 0) else Padding,
		Size = if FFlagAXCategoryMenuVisualFixes then UDim2.fromOffset(0, GetFixedTabHeightModule(UseTokensResult)) else UDim2.fromScale(0, 0),
		AutomaticSize = if FFlagAXCategoryMenuVisualFixes then Enum.AutomaticSize.X else Enum.AutomaticSize.XY,
		layout = if FFlagAXCategoryMenuVisualFixes then Data else nil,
		cursor = if FFlagAXCategoryMenuVisualFixes and FFlagAXCategoryTabFullRowTapArea then Config else nil,
		LayoutOrder = Frame.LayoutOrder,
		testId = if FFlagLuaAppAddTestIdsForArrow then Frame.testId else nil
	}, {
		Text = ReactModule.createElement(Text, {
			Text = Frame.text,
			textStyle = ActiveTextStyle,
			fontStyle = FontStyle,
			Size = UDim2.fromScale(0, 0),
			AutomaticSize = Enum.AutomaticSize.XY,
			backgroundStyle = Properties1
		})
	})
end))