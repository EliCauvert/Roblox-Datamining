return function(Callback)
	local self = setmetatable({}, { __mode = "kv" })
	
	return function(Key)
		-- upvalues: self (copy), Callback (copy)
		local SelfEntry = self[Key]
		
		if SelfEntry == nil then
			SelfEntry = Callback(Key)
			self[Key] = SelfEntry
		end
		return SelfEntry
	end
end