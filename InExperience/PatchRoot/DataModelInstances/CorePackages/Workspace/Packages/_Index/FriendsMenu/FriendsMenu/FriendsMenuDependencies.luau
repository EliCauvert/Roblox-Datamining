-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script.Parent.Parent
local FFlagLuaAppDefaultHttpRetry = require(Parent.SharedFlags).FFlagLuaAppDefaultHttpRetry
local LuaSocialLibrariesDepsModule = require(Parent.LuaSocialLibrariesDeps)
local HttpRequestModule = require(Parent.HttpRequest)

return {
	networkImpl = HttpRequestModule.config({
		requestFunction = HttpRequestModule.requestFunctions.HttpRbxApi,
		maxRetryCount = if FFlagLuaAppDefaultHttpRetry then game:DefineFastInt("FriendsMenuHttpRetryCount", 4) else nil
	}),
	sortFriendsByCorrectedPresenceAndRank = LuaSocialLibrariesDepsModule.SocialLibraries.config({}).User.sortFriendsByCorrectedPresenceAndRank
}