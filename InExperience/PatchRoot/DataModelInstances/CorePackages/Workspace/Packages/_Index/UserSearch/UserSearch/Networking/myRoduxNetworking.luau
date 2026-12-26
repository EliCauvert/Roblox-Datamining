-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local UserSearch = script:FindFirstAncestor("UserSearch")
local Parent = UserSearch.Parent
local LuaSocialLibrariesDepsModule = require(Parent.LuaSocialLibrariesDeps)
local RoduxKey = require(UserSearch.Common.Constants).RODUX_KEY
local RoduxNetworking = LuaSocialLibrariesDepsModule.RoduxNetworking
local MyHttpRequestModule = require(script.Parent.myHttpRequest)
local ChallengeRequestWrapperFunction = require(Parent.GenericChallenges).Middleware.ChallengeRequestWrapper

return (RoduxNetworking.config({
	keyPath = RoduxKey .. ".NetworkStatus",
	networkImpl = if game:DefineFastFlag("EnableUserSearchChallengeInterceptor", false) then ChallengeRequestWrapperFunction(MyHttpRequestModule) else MyHttpRequestModule
}))