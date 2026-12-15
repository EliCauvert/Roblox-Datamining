local self = setmetatable({}, { __mode = "k" })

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
		-- upvalues: self (copy)
		local SelfEntry = self[Key]
		
		if SelfEntry == nil then
			SelfEntry = {
				dictatedText = nil,
				dictatedCharCount = 0,
				dictationCount = 0,
				dictatedMs = 0
			}
			self[Key] = SelfEntry
		end
		return SelfEntry
	end
}