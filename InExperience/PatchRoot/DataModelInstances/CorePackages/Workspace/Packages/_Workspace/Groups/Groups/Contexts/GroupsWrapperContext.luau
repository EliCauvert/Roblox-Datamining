-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("Groups").Parent
local ReactModule = require(Parent.React)
local _ = require(Parent.Signals)

return ReactModule.createContext({
	userId = "",
	groupId = nil,
	groupOverviewPaneSource = nil,
	navigateTo = {
		previousView = nil,
		webView = function() end,
		groupDetails = function() end,
		seeAllGroups = function() end,
		createGroup = function() end
	}
})