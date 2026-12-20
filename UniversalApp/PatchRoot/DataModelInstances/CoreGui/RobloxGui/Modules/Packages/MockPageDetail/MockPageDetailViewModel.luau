local Parent = script:FindFirstAncestor("MockPageDetail").Parent
local CreateChildrenModule = require(Parent.MarginFixture.createChildren)
local OpenHeldRouteModule = require(Parent.MarginFixture.openHeldRoute)
local SignalsModule = require(Parent.Signals)
local Frozen = table.freeze({ { name = "MockPageDiscovery", label = "Page Discovery" } })

return function(p1)
	-- upvalues: SignalsModule (copy), CreateChildrenModule (copy), Frozen (copy), OpenHeldRouteModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(0)
	local ChildrenModule = CreateChildrenModule(p1)
	
	return {
		marginPopover = ChildrenModule.popover,
		marginMenu = ChildrenModule.menu,
		createChatPresses = Signal,
		headerActions = {
			createChat = {
				onActivated = function()
					-- upvalues: Signal2 (copy), Signal (copy)
					Signal2(Signal(false) + 1)
				end
			}
		},
		links = SignalsModule.createComputed(function(_)
			-- upvalues: Frozen (upval)
			return Frozen
		end),
		onOpen = function(p2)
			-- upvalues: OpenHeldRouteModule (upval)
			OpenHeldRouteModule(p2)
		end
	}
end