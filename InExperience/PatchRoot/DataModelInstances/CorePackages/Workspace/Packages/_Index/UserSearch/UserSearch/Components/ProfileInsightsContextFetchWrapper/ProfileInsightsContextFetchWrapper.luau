-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local UserSearch = script:FindFirstAncestor("UserSearch")
local _ = require(UserSearch.Parent.React)
local UsePaginatedProfileInsightsFetchModule = require(script.Parent.usePaginatedProfileInsightsFetch)
local _ = require(UserSearch.Common.LocalTypes)

return function(p1)
	-- upvalues: UsePaginatedProfileInsightsFetchModule (copy)
	local UsePaginatedProfileInsightsFetchModuleResult = UsePaginatedProfileInsightsFetchModule({
		users = p1.users or {},
		searchKeyword = p1.searchParameters.searchKeyword
	}) or {}
	
	return p1.renderComponent(UsePaginatedProfileInsightsFetchModuleResult)
end