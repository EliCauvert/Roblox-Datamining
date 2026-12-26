-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local ConstantsModule = require(InExperienceShop.Constants)
local _ = require(InExperienceShop.Types)
local FFlagIdentifyTopPicksByCategoryTypeModule = require(InExperienceShop.Flags.FFlagIdentifyTopPicksByCategoryType)

return function(List)
	-- upvalues: FFlagIdentifyTopPicksByCategoryTypeModule (copy), ConstantsModule (copy)
	for i, Value in List do
		if FFlagIdentifyTopPicksByCategoryTypeModule then
			if Value.categoryType == ConstantsModule.TOP_PICKS_CATEGORY_TYPE then
				return i
			elseif Value.categoryType ~= nil then
				continue
			end
		end
		if string.lower(Value.name) == "top picks" then
			return i
		end
	end
	return nil
end