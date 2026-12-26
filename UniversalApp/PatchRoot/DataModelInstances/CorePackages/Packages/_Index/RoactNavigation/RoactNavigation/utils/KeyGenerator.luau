-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Text = "id-" .. tostring(math.random(100000, 1000000))
local Count = 0

return {
	_TESTING_ONLY_normalize_keys = function()
		-- upvalues: Text (ref), Count (ref)
		Text = "id-"
		Count = 0
	end,
	generateKey = function(): string
		-- upvalues: Text (ref), Count (ref)
		local Text1 = Text .. tostring(Count)
		Count += 1
		
		return Text1
	end
}