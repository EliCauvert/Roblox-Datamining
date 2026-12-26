-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("BuildExperience").Parent.React)
local VersionTitleDescriptionPageViewModule = require(script.Parent.VersionTitleDescriptionPageView)
local UseVersionTitleDescriptionPageViewModelModule = require(script.Parent.useVersionTitleDescriptionPageViewModel)

return function(p1)
	-- upvalues: UseVersionTitleDescriptionPageViewModelModule (copy), ReactModule (copy), VersionTitleDescriptionPageViewModule (copy)
	return ReactModule.createElement(VersionTitleDescriptionPageViewModule, (UseVersionTitleDescriptionPageViewModelModule(p1)))
end