local GetSduiPoolStoreFunction = require(script:FindFirstAncestor("SduiVerticalFeed").Parent.SduiBuilder.SduiPoolStore).getSduiPoolStore

return function(p1, p2)
	-- upvalues: GetSduiPoolStoreFunction (copy)
	local SduiPoolStore = GetSduiPoolStoreFunction(p1)
	SduiPoolStore.setLayoutStore(p2)
	
	return function()
		-- upvalues: SduiPoolStore (copy)
		SduiPoolStore.setLayoutStore(nil)
	end
end