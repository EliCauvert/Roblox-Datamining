-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local EditProfile = script:FindFirstAncestor("EditProfile")
local Parent = EditProfile.Parent
local LuaSocialLibrariesDepsModule = require(Parent.LuaSocialLibrariesDeps)
local RoduxNetworkingModule = require(Parent.RoduxNetworking)
local HttpRequest = LuaSocialLibrariesDepsModule.httpRequest

return (RoduxNetworkingModule.config({
	keyPath = require(EditProfile.Common.Constants).RODUX_KEY .. ".NetworkStatus",
	networkImpl = HttpRequest.config({
		requestFunction = function(p1, p2, p3)
			-- upvalues: HttpRequest (copy)
			return HttpRequest.requestFunctions.RequestInternal(p1, p2, p3)
		end,
		maxRetryCount = game:DefineFastInt("EditProfileMaxHttpRetries", 5)
	})
}))