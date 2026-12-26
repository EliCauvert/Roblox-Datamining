-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.2ms ]]

local Parent = script:FindFirstAncestor("Groups").Parent
local DataHydrationModule = require(Parent.DataHydration)
local PromiseModule = require(Parent.Promise)
local SduiSharedUtilitiesModule = require(Parent.SduiSharedUtilities)
local SignalsModule = require(Parent.Signals)
local FetchGroupSduiPageModule = require(script.Parent.fetchGroupSduiPage)
local _ = require(script.Parent.getGroupSduiPageConfig)
local _ = require(script.Parent.Types)
local MembershipChangeCountResults = {}
local Tbl = {}
local Signal, Signal2 = SignalsModule.createSignal(0)
local Tbl1 = {}
local Computed = SignalsModule.createComputed(function(p1)
	-- upvalues: DataHydrationModule (copy)
	return DataHydrationModule.Group.getGroupInfoStore(p1).membershipChangeCount(p1)
end)
local Tbl2 = {}

local function readCount()
	-- upvalues: DataHydrationModule (copy)
	return DataHydrationModule.Group.getGroupInfoStore(false).membershipChangeCount(false)
end

local function fetchCounted(p1, LoadTimer, p2, p3, Callback)
	-- upvalues: SduiSharedUtilitiesModule (copy), DataHydrationModule (copy), FetchGroupSduiPageModule (copy), MembershipChangeCountResults (copy), Tbl (copy)
	local ConfigKey = p1.configKey
	local MembershipChangeCountResult = if SduiSharedUtilitiesModule.getSduiApiStore().isInFlight(ConfigKey) then nil else DataHydrationModule.Group.getGroupInfoStore(false).membershipChangeCount(false)
	local CallbackResult = if MembershipChangeCountResult == nil or not Callback then nil else Callback(false)
	
	return FetchGroupSduiPageModule(p1, LoadTimer, p2, p3):andThen(function()
		-- upvalues: MembershipChangeCountResult (copy), MembershipChangeCountResults (upval), ConfigKey (copy), CallbackResult (copy), Tbl (upval)
		if MembershipChangeCountResult ~= nil then
			MembershipChangeCountResults[ConfigKey] = MembershipChangeCountResult
		end
		if CallbackResult ~= nil then
			Tbl[ConfigKey] = CallbackResult
		end
	end, function() end), MembershipChangeCountResult == nil
end

local function settleWaiters(p1, Promise)
	local Waiters = p1.waiters
	p1.waiters = {}
	
	for _, Waiter in Waiters do
		Promise:finally(Waiter)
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
	fetchRefresh = function(p2, p3)
		-- upvalues: SduiSharedUtilitiesModule (copy), fetchCounted (copy)
		local LoadTimer = SduiSharedUtilitiesModule.SduiLoadTimer.createLoadTimer(p2.surfaceKey)
		LoadTimer.start("refresh")
		local Counted, Counted2 = fetchCounted(p2, LoadTimer, true, nil, p3)
		
		return Counted:finally(LoadTimer.logRefreshComplete), Counted2
	end,
	missedWebViewReturn = function(p2, p3): boolean
		-- upvalues: Tbl (copy)
		local Entry = Tbl[p2]
		
		return Entry ~= nil and Entry ~= p3
	end,
	answerMembershipChanges = function(Key, Callback)
		-- upvalues: Tbl2 (copy), DataHydrationModule (copy), PromiseModule (copy), SignalsModule (copy), Computed (copy), settleWaiters (copy)
		local Entry = Tbl2[Key]
		
		if not Entry then
			local Data = {
				changeCount = DataHydrationModule.Group.getGroupInfoStore(false).membershipChangeCount(false),
				promise = PromiseModule.resolve(),
				refreshes = {},
				waiters = {},
				dispose = function() end
			}
			Data.dispose = SignalsModule.createEffect(function(p2)
				-- upvalues: Computed (upval), Data (copy), settleWaiters (upval)
				local ComputedResult = Computed(p2)
				
				if ComputedResult ~= Data.changeCount then
					Data.changeCount = ComputedResult
					Data.promise = Data.refreshes[#Data.refreshes]()
					settleWaiters(Data, Data.promise)
				end
			end)
			Tbl2[Key] = Data
			Entry = Data
		end
		local Entry1 = Entry
		table.insert(Entry1.refreshes, Callback)
		
		return function()
			-- upvalues: Entry1 (copy), Callback (copy), Tbl2 (upval), Key (copy), settleWaiters (upval)
			local FoundIndex: number? = table.find(Entry1.refreshes, Callback)
			
			if FoundIndex then
				table.remove(Entry1.refreshes, FoundIndex)
			end
			if #Entry1.refreshes > 0 then return end
			Entry1.dispose()
			
			if Tbl2[Key] == Entry1 then
				Tbl2[Key] = nil
			end
			if #Entry1.waiters > 0 then
				settleWaiters(Entry1, Callback())
			end
		end
	end,
	waitForMembershipRefresh = function(p2, p3, Callback)
		-- upvalues: Tbl2 (copy), PromiseModule (copy)
		local Entry = Tbl2[p2]
		
		if not Entry then
			return Callback()
		elseif p3 < Entry.changeCount then
			return Entry.promise
		else
			return PromiseModule.new(function(p4)
				-- upvalues: Entry (copy)
				table.insert(Entry.waiters, p4)
			end)
		end
	end,
	getRefreshCount = Signal,
	markRefreshed = function()
		-- upvalues: Signal2 (copy), Signal (copy)
		Signal2(Signal(false) + 1)
	end,
	missedRefresh = function(p2): boolean
		-- upvalues: Tbl1 (copy), Signal (copy)
		local Entry = Tbl1[p2]
		
		return Entry ~= nil and Entry ~= Signal(false)
	end,
	countForLoad = function(Key)
		-- upvalues: Tbl1 (copy), SduiSharedUtilitiesModule (copy), Signal (copy)
		if Tbl1[Key] == nil then
			Tbl1[Key] = -1
		end
		return if SduiSharedUtilitiesModule.getSduiApiStore().isInFlight(Key) then nil else Signal(false)
	end,
	markLoaded = function(Key, p2)
		-- upvalues: Tbl1 (copy)
		if p2 ~= nil then
			Tbl1[Key] = p2
		end
	end,
	resetForTests = function()
		-- upvalues: Tbl2 (copy), MembershipChangeCountResults (copy), Tbl (copy), Tbl1 (copy), Signal2 (copy)
		for _, Value in Tbl2 do
			Value.dispose()
		end
		table.clear(Tbl2)
		table.clear(MembershipChangeCountResults)
		table.clear(Tbl)
		table.clear(Tbl1)
		Signal2(0)
	end
}