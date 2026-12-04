local Parent = script:FindFirstAncestor("UserTile").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local UseTokensFunction = FoundationModule.Hooks.useTokens
local View = FoundationModule.View
local Icon = FoundationModule.Icon
local IconName = FoundationModule.Enums.IconName
local IconSize = FoundationModule.Enums.IconSize
local list = {
	{
		key = "Trusted",
		testIdSuffix = "trusted",
		icon = IconName.CircleStar
	},
	{
		key = "Verified",
		testIdSuffix = "verified",
		icon = IconName.VerifiedMono
	},
	{
		key = "Plus",
		testIdSuffix = "plus",
		icon = IconName.RobloxPlus
	},
	{
		key = "Builder",
		testIdSuffix = "builder",
		icon = IconName.Tilt
	}
}
local config = {
	Small = IconSize.XSmall,
	Medium = IconSize.Small,
	Large = IconSize.Medium
}

local function _(p1, p2)
	return if p2 == "Large" then p1.Size.Size_50 else p1.Stroke.Standard
end

return function(Frame)
	-- upvalues: UseTokensFunction (copy), list (copy), ReactModule (copy), Icon (copy), config (copy), View (copy)
	local UseTokensResult = UseTokensFunction()
	local Size = Frame.size or "Medium"
	local TestId = Frame.testId or "--foundation-identity-indicator"
	local config1 = {
		Trusted = Frame.isTrusted == true,
		Verified = Frame.isVerified == true,
		Plus = Frame.isPlus == true,
		Builder = Frame.isBuilder == true
	}
	local Elements = {}
	
	for LayoutOrder, value in list do
		if config1[value.key] then
			Elements[value.key] = ReactModule.createElement(Icon, {
				name = value.icon,
				size = config[Size],
				style = UseTokensResult.Color.Content.Emphasis,
				LayoutOrder = LayoutOrder,
				testId = `{TestId}--{value.testIdSuffix}`
			})
		end
	end
	return if next(Elements) == nil then nil else ReactModule.createElement(View, {
		tag = "row align-y-center auto-xy",
		padding = {
			left = UDim.new(0, if Size == "Large" then UseTokensResult.Size.Size_50 else UseTokensResult.Stroke.Standard)
		},
		LayoutOrder = Frame.LayoutOrder,
		testId = TestId
	}, Elements)
end