local Parent = script:FindFirstAncestor("BuildExperience").Parent
local PromiseModule = require(Parent.Promise)
local AssetUserAuthModule = require(Parent.DataHydration.AssetUserAuth)
local DataHydrationUtils = require(Parent.DataHydration).DataHydrationUtils

return function(Buf, p1)
	-- upvalues: DataHydrationUtils (copy), PromiseModule (copy), AssetUserAuthModule (copy)
	local LocalPlayerUserId = DataHydrationUtils.getLocalPlayerUserId()
	
	return if LocalPlayerUserId == nil then PromiseModule.reject("No local user") else AssetUserAuthModule.getAssetUserAuthStore().createImageAsset(buffer.tostring(Buf), p1, {
		displayName = "Build chat attachment",
		description = "Build chat image attachment",
		userId = tostring(LocalPlayerUserId)
	})
end