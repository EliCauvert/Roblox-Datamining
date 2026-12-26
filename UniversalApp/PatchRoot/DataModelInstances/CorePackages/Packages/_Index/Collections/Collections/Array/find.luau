-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local _ = require(script.Parent.Parent.Parent.ES7Types)

return function(p1, Callback)
	local v1 = nil
	for i = 1, #p1 do
		v1 = p1[i]
		
		if Callback(v1, i, p1) then
			return v1
		end
	end
	return nil
end