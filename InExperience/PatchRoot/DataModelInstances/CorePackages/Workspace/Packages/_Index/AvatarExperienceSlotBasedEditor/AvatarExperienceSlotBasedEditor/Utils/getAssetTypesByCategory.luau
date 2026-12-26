-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local CryoModule = require(script:FindFirstAncestor("AvatarExperienceSlotBasedEditor").Parent.Cryo)
local CategoriesModule = require(script.Parent.Parent.Enums.Categories)
local _ = require(script.Parent.Parent.Types)
local BodyAssetTypes = require(script.Parent.Parent.Constants).BodyAssetTypes

return function(Body, List)
	-- upvalues: CategoriesModule (copy), CryoModule (copy), BodyAssetTypes (copy)
	local T = {}
	local MapResult = if Body == CategoriesModule.Body then CryoModule.List.map(BodyAssetTypes, function(p1): string
		return (tostring(p1.Value))
	end) else {}
	
	for _, Value in List do
		MapResult = CryoModule.List.join(MapResult or {}, CryoModule.List.map(CryoModule.List.filter(Value.assetTypes, function(Key): boolean
			-- upvalues: T (copy)
			if T[Key] then
				return false
			else
				T[Key] = true
				
				return true
			end
		end), function(p1): string
			return (tostring(p1.Value))
		end))
	end
	if CryoModule.List.find(MapResult, (tostring(Enum.AssetType.RightShoeAccessory.Value))) then
		table.insert(MapResult, (tostring(Enum.AssetType.LeftShoeAccessory.Value)))
	end
	return MapResult
end