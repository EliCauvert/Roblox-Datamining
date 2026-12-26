-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local UserSearch = script:FindFirstAncestor("UserSearch")

return require(UserSearch.Parent.LuaSocialLibrariesDeps).RoduxPresence.config({
	keyPath = require(UserSearch.Common.Constants).RODUX_KEY .. ".Presence"
})