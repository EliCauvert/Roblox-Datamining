-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("InExperienceShop").Parent.React)
local SearchResultsViewModule = require(script.Parent.SearchResultsView)
local UseSearchResultsViewModelModule = require(script.Parent.useSearchResultsViewModel)

return function(p1)
	-- upvalues: UseSearchResultsViewModelModule (copy), ReactModule (copy), SearchResultsViewModule (copy)
	return ReactModule.createElement(SearchResultsViewModule, (UseSearchResultsViewModelModule(p1)))
end