local NotificationsHeaderWidget = script:FindFirstAncestor("NotificationsHeaderWidget")
local Parent = NotificationsHeaderWidget.Parent
local CreateQueryStoreModule = require(Parent.Data.createQueryStore)
local ObserveIdentityFunction = require(Parent.Data.observeIdentity).observeIdentity
local HostScopedModule = require(Parent.Host.hostScoped)
local SignalsModule = require(Parent.Signals)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)
local NotificationsHeaderWidgetRequestsModule = require(NotificationsHeaderWidget.Generated.NotificationsHeaderWidgetRequests)

local function _()
	return { unreadCount = 0 }
end

local function createState(p1)
	-- upvalues: SignalsModule (copy), NotificationsHeaderWidgetRequestsModule (copy), SignalsExperimentalModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(({ unreadCount = 0 }).unreadCount)
	local Count = 0
	
	local function fetchRequest()
		-- upvalues: NotificationsHeaderWidgetRequestsModule (upval), SignalsExperimentalModule (upval), Signal2 (copy)
		return {
			send = function()
				-- upvalues: NotificationsHeaderWidgetRequestsModule (upval)
				return (NotificationsHeaderWidgetRequestsModule.GetUnreadNotificationCount())
			end,
			apply = function(p2)
				-- upvalues: SignalsExperimentalModule (upval), Signal2 (upval)
				SignalsExperimentalModule.batch(function()
					-- upvalues: Signal2 (upval), p2 (copy)
					Signal2(p2.unreadNotifications)
				end)
				
				return p2
			end
		}
	end
	
	return {
		getUnreadCount = Signal,
		setUnreadCount = Signal2,
		status = p1.status("fetch"),
		fetch = function()
			-- upvalues: p1 (copy), fetchRequest (copy)
			return p1.fetchIfNeeded("fetch", (fetchRequest())):andThen(function() end)
		end,
		refetch = function()
			-- upvalues: p1 (copy)
			p1.refetch("fetch")
		end,
		reset = function()
			-- upvalues: SignalsExperimentalModule (upval), Signal2 (copy)
			local config = { unreadCount = 0 }
			SignalsExperimentalModule.batch(function()
				-- upvalues: Signal2 (upval), config (copy)
				Signal2(config.unreadCount)
			end)
		end,
		identityCheck = function()
			-- upvalues: Count (ref)
			local Count1 = Count
			
			return function(): boolean
				-- upvalues: Count (upval), Count1 (copy)
				return Count == Count1
			end
		end,
		dispose = function() end
	}, function()
		-- upvalues: Count (ref)
		Count += 1
	end
end

local function create(Host)
	-- upvalues: CreateQueryStoreModule (copy), createState (copy), ObserveIdentityFunction (copy)
	local QueryStoreModule = CreateQueryStoreModule(Host, {})
	local State, State2 = createState(QueryStoreModule)
	local Clear = ObserveIdentityFunction(Host.identity, "clear", { fence = State2, clear = State.reset })
	
	function State.dispose()
		-- upvalues: Clear (copy), State2 (copy), QueryStoreModule (copy)
		Clear()
		State2()
		QueryStoreModule.dispose()
	end
	
	return State
end

return table.freeze({
	create = create,
	get = HostScopedModule("NotificationsHeaderWidget.UnreadCount", function(Host)
		-- upvalues: create (copy), NotificationsHeaderWidget (copy)
		local CreateResult = create(Host)
		local StartResult = require(NotificationsHeaderWidget.UnreadCountDriver)({ host = Host, store = CreateResult }).start()
		local DisposeFunction = CreateResult.dispose
		
		function CreateResult.dispose()
			-- upvalues: StartResult (copy), DisposeFunction (copy)
			StartResult()
			DisposeFunction()
		end
		
		return CreateResult
	end).get
})