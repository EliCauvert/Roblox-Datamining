-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local AppPage = require(script:FindFirstAncestor("SearchResults").Parent.RobloxAppEnums).AppPage

return function(Text): string
	-- upvalues: AppPage (copy)
	return AppPage.SearchPage .. "-" .. Text
end