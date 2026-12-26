-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(p1, Callback)
	local v1 = nil
	for i = #p1, 1, -1 do
		v1 = p1[i]
		
		if not Callback then
			return v1
		elseif not Callback or not Callback(v1, i) then
			continue
		else
			return v1
		end
	end
	return nil
end