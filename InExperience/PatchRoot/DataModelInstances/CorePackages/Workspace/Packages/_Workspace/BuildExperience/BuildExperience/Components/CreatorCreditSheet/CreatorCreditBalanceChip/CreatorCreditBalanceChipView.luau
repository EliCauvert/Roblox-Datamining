-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local Chip = FoundationModule.Chip
local ChipSize = FoundationModule.Enums.ChipSize
local ChipVariant = FoundationModule.Enums.ChipVariant
local IconName = FoundationModule.Enums.IconName

return function(p1)
	-- upvalues: ReactModule (copy), Chip (copy), IconName (copy), ChipVariant (copy), ChipSize (copy)
	if p1.balanceText == nil then
		return nil
	else
		return ReactModule.createElement(Chip, {
			testId = "creator-credit-balance-chip",
			text = p1.balanceText,
			leading = IconName.Robux,
			variant = ChipVariant.Standard,
			size = ChipSize.Medium,
			onActivated = p1.onActivated
		})
	end
end