-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("VerifiedBadges").Parent
local UsersNetworkingModule = require(Parent.UsersNetworking)
local RoduxNetworkingModule = require(Parent.RoduxNetworking)
local HttpRequestModule = require(Parent.HttpRequest)
local ConfigResult = RoduxNetworkingModule.config({
	keyPath = "VerifiedBadges.NetworkStatus",
	networkImpl = HttpRequestModule.config({
		maxRetryCount = 0,
		requestFunction = HttpRequestModule.requestFunctions.RequestInternal
	})
})

return {
	RoduxNetworking = ConfigResult,
	FriendsNetworking = require(Parent.FriendsNetworking).config({ roduxNetworking = ConfigResult }),
	UsersNetworking = UsersNetworkingModule.config({ roduxNetworking = ConfigResult })
}