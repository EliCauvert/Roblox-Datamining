-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local UseAppPolicyFunction = require(script:FindFirstAncestor("AvatarWorkshop").Parent.UniversalAppPolicy).useAppPolicy

local function selectCanUseCustomOutfitNames(p1)
	return p1.getCustomOutfitNames()
end

return function()
	-- upvalues: UseAppPolicyFunction (copy), selectCanUseCustomOutfitNames (copy)
	return UseAppPolicyFunction(selectCanUseCustomOutfitNames)
end