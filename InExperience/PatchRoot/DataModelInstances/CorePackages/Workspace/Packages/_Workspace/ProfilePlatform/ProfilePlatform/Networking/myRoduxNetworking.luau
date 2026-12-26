-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local LuaSocialLibrariesDepsModule = require(Parent.LuaSocialLibrariesDeps)
local HttpRequest = LuaSocialLibrariesDepsModule.httpRequest
local RoduxKey = require(ProfilePlatform.Common.Constants).RODUX_KEY
local NewResult = require(Parent.Lumberyak).Logger.new(nil, RoduxKey):new(RoduxKey .. " Networking")
local ChallengeRequestWrapperFunction = require(Parent.GenericChallenges).Middleware.ChallengeRequestWrapper
local FFlagProfilePlatformUseRoduxNetworkingRefactorModule = require(ProfilePlatform.Flags.FFlagProfilePlatformUseRoduxNetworkingRefactor)
local MyRoduxNetworkingImplModule = require(ProfilePlatform.Networking.myRoduxNetworkingImpl)
local ConfigResult = HttpRequest.config({
	requestFunction = function(p1, p2, p3)
		-- upvalues: NewResult (copy), HttpRequest (copy)
		NewResult:info("Fetching: {}", string.format("[ requestMethod = %q, url = %q ]", p2, p1))
		
		return HttpRequest.requestFunctions.RequestInternal(p1, p2, p3)
	end,
	postRequestFunction = function(p1, p2)
		-- upvalues: NewResult (copy)
		NewResult:debug("Returned: {}", string.format("[ requestMethod = %q, url = %q, statusCode = %s, body = %s ]", p2.requestMethod, p2.url, p1.StatusCode, p1.Body))
	end,
	maxRetryCount = game:DefineFastInt("ProfilePlatformHttpRetryCount", 3)
})
local RoduxNetworking = LuaSocialLibrariesDepsModule.RoduxNetworking
local MyRoduxNetworkingImplModule1 = if FFlagProfilePlatformUseRoduxNetworkingRefactorModule then MyRoduxNetworkingImplModule else ConfigResult

return (RoduxNetworking.config({
	keyPath = RoduxKey .. ".NetworkStatus",
	networkImpl = game:DefineFastFlag("EnableProfilePlatformChallengeInterceptor", false) and ChallengeRequestWrapperFunction(MyRoduxNetworkingImplModule1) or MyRoduxNetworkingImplModule1
}))