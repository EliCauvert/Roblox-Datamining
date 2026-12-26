-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Dictionary = require(script:FindFirstAncestor("ExpChat").Parent.llama).Dictionary
local Timestamp = 0

return function(p1)
	-- upvalues: Timestamp (ref), Dictionary (copy)
	Timestamp += 1
	
	return Dictionary.join({
		name = "Foo",
		userId = "1",
		text = "Hello, World!",
		id = tostring(Timestamp),
		timestamp = Timestamp
	}, p1)
end