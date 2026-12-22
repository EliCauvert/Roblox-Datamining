local CreatePersistedValueModule = require(script:FindFirstAncestor("Home").Parent.Data.createPersistedValue)

return function(p1)
	-- upvalues: CreatePersistedValueModule (copy)
	local PersistedValueModule = CreatePersistedValueModule(p1, {
		key = "KidsAccountHasResetToDefaultTheme",
		backend = "appStorage",
		scope = "device",
		format = "text",
		identity = "keep",
		readOnly = true
	})
	local ReadResult = PersistedValueModule.read()
	PersistedValueModule.dispose()
	
	return if type(ReadResult) == "string" then ReadResult else nil
end