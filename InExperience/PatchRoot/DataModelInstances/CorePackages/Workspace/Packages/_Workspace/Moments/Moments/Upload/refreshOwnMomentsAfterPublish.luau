-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local Parent = script:FindFirstAncestor("Moments").Parent
local Players = game:GetService("Players")
local _ = require(Parent.DataHydration.MomentsStoreTypes)
local MomentsGetMomentsUserStoreModule = require(Parent.DataHydration.MomentsGetMomentsUserStore)

local function findByAssetId(List, AssetId)
	if List == nil then
		return nil
	end
	for _, Value in List do
		if Value.assetId == AssetId then
			return Value
		end
	end
	return nil
end

return function(AssetId, p1)
	-- upvalues: MomentsGetMomentsUserStoreModule (copy), Players (copy)
	local p2 = p1 or {}
	local MomentsGetMomentsUserStoreModuleResult = if p2.userStore == nil then MomentsGetMomentsUserStoreModule(false) else p2.userStore
	local Wait: (any) -> () = p2.wait or function(Duration)
		task.wait(Duration)
	end
	local LocalUserId = nil
	
	if p2.getLocalUserId == nil then
		local LocalPlayer = Players.LocalPlayer
		LocalUserId = if LocalPlayer == nil then nil else LocalPlayer.UserId
	else
		LocalUserId = p2.getLocalUserId()
	end
	if LocalUserId == nil then
		return nil
	end
	local v1 = nil
	for i = 1, 6 do
		if i > 1 then
			Wait(2)
		end
		MomentsGetMomentsUserStoreModuleResult.invalidateUser(LocalUserId)
		local v2, v3 = MomentsGetMomentsUserStoreModuleResult.getUserMoments(LocalUserId, nil):await()
		
		if v2 then
			local Moments = v3.moments
			
			if Moments == nil then
				v1 = nil
			else
				v1 = nil
				
				for _, Moment in Moments do
					if Moment.assetId == AssetId then
						v1 = Moment
						break
					end
				end
			end
			if v1 ~= nil then
				return v1
			end
		end
	end
	return nil
end