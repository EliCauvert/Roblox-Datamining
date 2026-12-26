-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

function FindFirstAncestorWithTag(Object, Tag)
	if Object == nil then
		return nil
	elseif Object:HasTag(Tag) then
		return Object
	else
		return FindFirstAncestorWithTag(Object.Parent, Tag)
	end
end

return FindFirstAncestorWithTag