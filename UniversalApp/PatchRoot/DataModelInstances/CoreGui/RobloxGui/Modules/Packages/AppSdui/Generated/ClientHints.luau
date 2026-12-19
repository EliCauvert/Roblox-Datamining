local Parent = script:FindFirstAncestor("AppSdui").Parent
local GetClientHintsFunction = require(Parent.SduiBuilder.getClientHints).getClientHints

return function()
	-- upvalues: GetClientHintsFunction (copy), Parent (copy)
	local ClientHints = GetClientHintsFunction()
	ClientHints.register("prewarm_icon", {
		contentType = "universe",
		idKey = "universe_id",
		fetchMany = function(p1)
			-- upvalues: Parent (upval)
			require(Parent.Games.Generated.DataStores.GameIconDataStore).get().getAndFetchMany(p1)
		end
	})
	ClientHints.register("prewarm_large_icon", {
		contentType = "universe",
		idKey = "universe_id",
		fetchMany = function(p1)
			-- upvalues: Parent (upval)
			require(Parent.Games.Generated.DataStores.LargeGameIconDataStore).get().getAndFetchMany(p1)
		end
	})
end