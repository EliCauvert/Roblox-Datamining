-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return function(p1, List)
	local LocalUserId = p1.LocalUserId
	
	for _, Value in ipairs(List) do
		if Value ~= LocalUserId then
			return Value
		end
	end
end