-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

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
	
	for LayoutOrder, Action in p1.actions do
		Elements[Action.key] = ReactModule.createElement(FoundationModule.View, {
			tag = "row auto-y",
			Size = UDim2.new(1 / CountActions, -SmallRatio, 0, 0),
			LayoutOrder = LayoutOrder
		}, {
			Button = ReactModule.createElement(FoundationModule.Button, {
				text = Action.text,
				onActivated = Action.onActivated,
				variant = Action.variant,
				size = FoundationModule.Enums.ButtonSize.Medium,
				fillBehavior = FoundationModule.Enums.FillBehavior.Fill,
				testId = Action.testId
			})
		})
	end
	if FFlagAXAvatarWorkshopPinningModule and p1.trailing ~= nil then
		return ReactModule.createElement(FoundationModule.View, { tag = "row gap-small size-full-0 auto-y" }, {
			Actions = ReactModule.createElement(FoundationModule.View, { tag = "row fill gap-small auto-y", LayoutOrder = 1 }, Elements),
			Trailing = ReactModule.createElement(FoundationModule.View, { tag = "auto-xy", LayoutOrder = 2 }, p1.trailing)
		})
	else
		return ReactModule.createElement(FoundationModule.View, { tag = "row gap-small size-full-0 auto-y" }, Elements)
	end
end