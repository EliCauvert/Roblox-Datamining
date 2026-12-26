-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceCommon").Parent
local ReactModule = require(Parent.React)
local AXTooltip = require(Parent.AvatarExperienceUIKit).AXTooltipComponents.AXTooltip
local UseAXTooltipViewModelModule = require(script.Parent.useAXTooltipViewModel)

return function(p1)
	-- upvalues: UseAXTooltipViewModelModule (copy), ReactModule (copy), AXTooltip (copy)
	return ReactModule.createElement(AXTooltip, (UseAXTooltipViewModelModule(p1)))
end