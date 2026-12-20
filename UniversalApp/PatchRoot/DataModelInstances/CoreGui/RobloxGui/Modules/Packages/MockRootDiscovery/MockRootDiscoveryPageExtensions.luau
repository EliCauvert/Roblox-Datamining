local Parent = script:FindFirstAncestor("MockRootDiscovery").Parent

return {
	beforePageBuild = function(p1, _, p2)
		-- upvalues: Parent (copy)
		local Message = if type(p1) == "table" then p1.message else nil
		
		if type(Message) ~= "string" then return end
		local GetResult = require(Parent.Games.Generated.DataStores.GameInfoDataStore).get()
		
		if p2 then
			GetResult.fillMany({ MockRootDiscoveryGreeting = { name = Message } })
			
			return
		else
			GetResult.updateMany({ MockRootDiscoveryGreeting = { name = Message } }, false)
		end
	end
}