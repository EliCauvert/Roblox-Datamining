-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local SocialBlockingModal = script:FindFirstAncestor("SocialBlockingModal")
local Parent = SocialBlockingModal.Parent
local RoduxNetworkingModule = require(Parent.RoduxNetworking)
local ChallengeRequestWrapperFunction = require(Parent.GenericChallenges).Middleware.ChallengeRequestWrapper
local HttpRequestModule = require(Parent.HttpRequest)

return (RoduxNetworkingModule.config({
	keyPath = `{require(SocialBlockingModal.Rodux.RODUX_KEY)}.NetworkStatus`,
	networkImpl = ChallengeRequestWrapperFunction((HttpRequestModule.config({
		requestFunction = function(p1, p2, p3)
			-- upvalues: HttpRequestModule (copy)
			return HttpRequestModule.requestFunctions.RequestInternal(p1, p2, p3)
		end,
		maxRetryCount = game:DefineFastInt("AddFriendsHttpRetryCount", 3)
	})))
}))