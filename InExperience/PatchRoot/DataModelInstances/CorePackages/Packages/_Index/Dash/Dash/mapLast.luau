-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(p1, Callback)
	local CallbackResult = nil
	for i = #p1, 1, -1 do
		CallbackResult = Callback(p1[i], i)
		
		if CallbackResult ~= nil then
			return CallbackResult
		end
	end
	return nil
end