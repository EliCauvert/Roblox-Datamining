-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return function(p1, p2)
	local p3 = p2 or p1
	
	if p3 == nil then
		return nil
	elseif p3.type == "system" or p3.visibility == "hidden" then
		return nil
	elseif p3.status == "Moderated" or p3.status == "Failed" then
		return nil
	else
		local Content = p3.content
		
		return if type(Content) == "string" and Content ~= "" then Content else nil
	end
end