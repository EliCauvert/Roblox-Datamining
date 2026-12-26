-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

return function(p1)
	local _Font = p1 and p1.Font
	
	if typeof(_Font) == "EnumItem" and _Font:IsA("Font") then
		return Font.fromEnum(_Font)
	else
		return _Font
	end
end