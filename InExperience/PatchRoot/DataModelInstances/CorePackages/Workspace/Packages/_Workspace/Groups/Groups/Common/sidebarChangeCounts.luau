local Parent = script:FindFirstAncestor("Groups").Parent
local DataHydrationModule = require(Parent.DataHydration)
local PromiseModule = require(Parent.Promise)
local SduiSharedUtilitiesModule = require(Parent.SduiSharedUtilities)
local SignalsModule = require(Parent.Signals)
local FetchGroupSduiPageModule = require(script.Parent.fetchGroupSduiPage)
local _ = require(script.Parent.getGroupSduiPageConfig)
local _ = require(script.Parent.Types)
local MembershipChangeCountResults = {}
local Signal, Signal2 = SignalsModule.createSignal(0)
local Tbl = {}
local Computed = SignalsModule.createComputed(function(p1)
	-- upvalues: DataHydrationModule (copy)
	return DataHydrationModule.Group.getGroupInfoStore(p1).membershipChangeCount(p1)
end)
local Tbl1 = {}

local function _()
	-- upvalues: DataHydrationModule (copy)
	return DataHydrationModule.Group.getGroupInfoStore(false).membershipChangeCount(false)
end

local function fetchCounted(p1, LoadTimer, p2, p3)
	-- upvalues: SduiSharedUtilitiesModule (copy), DataHydrationModule (copy), FetchGroupSduiPageModule (copy), MembershipChangeCountResults (copy)
	local ConfigKey = p1.configKey
	local MembershipChangeCountResult = if SduiSharedUtilitiesModule.getSduiApiStore().isInFlight(ConfigKey) then nil else DataHydrationModule.Group.getGroupInfoStore(false).membershipChangeCount(false)
	
	return FetchGroupSduiPageModule(p1, LoadTimer, p2, p3):andThen(function()
		-- upvalues: MembershipChangeCountResult (copy), MembershipChangeCountResults (upval), ConfigKey (copy)
		if MembershipChangeCountResult ~= nil then
			MembershipChangeCountResults[ConfigKey] = MembershipChangeCountResult
		end
	end, function() end), MembershipChangeCountResult == nil
end

local function settleWaiters(p1, Promise)
	p1.waiters = {}
	
	for _, waiter in p1.waiters do
		Promise:finally(waiter)
	end
end

return {
	isOutdated = function(p2): boolean
		-- upvalues: MembershipChangeCountResults (copy), DataHydrationModule (copy)
		local MembershipChangeCountResult = MembershipChangeCountResults[p2]
		
		return MembershipChangeCountResult ~= nil and MembershipChangeCountResult ~= DataHydrationModule.Group.getGroupInfoStore(false).membershipChangeCount(false)
	end,
	readMembershipChangeCount = Computed,
	fetchCounted = fetchCounted,
	fetchRefresh = function(p2)
		-- upvalues: SduiSharedUtilitiesModule (copy), fetchCounted (copy)
		local LoadTimer = SduiSharedUtilitiesModule.SduiLoadTimer.createLoadTimer(p2.surfaceKey)
		LoadTimer.start("refresh")
		local Counted, Counted2 = fetchCounted(p2, LoadTimer, true)
		
		return Counted:finally(LoadTimer.logRefreshComplete), Counted2
	end,
	answerMembershipChanges = function(Key, Callback)
		-- upvalues: Tbl1 (copy), DataHydrationModule (copy), PromiseModule (copy), SignalsModule (copy), Computed (copy), settleWaiters (copy)
		local Entry = Tbl1[Key]
		
		if not Entry then
			local config = {
				changeCount = DataHydrationModule.Group.getGroupInfoStore(false).membershipChangeCount(false),
				promise = PromiseModule.resolve(),
				refreshes = {},
				waiters = {},
				dispose = function() end
			}
			config.dispose = SignalsModule.createEffect(function(p2)
				-- upvalues: Computed (upval), config (copy), settleWaiters (upval)
				local ComputedResult = Computed(p2)
				
				if ComputedResult ~= config.changeCount then
					config.changeCount = ComputedResult
					config.promise = config.refreshes[#config.refreshes]()
					settleWaiters(config, config.promise)
					
					return
				end
			end)
			Tbl1[Key] = config
			Entry = config
		end
		table.insert(Entry.refreshes, Callback)
		
		return function()
			-- upvalues: Entry (copy), Callback (copy), Tbl1 (upval), Key (copy), settleWaiters (upval)
			local FoundIndex: number? = table.find(Entry.refreshes, Callback)
			
			if FoundIndex then
				table.remove(Entry.refreshes, FoundIndex)
			end
			if #Entry.refreshes > 0 then return end
			Entry.dispose()
			
			if Tbl1[Key] == Entry then
				Tbl1[Key] = nil
			end
			if #Entry.waiters > 0 then
				settleWaiters(Entry, Callback())
			end
		end
	end,
	waitForMembershipRefresh = function(p2, p3, Callback)
		-- upvalues: Tbl1 (copy), PromiseModule (copy)
		local Entry = Tbl1[p2]
		
		return if Entry then if p3 < Entry.changeCount then Entry.promise else PromiseModule.new(function(p4)
			-- upvalues: Entry (copy)
			table.insert(Entry.waiters, p4)
		end) else Callback()
	end,
	getRefreshCount = Signal,
	markRefreshed = function()
		-- upvalues: Signal2 (copy), Signal (copy)
		Signal2(Signal(false) + 1)
	end,
	missedRefresh = function(p2): boolean
		-- upvalues: Tbl (copy), Signal (copy)
		local Entry = Tbl[p2]
		
		return Entry ~= nil and Entry ~= Signal(false)
	end,
	countForLoad = function(Key)
		-- upvalues: Tbl (copy), SduiSharedUtilitiesModule (copy), Signal (copy)
		if Tbl[Key] == nil then
			Tbl[Key] = -1
		end
		return if SduiSharedUtilitiesModule.getSduiApiStore().isInFlight(Key) then nil else Signal(false)
	end,
	markLoaded = function(Key, p2)
		-- upvalues: Tbl (copy)
		if p2 ~= nil then
			Tbl[Key] = p2
		end
	end,
	resetForTests = function()
		-- upvalues: Tbl1 (copy), MembershipChangeCountResults (copy), Tbl (copy), Signal2 (copy)
		for _, value in Tbl1 do
			value.dispose()
		end
		table.clear(Tbl1)
		table.clear(MembershipChangeCountResults)
		table.clear(Tbl)
		Signal2(0)
	end
}