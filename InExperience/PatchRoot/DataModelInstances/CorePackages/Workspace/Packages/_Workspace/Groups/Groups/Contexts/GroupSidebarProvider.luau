-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local ReactModule = require(Parent.React)
local GroupSidebarContextModule = require(script.Parent.GroupSidebarContext)
local CreateGroupSidebarStateModule = require(Groups.Stores.createGroupSidebarState)
local FFlagEnableGroupSidebarSdui = require(Parent.SharedFlags).FFlagEnableGroupSidebarSdui

return function(p1)
	-- upvalues: FFlagEnableGroupSidebarSdui (copy), ReactModule (copy), CreateGroupSidebarStateModule (copy), GroupSidebarContextModule (copy)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: CreateGroupSidebarStateModule (upval), p1 (copy)
		return CreateGroupSidebarStateModule(p1.initialGroupId, p1.initialExpanded, p1.revealGroupId, p1.enterFrom)
	end, {
		if FFlagEnableGroupSidebarSdui then p1.resetKey else nil,
		p1.initialGroupId,
		p1.initialExpanded,
		p1.revealGroupId,
		p1.enterFrom
	})
	ReactModule.useEffect(function()
		-- upvalues: UseMemoResult (copy)
		return UseMemoResult.dispose
	end, { UseMemoResult })
	
	return ReactModule.createElement(GroupSidebarContextModule.Provider, { value = UseMemoResult }, p1.children)
end