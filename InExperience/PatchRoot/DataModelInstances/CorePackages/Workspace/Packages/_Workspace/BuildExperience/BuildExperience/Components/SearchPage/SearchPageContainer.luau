-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local ReactModule = require(script:FindFirstAncestor("BuildExperience").Parent.React)
local SearchPageViewModule = require(script.Parent.SearchPageView)
local UseSearchPageViewModelModule = require(script.Parent.useSearchPageViewModel)

return ReactModule.forwardRef(function(p1, p2)
	-- upvalues: UseSearchPageViewModelModule (copy), ReactModule (copy), SearchPageViewModule (copy)
	return ReactModule.createElement(SearchPageViewModule, (UseSearchPageViewModelModule(p1, p2)))
end)