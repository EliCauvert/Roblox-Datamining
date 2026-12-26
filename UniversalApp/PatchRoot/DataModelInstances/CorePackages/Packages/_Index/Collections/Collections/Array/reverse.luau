-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local _ = require(script.Parent.Parent.Parent.ES7Types)

return function(p1)
	local CountP0 = #p1
	local Index = 1
	while Index < CountP0 do
		local v1 = p1[Index]
		p1[Index] = p1[CountP0]
		p1[CountP0] = v1
		Index += 1
		CountP0 -= 1
	end
	return p1
end