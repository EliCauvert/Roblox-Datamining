-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent
local ParseContentIdsModule = require(Parent.util.ParseContentIds)
local GetFFlagUGCValidateEmptySurfaceAppearanceModule = require(Parent.flags.getFFlagUGCValidateEmptySurfaceAppearance)

local function findSurfaceAppearances(Object, p1)
	-- upvalues: UGCValidationService (copy), ParseContentIdsModule (copy), GetFFlagUGCValidateEmptySurfaceAppearanceModule (copy)
	local SurfaceAppearances = {}
	local SurfaceAppearances1 = {}
	local Descendants = Object:GetDescendants()
	table.insert(Descendants, Object)
	
	for _, SurfaceAppearance in Descendants do
		if SurfaceAppearance:IsA("SurfaceAppearance") then
			local TexturePackPropertyValue = UGCValidationService:GetPropertyValue(SurfaceAppearance, "TexturePack")
			
			if if TexturePackPropertyValue then ParseContentIdsModule.tryGetAssetIdFromContentId(TexturePackPropertyValue) else nil then
				table.insert(SurfaceAppearances, SurfaceAppearance)
			elseif not GetFFlagUGCValidateEmptySurfaceAppearanceModule() then
				table.insert(SurfaceAppearances1, SurfaceAppearance)
			elseif SurfaceAppearance.ColorMap and SurfaceAppearance.ColorMap ~= "" or (SurfaceAppearance.MetalnessMap and SurfaceAppearance.MetalnessMap ~= "" or (SurfaceAppearance.NormalMap and SurfaceAppearance.NormalMap ~= "" or (SurfaceAppearance.RoughnessMap and SurfaceAppearance.RoughnessMap ~= "" or SurfaceAppearance.EmissiveMaskContent and (SurfaceAppearance.EmissiveMaskContent.SourceType == Enum.ContentSourceType.Uri and (SurfaceAppearance.EmissiveMaskContent.Uri and SurfaceAppearance.EmissiveMaskContent.Uri ~= ""))))) or not p1 then
				table.insert(SurfaceAppearances1, SurfaceAppearance)
			end
		end
	end
	return SurfaceAppearances, SurfaceAppearances1
end

return {
	findSurfaceAppearancesMissingTexturePacks = function(p2, p3)
		-- upvalues: findSurfaceAppearances (copy)
		local _, SurfaceAppearances2 = findSurfaceAppearances(p2, p3)
		
		return SurfaceAppearances2
	end,
	findSurfaceAppearancesWithTexturePacks = function(p2)
		-- upvalues: findSurfaceAppearances (copy)
		return (findSurfaceAppearances(p2, false))
	end
}