-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local _ = require(script:FindFirstAncestor("AvatarExperienceSave").Context.AvatarSaveContext)
local GetSaveDictModule = require(script.Parent.getSaveDict)

return function(p1, p2): boolean
	-- upvalues: GetSaveDictModule (copy)
	for _, Value in GetSaveDictModule(p1, p2) do
		if Value then
			return true
		end
	end
	return false
end