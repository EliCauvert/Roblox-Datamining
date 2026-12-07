local Players = game:GetService("Players")
local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local ChatMuteModule = require(Parent.ChatMute)
local SignalsModule = require(Parent.Signals)
local FFlagDebugExpChatTypingIndicatorShowSelfModule = require(ChatUIPrimitives.Flags.FFlagDebugExpChatTypingIndicatorShowSelf)
local ConstantsModule = require(script.Parent.Constants)
local _ = require(script.Parent.TypingTypes)
local DebugModule = require(script.Parent.Debug)
local ApplySnapshotModule = require(script.Parent.applySnapshot)
local DefaultClockModule = require(script.Parent.defaultClock)
local CreateHeldTypersModule = require(script.Parent.createHeldTypers)
local DisplayedTypersModule = require(script.Parent.displayedTypers)

local function isUserInServer(UserId): boolean
	-- upvalues: Players (copy)
	return Players:GetPlayerByUserId(UserId) ~= nil
end

local function _()
	-- upvalues: Players (copy)
	local LocalPlayer = Players.LocalPlayer
	
	return if LocalPlayer then LocalPlayer.UserId else nil
end

local _ = function(TextChannel): boolean
	return typeof(TextChannel) == "Instance" and (TextChannel:IsA("TextChannel") and TextChannel.Parent ~= nil)
end

