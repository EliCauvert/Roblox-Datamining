-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("SocialLuaAnalytics").Parent
local LuaSocialLibrariesDepsModule = require(Parent.LuaSocialLibrariesDeps)

return {
	t = require(Parent.t),
	tutils = require(Parent.tutils),
	RoduxPresence = LuaSocialLibrariesDepsModule.RoduxPresence.config({ keyPath = "SocialLuaAnalytics.Presence" }),
	llama = LuaSocialLibrariesDepsModule.llama,
	enumerate = require(Parent.enumerate),
	LuauPolyfill = require(Parent.LuauPolyfill),
	Rodux = require(Parent.Rodux),
	Dash = require(Parent.Dash)
}