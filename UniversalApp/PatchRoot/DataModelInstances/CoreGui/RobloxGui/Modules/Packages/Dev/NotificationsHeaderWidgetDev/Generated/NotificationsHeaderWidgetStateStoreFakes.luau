local Parent = script:FindFirstAncestor("NotificationsHeaderWidgetDev").Parent.Parent
local CreateFakeHostModule = require(Parent.Dev.HostDev.createFakeHost)
local PromiseModule = require(Parent.Promise)
local SignalsModule = require(Parent.Signals)

return table.freeze({
	UnreadCount = function(p1, p2)
		-- upvalues: Parent (copy), CreateFakeHostModule (copy), SignalsModule (copy), PromiseModule (copy)
		local CreateResult = require(Parent.NotificationsHeaderWidget.Generated.StateStores.UnreadCountStateStore).create(CreateFakeHostModule())
		local P0 = p1 or {}
		for Text, value in P0 do
			CreateResult["set" .. string.upper((string.sub(Text, 1, 1))) .. string.sub(Text, 2)](value)
		end
		local Copy = table.clone(CreateResult)
		Copy.status = SignalsModule.createSignal("Ready")
		
		function Copy.fetch()
			-- upvalues: PromiseModule (upval)
			return PromiseModule.resolve()
		end
		
		function Copy.refetch() end
		
		local P1 = p2 or {}
		for i, value1 in P1 do
			Copy[i] = value1
		end
		return Copy
	end
})