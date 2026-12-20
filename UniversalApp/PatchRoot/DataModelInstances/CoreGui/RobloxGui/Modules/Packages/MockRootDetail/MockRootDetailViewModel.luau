local Parent = script:FindFirstAncestor("MockRootDetail").Parent
local CreateChildrenModule = require(Parent.MarginFixture.createChildren)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local OpenHeldRouteModule = require(Parent.MarginFixture.openHeldRoute)
local SignalsModule = require(Parent.Signals)
local Frozen = table.freeze({
	{ name = "MockRootDiscovery", label = "Root Discovery" },
	{ name = "MockDrawer", label = "Drawer" },
	{ name = "MockSnackbar", label = "Snackbar" },
	{ name = "MockNotification", label = "Notification" },
	{ name = "MockCallOverlay", label = "CallOverlay" },
	{ name = "MockPersistentPanel", label = "Persistent panel" },
	{
		name = "MockProgressivePromotion",
		label = "Progressive Promotion"
	},
	{
		name = "MockQueuedTransitions",
		label = "Queued transitions"
	}
})

local function _()
	return { trigger = "GameDetailsMoreMenu", rootPlaceId = "1" }
end

return function(p1)
	-- upvalues: CreateChildrenModule (copy), SignalsModule (copy), Frozen (copy), OpenHeldRouteModule (copy), GetRuntimeHostFunction (copy)
	local ChildrenModule = CreateChildrenModule(p1)
	
	return {
		marginPopover = ChildrenModule.popover,
		marginMenu = ChildrenModule.menu,
		links = SignalsModule.createComputed(function(_)
			-- upvalues: Frozen (upval)
			return Frozen
		end),
		onOpen = function(p2)
			-- upvalues: OpenHeldRouteModule (upval)
			OpenHeldRouteModule(p2)
		end,
		onInviteFriends = function()
			-- upvalues: GetRuntimeHostFunction (upval)
			GetRuntimeHostFunction().showDialog({
				route = "MockGameInvite",
				routeParameters = { trigger = "GameDetailsMoreMenu", rootPlaceId = "1" }
			})
		end,
		onInviteFriendsTwice = function()
			-- upvalues: GetRuntimeHostFunction (upval)
			local RuntimeHost = GetRuntimeHostFunction()
			RuntimeHost.showDialog({
				route = "MockGameInvite",
				routeParameters = { trigger = "GameDetailsMoreMenu", rootPlaceId = "1" }
			})
			RuntimeHost.showDialog({
				route = "MockGameInvite",
				routeParameters = { trigger = "GameDetailsMoreMenu", rootPlaceId = "1" }
			})
		end
	}
end