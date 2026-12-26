-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return function(p1, p2, p3): number?
	local ValueType = type(p1)
	assert(ValueType == "table", "expected a table for first argument, got " .. ValueType)
	local p4 = p3 or #p1
	for i = p4, 1, -1 do
		if p1[i] == p2 then
			return i
		end
	end
	return nil
end