return function(p1)
	-- upvalues: DefaultClockModule (copy), ConstantsModule (copy), Players (copy), FFlagDebugExpChatTypingIndicatorShowSelfModule (copy), SignalsModule (copy), DebugModule (copy), ChatMuteModule (copy), isUserInServer (copy), ApplySnapshotModule (copy), DisplayedTypersModule (copy), CreateHeldTypersModule (copy)
	local Clock = if p1 and p1.clock then p1.clock else DefaultClockModule
	local LeaseSeconds = if p1 and p1.leaseSeconds then p1.leaseSeconds else ConstantsModule.CLIENT_LEASE_SECONDS
	local UserId = nil
	
	if p1 and p1.localUserId then
		UserId = p1.localUserId
	else
		local LocalPlayer = Players.LocalPlayer
		UserId = if LocalPlayer then LocalPlayer.UserId else nil
	end
	local ShowSelf = if p1 and p1.showSelf ~= nil then p1.showSelf else FFlagDebugExpChatTypingIndicatorShowSelfModule
	local Signal, Signal2 = SignalsModule.createSignal({})
	local DelayResults = {}
	local Tbl = {}
	local Tbl1 = {}
	local GetIsStabilized = if p1 and p1.getIsStabilized then p1.getIsStabilized else DebugModule.getIsStabilized
	local DestroyingConnections = {}
	local NextOrder = 0
	local GetMutedUserIds = if p1 and p1.getMutedUserIds then p1.getMutedUserIds else ChatMuteModule.getMutedUserIds()
	local Signal1, Signal2_1 = SignalsModule.createSignal({})
	local DecorateDisplayedConfigResult = DebugModule.decorateDisplayedConfig({
		getTypers = Signal,
		getMutedUserIds = SignalsModule.createComputed(function(p2)
			-- upvalues: GetMutedUserIds (copy), Signal1 (copy)
			local MutedUserIds = GetMutedUserIds(p2)
			local GetFunction = Signal1(p2).get
			
			if GetFunction == nil then
				return MutedUserIds
			end
			local Copy = table.clone(MutedUserIds)
			
			for i, value in GetFunction(p2) do
				if value then
					Copy[i] = true
				end
			end
			return Copy
		end),
		isUserPresent = if p1 and p1.isUserPresent then p1.isUserPresent else isUserInServer,
		localUserId = UserId,
		showSelf = ShowSelf
	})
	
	local function _(Key, p3)
		-- upvalues: Signal (copy), Signal2 (copy)
		local Copy = table.clone(Signal(false))
		
		if p3 then
			Copy[Key] = p3
		else
			Copy[Key] = nil
		end
		Signal2(Copy)
	end
	
	local _ = function(Key)
		-- upvalues: DelayResults (copy)
		local DelayResult: () -> () = DelayResults[Key]
		
		if DelayResult then
			DelayResult()
			DelayResults[Key] = nil
		end
	end
	
	local function getDisplayedTypers(TextChannel)
		-- upvalues: Tbl (copy), DisplayedTypersModule (upval), DecorateDisplayedConfigResult (copy), DestroyingConnections (copy), Tbl1 (copy), DelayResults (copy), Signal (copy), Signal2 (copy)
		local Entry = Tbl[TextChannel]
		
		if Entry == nil then
			Entry = DisplayedTypersModule(DecorateDisplayedConfigResult, TextChannel)
			
			if typeof(TextChannel) ~= "Instance" or (not TextChannel:IsA("TextChannel") or TextChannel.Parent == nil) then
				return Entry
			end
			Tbl[TextChannel] = Entry
			DestroyingConnections[TextChannel] = TextChannel.Destroying:Connect(function()
				-- upvalues: DestroyingConnections (upval), TextChannel (copy), Tbl (upval), Tbl1 (upval), DelayResults (upval), Signal (upval), Signal2 (upval)
				DestroyingConnections[TextChannel]:Disconnect()
				DestroyingConnections[TextChannel] = nil
				Tbl[TextChannel] = nil
				local Entry = Tbl1[TextChannel]
				
				if Entry then
					Tbl1[TextChannel] = nil
					Entry.destroy()
				end
				local DelayResult: () -> () = DelayResults[TextChannel]
				
				if DelayResult then
					DelayResult()
					DelayResults[TextChannel] = nil
				end
				if Signal(false)[TextChannel] then
					local Copy = table.clone(Signal(false))
					Copy[TextChannel] = nil
					Signal2(Copy)
				end
			end)
		end
		return Entry
	end
	
	return {
		getTypers = DecorateDisplayedConfigResult.getTypers,
		applySnapshot = function(Key, p3)
			-- upvalues: DebugModule (upval), Signal (copy), ApplySnapshotModule (upval), Clock (copy), NextOrder (ref), DelayResults (copy), LeaseSeconds (copy), Signal2 (copy)
			if typeof(Key) ~= "Instance" or (not Key:IsA("TextChannel") or Key.Parent == nil) or type(p3) ~= "table" then
				DebugModule.gate("storeDropsSnapshot", {
					channel = Key,
					isLiveChannel = typeof(Key) == "Instance" and (Key:IsA("TextChannel") and Key.Parent ~= nil)
				})
				
				return
			end
			local ApplySnapshotModuleResult = ApplySnapshotModule(Signal(false)[Key], p3, Clock.now(), NextOrder)
			NextOrder = ApplySnapshotModuleResult.nextOrder
			local DelayResult: () -> () = DelayResults[Key]
			
			if DelayResult then
				DelayResult()
				DelayResults[Key] = nil
			end
			if ApplySnapshotModuleResult.typers then
				DelayResults[Key] = Clock.delay(LeaseSeconds, function()
					-- upvalues: DelayResults (upval), Key (copy), Signal (upval), Signal2 (upval)
					DelayResults[Key] = nil
					local Copy = table.clone(Signal(false))
					Copy[Key] = nil
					Signal2(Copy)
				end)
			end
			if ApplySnapshotModuleResult.changed then
				local Typers = ApplySnapshotModuleResult.typers
				local Copy = table.clone(Signal(false))
				
				if Typers then
					Copy[Key] = Typers
				else
					Copy[Key] = nil
				end
				Signal2(Copy)
			end
		end,
		displayedTypers = getDisplayedTypers,
		heldTypers = function(TextChannel)
			-- upvalues: getDisplayedTypers (copy), SignalsModule (upval), Tbl1 (copy), CreateHeldTypersModule (upval), GetIsStabilized (copy), p1 (copy), DebugModule (upval), Clock (copy)
			local DisplayedTypers = getDisplayedTypers(TextChannel)
			
			if typeof(TextChannel) ~= "Instance" or (not TextChannel:IsA("TextChannel") or TextChannel.Parent == nil) then
				return SignalsModule.createComputed(function(p3)
					-- upvalues: DisplayedTypers (copy)
					local DisplayedTypersResult = DisplayedTypers(p3)
					
					return {
						userIds = DisplayedTypersResult,
						phase = if #DisplayedTypersResult > 0 then "shown" else "hidden"
					}
				end)
			end
			local Entry = Tbl1[TextChannel]
			
			if Entry == nil then
				Entry = CreateHeldTypersModule({
					getDisplayed = DisplayedTypers,
					getIsStabilized = GetIsStabilized,
					getHoldSeconds = if p1 and p1.getHoldSeconds then p1.getHoldSeconds else DebugModule.getHoldSeconds,
					getCollapseSeconds = if p1 and p1.getCollapseSeconds then p1.getCollapseSeconds else DebugModule.getCollapseSeconds,
					getMinTransitionSeconds = if p1 and p1.getMinTransitionSeconds then p1.getMinTransitionSeconds else DebugModule.getMinTransitionSeconds,
					clock = Clock
				})
				Tbl1[TextChannel] = Entry
			end
			return Entry.getState
		end,
		releaseTyper = function(p3, p4)
			-- upvalues: DebugModule (upval), GetIsStabilized (copy), Signal (copy), Signal2 (copy), Tbl1 (copy)
			DebugModule.traceMessageInsert(p3)
			
			if not GetIsStabilized(false) then return end
			local function remove()
				-- upvalues: Signal (upval), p3 (copy), p4 (copy), Signal2 (upval)
				local SignalResultEntry = Signal(false)[p3]
				
				if p4 == nil or SignalResultEntry == nil or SignalResultEntry[p4] == nil then return end
				local Copy = table.clone(SignalResultEntry)
				Copy[p4] = nil
				local Copy1 = if next(Copy) then Copy else nil
				local Copy2 = table.clone(Signal(false))
				
				if Copy1 then
					Copy2[p3] = Copy1
				else
					Copy2[p3] = nil
				end
				Signal2(Copy2)
			end
			
			local Entry = Tbl1[p3]
			
			if Entry then
				Entry.release(p4, remove)
				
				return
			else
				remove()
			end
		end,
		localUserId = UserId,
		setMutedUserIdsSource = function(Get)
			-- upvalues: Signal2_1 (copy)
			Signal2_1({ get = Get })
		end,
		destroy = function()
			-- upvalues: Tbl1 (copy), DelayResults (copy), Tbl (copy), DestroyingConnections (copy), Signal2_1 (copy), Signal2 (copy)
			for _, value in Tbl1 do
				value.destroy()
			end
			table.clear(Tbl1)
			
			for _, delayResult in DelayResults do
				delayResult()
			end
			table.clear(DelayResults)
			table.clear(Tbl)
			
			for _, destroyingConnection in DestroyingConnections do
				destroyingConnection:Disconnect()
			end
			table.clear(DestroyingConnections)
			Signal2_1({})
			Signal2({})
		end
	}
end