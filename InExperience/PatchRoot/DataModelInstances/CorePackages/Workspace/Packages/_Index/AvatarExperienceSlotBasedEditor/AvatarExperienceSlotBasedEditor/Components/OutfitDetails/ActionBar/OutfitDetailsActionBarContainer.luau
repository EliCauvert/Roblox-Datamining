-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("AvatarExperienceSlotBasedEditor").Parent.React)
local OutfitDetailsActionBarModule = require(script.Parent.OutfitDetailsActionBar)
local UseOutfitDetailsActionBarPropsModule = require(script.Parent.useOutfitDetailsActionBarProps)

return function(p1)
	-- upvalues: UseOutfitDetailsActionBarPropsModule (copy), ReactModule (copy), OutfitDetailsActionBarModule (copy)
	return ReactModule.createElement(OutfitDetailsActionBarModule, (UseOutfitDetailsActionBarPropsModule(p1)))
end