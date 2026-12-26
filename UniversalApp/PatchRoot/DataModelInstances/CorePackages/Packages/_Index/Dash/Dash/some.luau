-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(List, Callback): boolean
	for i, Value in List do
		if Callback(Value, i) then
			return true
		end
	end
	return false
end