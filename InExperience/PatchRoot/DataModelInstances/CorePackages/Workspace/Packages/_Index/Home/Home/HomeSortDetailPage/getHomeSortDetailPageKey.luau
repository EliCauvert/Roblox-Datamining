-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local HomeSortDetailConstantsModule = require(script:FindFirstAncestor("Home").HomeSortDetailPage.HomeSortDetailConstants)

return function(p1, p2): string
	-- upvalues: HomeSortDetailConstantsModule (copy)
	local Unknown = if p1 == nil or p1 == "" then "Unknown" else p1
	
	return if p2 == nil then `{HomeSortDetailConstantsModule.ConfigKeyPrefix}-{Unknown}` else `{HomeSortDetailConstantsModule.ConfigKeyPrefix}-{Unknown}-{p2}`
end