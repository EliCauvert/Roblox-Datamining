-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(p1, Callback): number?
	for i = 1, #p1 do
		if Callback(p1[i], i) then
			return i
		end
	end
	return nil
end