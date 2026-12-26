-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local AvatarExperienceSave = script:FindFirstAncestor("AvatarExperienceSave")
local TutilsModule = require(AvatarExperienceSave.Parent.tutils)
local _ = require(AvatarExperienceSave.Context.AvatarSaveContext)

return function(p1, List)
	-- upvalues: TutilsModule (copy)
	local Flag = false
	
	for i, Value in List do
		if p1.equipped.EquippedAssets[Value] and p1.equipped.EquippedAssets[Value][i] then
			Flag = true
			p1.equipped.EquippedAssets[Value][i] = nil
			
			if TutilsModule.fieldCount(p1.equipped.EquippedAssets[Value]) == 0 then
				p1.equipped.EquippedAssets[Value] = nil
			end
		end
	end
	return p1, Flag
end