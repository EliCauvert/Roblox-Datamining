-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local ConstantsModule = require(InExperienceShop.Constants)
local _ = require(InExperienceShop.Types)

return function(List): boolean
	-- upvalues: ConstantsModule (copy)
	for _, Value in List do
		if Value.id ~= ConstantsModule.HOME_CATEGORY_ID and Value.name ~= ConstantsModule.ROBUX_CATEGORY_NAME then
			return true
		end
	end
	return false
end