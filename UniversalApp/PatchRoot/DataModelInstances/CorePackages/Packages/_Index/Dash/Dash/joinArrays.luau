-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local _ = require(script.Parent.Types)

return function(...)
	local T = {}
	
	for _, Value in { ... } do
		if Value then
			table.move(Value, 1, #Value, #T + 1, T)
		end
	end
	return T
end