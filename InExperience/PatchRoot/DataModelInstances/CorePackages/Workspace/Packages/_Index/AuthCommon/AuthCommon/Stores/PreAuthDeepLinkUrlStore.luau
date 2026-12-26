-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Url = nil

return {
	getUrl = function()
		-- upvalues: Url (ref)
		return Url
	end,
	setUrl = function(Value)
		-- upvalues: Url (ref)
		Url = Value
	end
}