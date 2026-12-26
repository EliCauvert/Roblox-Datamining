-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("ProfilePlatform").Parent.React)
local CommunityVerificationModalModule = require(script.Parent.CommunityVerificationModal)
local UseCommunityVerificationModalRouteViewModelModule = require(script.Parent.useCommunityVerificationModalRouteViewModel)

return function()
	-- upvalues: UseCommunityVerificationModalRouteViewModelModule (copy), ReactModule (copy), CommunityVerificationModalModule (copy)
	return ReactModule.createElement(CommunityVerificationModalModule, (UseCommunityVerificationModalRouteViewModelModule()))
end