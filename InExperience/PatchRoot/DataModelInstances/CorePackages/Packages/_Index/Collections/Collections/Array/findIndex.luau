-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local _ = require(script.Parent.Parent.Parent.ES7Types)

return function(p1, Callback): number
	for i = 1, #p1 do
		if Callback(p1[i], i, p1) then
			return i
		end
	end
	return -1
end