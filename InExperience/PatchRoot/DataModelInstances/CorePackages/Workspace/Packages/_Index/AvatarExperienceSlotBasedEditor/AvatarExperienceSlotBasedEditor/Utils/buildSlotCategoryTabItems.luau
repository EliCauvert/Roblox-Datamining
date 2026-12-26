-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local _ = require(script:FindFirstAncestor("AvatarExperienceSlotBasedEditor").Parent.AvatarExperienceUIKit)
local _ = require(script.Parent.Parent.Types)
local _ = require(script.Parent.Parent.Enums.Categories)

return function(List, p1)
	local List1 = {}
	
	for Id, Value in List do
		if not Value.hide then
			table.insert(List1, {
				id = Id,
				text = p1[Value.nameTranslationKey] or Value.nameTranslationKey
			})
		end
	end
	table.sort(List1, function(A, B): boolean
		-- upvalues: List (copy)
		return List[A.id].index < List[B.id].index
	end)
	
	return List1
end