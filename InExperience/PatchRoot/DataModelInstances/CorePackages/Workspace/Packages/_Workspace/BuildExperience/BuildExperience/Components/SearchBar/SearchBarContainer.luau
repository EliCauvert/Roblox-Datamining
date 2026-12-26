-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("BuildExperience").Parent.React)
local SearchBarViewModule = require(script.Parent.SearchBarView)
local UseSearchBarViewModelModule = require(script.Parent.useSearchBarViewModel)

return function(p1)
	-- upvalues: UseSearchBarViewModelModule (copy), ReactModule (copy), SearchBarViewModule (copy)
	return ReactModule.createElement(SearchBarViewModule, (UseSearchBarViewModelModule(p1)))
end