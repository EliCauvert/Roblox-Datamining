-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Groups = script:FindFirstAncestor("Groups")
local ReactModule = require(Groups.Parent.React)
local GroupsAnalyticsContextModule = require(Groups.Analytics.GroupsAnalyticsContext)

return function()
	-- upvalues: ReactModule (copy), GroupsAnalyticsContextModule (copy)
	return ReactModule.useContext(GroupsAnalyticsContextModule)
end