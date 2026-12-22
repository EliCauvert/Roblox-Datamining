local BuyRobuxHeaderWidget = script:FindFirstAncestor("BuyRobuxHeaderWidget")
local Parent = BuyRobuxHeaderWidget.Parent
local CreateQueryStoreModule = require(Parent.Data.createQueryStore)
local ObserveIdentityFunction = require(Parent.Data.observeIdentity).observeIdentity
local HostScopedModule = require(Parent.Host.hostScoped)
local SignalsModule = require(Parent.Signals)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)
local RobuxBadgeModule = require(BuyRobuxHeaderWidget.StoreExtensions.RobuxBadge)
local BuyRobuxHeaderWidgetRequestsModule = require(BuyRobuxHeaderWidget.Generated.BuyRobuxHeaderWidgetRequests)

local function _()
	return {
		activeVirtualItemStartTimeSecondsUtc = 0,
		hasFetched = false,
		isVirtualItemAvailable = false,
		showBadge = false
	}
end

local function createState(p1)
	-- upvalues: SignalsModule (copy), BuyRobuxHeaderWidgetRequestsModule (copy), SignalsExperimentalModule (copy)
	local config = {
		activeVirtualItemStartTimeSecondsUtc = 0,
		hasFetched = false,
		isVirtualItemAvailable = false,
		showBadge = false
	}
	local Signal, Signal2 = SignalsModule.createSignal(config.activeVirtualItemStartTimeSecondsUtc)
	local Signal1, Signal2_1 = SignalsModule.createSignal(config.hasFetched)
	local Signal3, Signal2_2 = SignalsModule.createSignal(config.isVirtualItemAvailable)
	local Signal4, Signal2_3 = SignalsModule.createSignal(config.showBadge)
	local Count = 0
	
	local function fetchRequest()
		-- upvalues: BuyRobuxHeaderWidgetRequestsModule (upval), SignalsExperimentalModule (upval), Signal2 (copy), Signal2_2 (copy)
		return {
			send = function()
				-- upvalues: BuyRobuxHeaderWidgetRequestsModule (upval)
				return (BuyRobuxHeaderWidgetRequestsModule.GetRobuxBadge())
			end,
			apply = function(p2)
				-- upvalues: SignalsExperimentalModule (upval), Signal2 (upval), Signal2_2 (upval)
				SignalsExperimentalModule.batch(function()
					-- upvalues: Signal2 (upval), p2 (copy), Signal2_2 (upval)
					Signal2(p2.active_virtual_item_start_time_seconds_utc)
					Signal2_2(p2.is_virtual_item_available)
				end)
				
				return p2
			end
		}
	end
	
	return {
		getActiveVirtualItemStartTimeSecondsUtc = Signal,
		setActiveVirtualItemStartTimeSecondsUtc = Signal2,
		getHasFetched = Signal1,
		setHasFetched = Signal2_1,
		getIsVirtualItemAvailable = Signal3,
		setIsVirtualItemAvailable = Signal2_2,
		getShowBadge = Signal4,
		setShowBadge = Signal2_3,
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
			-- upvalues: SignalsExperimentalModule (upval), Signal2 (copy), Signal2_1 (copy), Signal2_2 (copy), Signal2_3 (copy)
			local config = {
				activeVirtualItemStartTimeSecondsUtc = 0,
				hasFetched = false,
				isVirtualItemAvailable = false,
				showBadge = false
			}
			SignalsExperimentalModule.batch(function()
				-- upvalues: Signal2 (upval), config (copy), Signal2_1 (upval), Signal2_2 (upval), Signal2_3 (upval)
				Signal2(config.activeVirtualItemStartTimeSecondsUtc)
				Signal2_1(config.hasFetched)
				Signal2_2(config.isVirtualItemAvailable)
				Signal2_3(config.showBadge)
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

local ApiFunction = RobuxBadgeModule.api

local function create(p1)
	-- upvalues: CreateQueryStoreModule (copy), createState (copy), ObserveIdentityFunction (copy), ApiFunction (copy)
	local QueryStoreModule = CreateQueryStoreModule(p1, {})
	local State, State2 = createState(QueryStoreModule)
	local Clear = ObserveIdentityFunction(p1.identity, "clear", { fence = State2, clear = State.reset })
	
	function State.dispose()
		-- upvalues: Clear (copy), State2 (copy), QueryStoreModule (copy)
		Clear()
		State2()
		QueryStoreModule.dispose()
	end
	
	local ApiResult = ApiFunction(State, p1)
	local DisposeFunction = State.dispose
	
	function State.dispose()
		-- upvalues: ApiResult (copy), DisposeFunction (copy)
		ApiResult.stop()
		DisposeFunction()
	end
	
	return {
		getActiveVirtualItemStartTimeSecondsUtc = State.getActiveVirtualItemStartTimeSecondsUtc,
		setActiveVirtualItemStartTimeSecondsUtc = State.setActiveVirtualItemStartTimeSecondsUtc,
		getHasFetched = State.getHasFetched,
		setHasFetched = State.setHasFetched,
		getIsVirtualItemAvailable = State.getIsVirtualItemAvailable,
		setIsVirtualItemAvailable = State.setIsVirtualItemAvailable,
		getShowBadge = State.getShowBadge,
		setShowBadge = State.setShowBadge,
		status = State.status,
		fetch = State.fetch,
		refetch = State.refetch,
		reset = State.reset,
		identityCheck = State.identityCheck,
		dispose = State.dispose,
		acknowledge = ApiResult.acknowledge,
		load = ApiResult.load,
		stop = ApiResult.stop
	}
end

return table.freeze({
	create = create,
	get = HostScopedModule("BuyRobuxHeaderWidget.RobuxBadge", create).get
})