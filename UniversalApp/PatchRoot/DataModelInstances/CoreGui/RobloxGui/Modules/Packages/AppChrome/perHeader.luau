local _ = script:FindFirstAncestor("AppChrome").Parent

local function liveEntry(List, Key)
	for _, value in List do
		for _, value1 in value.pageStack do
			if value1.key == Key then
				return value1
			end
		end
	end
	return nil
end

return function(Callback1, Callback)
	-- upvalues: liveEntry (copy)
	local t = {}
	
	return function(Key)
		-- upvalues: t (copy), Callback (copy), liveEntry (upval), Callback1 (copy)
		local Entry = t[Key]
		
		if Entry ~= nil then
			return Entry
		end
		local CallbackResult = Callback(Key)
		local LiveEntryResult = liveEntry(Callback1(false), Key)
		
		if LiveEntryResult ~= nil and not LiveEntryResult.scope.isDisposed() then
			t[Key] = CallbackResult
			LiveEntryResult.scope.onDispose(function()
				-- upvalues: t (upval), Key (copy)
				t[Key] = nil
			end)
		end
		return CallbackResult
	end
end