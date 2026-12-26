-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local ReactModule = require(BuildExperience.Parent.React)
local _ = require(BuildExperience.Stores.GetSearchQueryStore.createSearchQueryStore)

return function(p1, p2)
	-- upvalues: ReactModule (copy)
	local UseDebouncedQueryResult = p1.useDebouncedQuery()
	local UseRefResult = ReactModule.useRef("")
	
	if p2 then
		UseRefResult.current = UseDebouncedQueryResult
	end
	return UseRefResult.current
end