-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Meta = setmetatable({}, { __mode = "k" })

return {
	create = function()
		return {
			dictatedText = nil,
			dictatedCharCount = 0,
			dictationCount = 0,
			dictatedMs = 0
		}
	end,
	get = function(Key)
		-- upvalues: Meta (copy)
		local Entry = Meta[Key]
		
		if Entry == nil then
			Entry = {
				dictatedText = nil,
				dictatedCharCount = 0,
				dictationCount = 0,
				dictatedMs = 0
			}
			Meta[Key] = Entry
		end
		return Entry
	end
}