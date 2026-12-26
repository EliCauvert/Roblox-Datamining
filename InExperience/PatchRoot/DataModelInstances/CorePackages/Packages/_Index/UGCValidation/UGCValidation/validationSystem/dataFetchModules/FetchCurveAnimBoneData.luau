-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local CurveAnimBoneHierarchyUtilsModule = require(script.Parent.Parent.Parent.util.CurveAnimBoneHierarchyUtils)

return {
	getData = function(List)
		-- upvalues: CurveAnimBoneHierarchyUtilsModule (copy)
		if not List then
			return nil
		end
		if typeof(List) ~= "table" or #List == 0 then
			return nil
		end
		local Flag = false
		
		for _, Value in List do
			for _, Folder in Value:GetDescendants() do
				if Folder:IsA("Folder") and CurveAnimBoneHierarchyUtilsModule.isBoneFolderName(Folder.Name) then
					Flag = true
					break
				end
			end
			if Flag then break end
		end
		return if Flag then { hasBones = true } else nil
	end
}