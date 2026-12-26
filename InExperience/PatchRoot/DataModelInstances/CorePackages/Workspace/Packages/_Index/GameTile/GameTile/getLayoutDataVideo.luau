-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.9ms ]]

local GameTile = script:FindFirstAncestor("GameTile")
local Parent = GameTile.Parent
local _ = require(GameTile.GameTileTypes)
local FFlagLuaAppHomeMomentVideoPrecedence = require(Parent.SharedFlags).FFlagLuaAppHomeMomentVideoPrecedence
local FFlagLuaAppDiscoveryMomentVideoTelemetry = require(Parent.SharedFlags).FFlagLuaAppDiscoveryMomentVideoTelemetry

local function isNonEmptyString(MomentVideoAssetAccessContext): boolean --[[ Line: 17 | Recovered 6 calls inlined by the compiler ]]
	return type(MomentVideoAssetAccessContext) == "string" and MomentVideoAssetAccessContext ~= ""
end

local function getMomentVideo(p1)
	-- upvalues: FFlagLuaAppDiscoveryMomentVideoTelemetry (copy), isNonEmptyString (copy)
	local MomentVideoAssetId = p1.momentVideoAssetId
	
	if isNonEmptyString(MomentVideoAssetId) then
		local MomentVideoAssetAccessContext = p1.momentVideoAssetAccessContext
		
		if isNonEmptyString(MomentVideoAssetAccessContext) then
			return {
				assetId = p1.momentVideoAssetId,
				accessContext = p1.momentVideoAssetAccessContext,
				isMoment = if FFlagLuaAppDiscoveryMomentVideoTelemetry then true else nil
			}
		end
	end
	return nil
end

return function(p1, AssetId)
	-- upvalues: FFlagLuaAppHomeMomentVideoPrecedence (copy), FFlagLuaAppDiscoveryMomentVideoTelemetry (copy), isNonEmptyString (copy)
	local PrimaryMediaAsset = p1 and p1.primaryMediaAsset
	
	if FFlagLuaAppHomeMomentVideoPrecedence then
		local v1 = nil
		if PrimaryMediaAsset then
			local MomentVideoAssetId = PrimaryMediaAsset.momentVideoAssetId
			local Flag = false
			
			if isNonEmptyString(MomentVideoAssetId) then
				local MomentVideoAssetAccessContext = PrimaryMediaAsset.momentVideoAssetAccessContext
				
				if isNonEmptyString(MomentVideoAssetAccessContext) then
					v1 = {
						assetId = PrimaryMediaAsset.momentVideoAssetId,
						accessContext = PrimaryMediaAsset.momentVideoAssetAccessContext,
						isMoment = if FFlagLuaAppDiscoveryMomentVideoTelemetry then true else nil
					}
				else
					Flag = true
				end
			else
				Flag = true
			end
			if Flag then
				v1 = nil
			end
		else
			v1 = nil
		end
		if v1 then
			return v1
		end
	end
	if AssetId then
		return { assetId = AssetId }
	end
	if not PrimaryMediaAsset then
		return nil
	end
	if PrimaryMediaAsset.wideVideoAssetId then
		return { assetId = PrimaryMediaAsset.wideVideoAssetId }
	end
	if FFlagLuaAppHomeMomentVideoPrecedence then
		return nil
	end
	local MomentVideoAssetId = PrimaryMediaAsset.momentVideoAssetId
	
	if isNonEmptyString(MomentVideoAssetId) then
		local MomentVideoAssetAccessContext = PrimaryMediaAsset.momentVideoAssetAccessContext
		
		if isNonEmptyString(MomentVideoAssetAccessContext) then
			return {
				assetId = PrimaryMediaAsset.momentVideoAssetId,
				accessContext = PrimaryMediaAsset.momentVideoAssetAccessContext,
				isMoment = if FFlagLuaAppDiscoveryMomentVideoTelemetry then true else nil
			}
		end
	end
	return nil
end