local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local UseTokensFunction = FoundationModule.Hooks.useTokens
local _ = FoundationModule.Enums.ButtonVariant
local FFlagAXAvatarWorkshopPinningModule = require(AvatarWorkshop.Flags.FFlagAXAvatarWorkshopPinning)

return function(p1)
	-- upvalues: UseTokensFunction (copy), ReactModule (copy), FoundationModule (copy), FFlagAXAvatarWorkshopPinningModule (copy)
	local UseTokensResult = UseTokensFunction()
	local CountActions = #p1.actions
	local SmallRatio = if CountActions > 0 then UseTokensResult.Gap.Small * (CountActions - 1) / CountActions else 0
	local Elements = {}
	
	for LayoutOrder, action in p1.actions do
		Elements[action.key] = ReactModule.createElement(FoundationModule.View, {
			tag = "row auto-y",
			Size = UDim2.new(1 / CountActions, -SmallRatio, 0, 0),
			LayoutOrder = LayoutOrder
		}, {
			Button = ReactModule.createElement(FoundationModule.Button, {
				text = action.text,
				onActivated = action.onActivated,
				variant = action.variant,
				size = FoundationModule.Enums.ButtonSize.Medium,
				fillBehavior = FoundationModule.Enums.FillBehavior.Fill,
				testId = action.testId
			})
		})
	end
	return if FFlagAXAvatarWorkshopPinningModule and p1.trailing ~= nil then ReactModule.createElement(FoundationModule.View, { tag = "row gap-small size-full-0 auto-y" }, {
		Actions = ReactModule.createElement(FoundationModule.View, { tag = "row fill gap-small auto-y", LayoutOrder = 1 }, Elements),
		Trailing = ReactModule.createElement(FoundationModule.View, { tag = "auto-xy", LayoutOrder = 2 }, p1.trailing)
	}) else ReactModule.createElement(FoundationModule.View, { tag = "row gap-small size-full-0 auto-y" }, Elements)
end