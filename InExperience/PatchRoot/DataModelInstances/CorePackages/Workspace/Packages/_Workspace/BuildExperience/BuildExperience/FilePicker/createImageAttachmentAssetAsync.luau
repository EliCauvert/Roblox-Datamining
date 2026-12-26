-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local PromiseModule = require(Parent.Promise)
local AssetUserAuthModule = require(Parent.DataHydration.AssetUserAuth)
local DataHydrationUtils = require(Parent.DataHydration).DataHydrationUtils

return function(Buf, p1)
	-- upvalues: DataHydrationUtils (copy), PromiseModule (copy), AssetUserAuthModule (copy)
	local LocalPlayerUserId = DataHydrationUtils.getLocalPlayerUserId()
	
	if LocalPlayerUserId == nil then
		return PromiseModule.reject("No local user")
	else
		return AssetUserAuthModule.getAssetUserAuthStore().createImageAsset(buffer.tostring(Buf), p1, {
			displayName = "Build chat attachment",
			description = "Build chat image attachment",
			userId = tostring(LocalPlayerUserId)
		})
	end
end