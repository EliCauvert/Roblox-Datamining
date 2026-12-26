-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local MyRoduxNetworkingModule = require(ProfilePlatform.Networking.myRoduxNetworking)
local HttpModule = require(ProfilePlatform.Parent.Http)

return MyRoduxNetworkingModule.GET("CheckQRSession", function(Callback, p1)
	-- upvalues: HttpModule (copy)
	return Callback(HttpModule.Url.FRIEND_URL):path("my"):path("friends"):path((tostring(p1))):path("check-qr-session")
end)