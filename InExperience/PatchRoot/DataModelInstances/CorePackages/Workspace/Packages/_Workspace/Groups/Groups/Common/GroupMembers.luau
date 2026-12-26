-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Groups = script:FindFirstAncestor("Groups")
local GetGroupSduiPageConfigModule = require(Groups.Common.getGroupSduiPageConfig)

return table.freeze({
	getPageConfig = function(p1, p2, p3)
		-- upvalues: GetGroupSduiPageConfigModule (copy)
		return GetGroupSduiPageConfigModule.getGroupSduiPageConfig("members", p1, p2, nil, p3)
	end,
	fetchPage = require(Groups.Common.fetchGroupSduiPage)
})