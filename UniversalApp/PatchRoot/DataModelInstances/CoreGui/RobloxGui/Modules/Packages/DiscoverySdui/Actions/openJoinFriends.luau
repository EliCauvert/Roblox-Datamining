local DiscoverySdui = script:FindFirstAncestor("DiscoverySdui")
local Parent = DiscoverySdui.Parent
local DiscoverySduiSheetRoutesModule = require(DiscoverySdui.Generated.DiscoverySduiSheetRoutes)

return {
	handle = function(p1, _, _, _, _)
		-- upvalues: Parent (copy), DiscoverySduiSheetRoutesModule (copy)
		require(Parent.Host.RuntimeHost).getRuntimeHost().showSheet(DiscoverySduiSheetRoutesModule.Routes.JoinFriends, {
			placeId = tostring(p1.placeId),
			universeId = tostring(p1.universeId)
		})
	end
}