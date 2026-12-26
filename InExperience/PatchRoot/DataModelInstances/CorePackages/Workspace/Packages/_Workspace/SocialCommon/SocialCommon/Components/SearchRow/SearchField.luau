-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("SocialCommon").Parent.React)
local SearchFieldViewModule = require(script.Parent.SearchFieldView)
local UseSearchFieldViewModelModule = require(script.Parent.useSearchFieldViewModel)

return function(p1)
	-- upvalues: UseSearchFieldViewModelModule (copy), ReactModule (copy), SearchFieldViewModule (copy)
	return ReactModule.createElement(SearchFieldViewModule, (UseSearchFieldViewModelModule(p1)))
end