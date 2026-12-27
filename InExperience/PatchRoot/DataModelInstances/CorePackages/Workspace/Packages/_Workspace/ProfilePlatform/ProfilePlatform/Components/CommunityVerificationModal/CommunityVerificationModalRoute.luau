local ReactModule = require(script:FindFirstAncestor("ProfilePlatform").Parent.React)
local CommunityVerificationModalModule = require(script.Parent.CommunityVerificationModal)
local UseCommunityVerificationModalRouteViewModelModule = require(script.Parent.useCommunityVerificationModalRouteViewModel)

return function()
	-- upvalues: UseCommunityVerificationModalRouteViewModelModule (copy), ReactModule (copy), CommunityVerificationModalModule (copy)
	return ReactModule.createElement(CommunityVerificationModalModule, (UseCommunityVerificationModalRouteViewModelModule()))
end