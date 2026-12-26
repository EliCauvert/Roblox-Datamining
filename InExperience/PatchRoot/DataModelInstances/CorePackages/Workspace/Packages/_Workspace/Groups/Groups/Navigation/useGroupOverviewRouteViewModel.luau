-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Groups = script:FindFirstAncestor("Groups")
local ReactModule = require(Groups.Parent.React)
local GetGroupSduiPageConfigModule = require(Groups.Common.getGroupSduiPageConfig)
local UseGroupsWrapperContextModule = require(Groups.Contexts.useGroupsWrapperContext)

return function(p1)
	-- upvalues: UseGroupsWrapperContextModule (copy), ReactModule (copy), GetGroupSduiPageConfigModule (copy)
	local UseGroupsWrapperContextModuleResult = UseGroupsWrapperContextModule()
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: GetGroupSduiPageConfigModule (upval), UseGroupsWrapperContextModuleResult (copy), p1 (copy)
		return GetGroupSduiPageConfigModule.getGroupSduiPageConfig("overview", UseGroupsWrapperContextModuleResult.userId, p1)
	end, { UseGroupsWrapperContextModuleResult.userId, p1 })
	
	return {
		groupId = if UseMemoResult then UseMemoResult.groupId else nil
	}
end