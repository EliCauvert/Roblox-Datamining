-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return function()
	local T = {}
	
	return function(Key)
		-- upvalues: T (copy)
		local Text = nil
		if T[Key] == nil then
			T[Key] = 1
			
			return Key
		end
		while true do
			T[Key] += 1
			Text = `{Key}_{T[Key]}`
			if T[Text] == nil then
				break
			end
		end
		return Text
	end
end