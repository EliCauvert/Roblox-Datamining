-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("Gifting").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local _ = require(script.Parent.GiftAgeCheckView)

return function(p1)
	-- upvalues: FoundationModule (copy), ReactModule (copy)
	local UseScaledValueResult = FoundationModule.Hooks.useScaledValue(363)
	local UseScaledValueResult1 = FoundationModule.Hooks.useScaledValue(320)
	local UseScaledValueResult2 = FoundationModule.Hooks.useScaledValue(180)
	
	return {
		isOpen = p1.isOpen,
		titleText = p1.copy.titleText,
		descriptionText = p1.copy.descriptionText,
		continueLabel = p1.copy.continueLabel,
		mobileSnapPoint = UseScaledValueResult,
		pictogramSize = ReactModule.useMemo(function(): UDim2
			-- upvalues: UseScaledValueResult1 (copy), UseScaledValueResult2 (copy)
			return UDim2.fromOffset(UseScaledValueResult1, UseScaledValueResult2)
		end, { UseScaledValueResult1, UseScaledValueResult2 }),
		onContinue = p1.onContinue,
		onClose = p1.onClose
	}
end