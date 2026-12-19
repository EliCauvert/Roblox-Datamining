local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local SquadsConstantsModule = require(Squads.SquadsConstants)
local LogModule = require(Squads.Log)
local CreateGateModule = require(Squads.createGate)
local CreatePersistedValueModule = require(Parent.Data.createPersistedValue)
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local PollModule = require(Parent.Poller.poll)
local SubscribeModule = require(Parent.Realtime.subscribe)
local SquadsRequestsModule = require(Squads.Generated.SquadsRequests)
local SquadsErrorsModule = require(Squads.Generated.SquadsErrors)
local SignalsModule = require(Parent.Signals)
local FormatPartyModule = require(Squads.formatParty)
local LeavePartyModule = require(Squads.leaveParty)

local function _(Text: string): boolean
	return Text ~= nil and string.match(Text, "^%x%x%x%x%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%x%x%x%x%x%x%x%x$") ~= nil
end

return function(p1)
	-- upvalues: SignalsModule (copy), SquadsConstantsModule (copy), CreateGateModule (copy), SquadsRequestsModule (copy), FormatPartyModule (copy), LogModule (copy), PollModule (copy), HostFlagsModule (copy), SubscribeModule (copy), LeavePartyModule (copy), CreatePersistedValueModule (copy), SquadsErrorsModule (copy)
	local Host = p1.host
	local Party = p1.party
	local Chat = p1.chat
	local Signal, Signal2 = SignalsModule.createSignal(SquadsConstantsModule.VIEW_FLAG_NONE)
	local GateModule = CreateGateModule(Host)
	
	local function fetchActiveParty()
		-- upvalues: Party (copy), SquadsRequestsModule (upval), GateModule (copy), FormatPartyModule (upval), LogModule (upval)
		local IdentityCheckResult = Party.identityCheck()
		
		return SquadsRequestsModule.GetSquadActive():andThen(function(Result): boolean
			-- upvalues: IdentityCheckResult (copy), GateModule (upval), FormatPartyModule (upval), Party (upval)
			if not IdentityCheckResult() or not GateModule(false) then
				return true
			end
			local GroupUp = if type(Result) == "table" then Result.groupUp else nil
			local FormatPartyModuleResult = FormatPartyModule(GroupUp)
			
			if GroupUp == nil then
				Party.clearParty()
			elseif FormatPartyModuleResult ~= nil then
				Party.applyParty(FormatPartyModuleResult)
			end
			return true
		end):catch(function(Err): boolean
			-- upvalues: LogModule (upval)
			LogModule.warning(`Error fetching active squad: {tostring(if type(Err) == "table" then Err.responseCode else Err)}`)
			
			return false
		end)
	end
	
	local Computed = SignalsModule.createComputed(function(p2): boolean
		-- upvalues: GateModule (copy), Party (copy)
		return GateModule(p2) and not Party.getIsFrozen(p2)
	end)
	
	local function mount(p2)
		-- upvalues: SignalsModule (upval), Chat (copy), Party (copy), fetchActiveParty (copy), PollModule (upval), Host (copy), HostFlagsModule (upval), Signal (copy), SquadsConstantsModule (upval), SubscribeModule (upval), LogModule (upval), LeavePartyModule (upval), p1 (copy)
		local List = {}
		
		local function _(p3)
			-- upvalues: List (copy)
			table.insert(List, p3)
		end
		
		local Signal1, Signal2 = SignalsModule.createSignal(false)
		table.insert(List, (SignalsModule.createEffect(function(p3)
			-- upvalues: Chat (upval), p2 (copy), Party (upval), fetchActiveParty (upval), Signal2 (copy)
			if not Chat.getIsChatEnabled(p3) then return end
			local ReadResult: string = p2.read()
			local PartyId = Party.getPartyId(false)
			local HasMatch: boolean = ReadResult ~= nil and string.match(ReadResult, "^%x%x%x%x%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%x%x%x%x%x%x%x%x$") ~= nil
			
			if HasMatch and PartyId == nil then
				fetchActiveParty()
			elseif ReadResult ~= nil and ReadResult ~= "" and not HasMatch or PartyId ~= nil and PartyId ~= ReadResult then
				Party.clearParty()
				p2.write("")
			end
			Signal2(true)
		end)))
		table.insert(List, (SignalsModule.createEffect(function(p3)
			-- upvalues: Party (upval), Signal1 (copy), p2 (copy)
			local PartyId = Party.getPartyId(p3)
			
			if Signal1(p3) then
				p2.write(PartyId or "")
			end
		end)))
		local PollModuleResult = PollModule({
			host = Host,
			run = function()
				-- upvalues: fetchActiveParty (upval)
				fetchActiveParty()
			end,
			gate = Party.getIsInParty,
			key = Party.getPartyId,
			initialDelay = HostFlagsModule().FIntActiveSquadInitPollingDelaySeconds,
			interval = SignalsModule.createComputed(function(p3)
				-- upvalues: Signal (upval), SquadsConstantsModule (upval), HostFlagsModule (upval)
				local SignalResult: number = Signal(p3)
				
				return if bit32.band(SignalResult, SquadsConstantsModule.VIEW_FLAG_SYSTEM_MESSAGE) == 0 then if bit32.band(SignalResult, SquadsConstantsModule.VIEW_FLAG_LOBBY) == 0 then HostFlagsModule().FIntActiveSquadPollingIdleIntervalSeconds else HostFlagsModule().FIntActiveSquadPollingLobbyIntervalSeconds else HostFlagsModule().FIntActiveSquadPollingCardIntervalSeconds
			end)
		})
		table.insert(List, PollModuleResult.stop)
		local v1 = -1
		
		local _ = function(p3)
			-- upvalues: v1 (ref), fetchActiveParty (upval), PollModuleResult (copy)
			if p3 ~= nil and v1 < p3 then
				fetchActiveParty():andThen(function(Result)
					-- upvalues: v1 (upval), p3 (copy), PollModuleResult (upval)
					if Result then
						v1 = p3
						PollModuleResult.reset()
					end
				end)
			end
		end
		
		table.insert(List, (SubscribeModule(SquadsConstantsModule.COMMUNICATION_CHANNEL_NAMESPACE, {
			onEvent = function(p3)
				-- upvalues: Party (upval), SquadsConstantsModule (upval), LogModule (upval), Host (upval), v1 (ref), fetchActiveParty (upval), PollModuleResult (copy)
				if type(p3) ~= "table" then return end
				local SequenceNumber = p3.SequenceNumber
				local SequenceNumber1 = if type(SequenceNumber) == "number" then SequenceNumber else nil
				local ChannelType = p3.ChannelType
				local PartyId = Party.getPartyId(false)
				
				if ChannelType == SquadsConstantsModule.PARTY_CHANNEL_TYPE then
					LogModule.debug(`Squad RTN received. Detail: {LogModule.serialize(p3)}, CurrentSquadId: {tostring(PartyId)}, LocalUserId: {tostring(Host.identity.userId(false))}`)
					
					if PartyId == nil or PartyId ~= p3.ChannelId then
						if not Party.getIsJoining(false) then
							local UserIdResult = Host.identity.userId(false)
							local Actor = p3.Actor
							local IsIdMatch: boolean = UserIdResult ~= nil and (type(Actor) == "table" and (Actor.Type == "User" and Actor.Id == tostring(UserIdResult)))
							
							if (p3.Type == SquadsConstantsModule.DETAIL_CREATED and IsIdMatch or p3.Type == SquadsConstantsModule.DETAIL_LOCAL_USER_ADDED) and (SequenceNumber1 ~= nil and v1 < SequenceNumber1) then
								fetchActiveParty():andThen(function(Result)
									-- upvalues: v1 (upval), SequenceNumber1 (copy), PollModuleResult (upval)
									if Result then
										v1 = SequenceNumber1
										PollModuleResult.reset()
									end
								end)
								
								return
							end
						end
					elseif p3.Type == SquadsConstantsModule.DETAIL_LOCAL_USER_REMOVED or p3.Type == SquadsConstantsModule.DETAIL_DELETED then
						Party.clearParty()
						
						return
					else
						if (p3.Type == SquadsConstantsModule.DETAIL_PARTICIPANTS_ADDED or p3.Type == SquadsConstantsModule.DETAIL_PARTICIPANTS_REMOVED or p3.Type == SquadsConstantsModule.DETAIL_UPDATED or p3.Type == SquadsConstantsModule.DETAIL_PARTICIPANTS_INVITED) and (SequenceNumber1 ~= nil and v1 < SequenceNumber1) then
							fetchActiveParty():andThen(function(Result)
								-- upvalues: v1 (upval), SequenceNumber1 (copy), PollModuleResult (upval)
								if Result then
									v1 = SequenceNumber1
									PollModuleResult.reset()
								end
							end)
							
							return
						end
					end
				elseif type(ChannelType) == "string" and table.find(SquadsConstantsModule.PARENT_CHANNEL_TYPES, ChannelType) ~= nil then
					local ParentChannelId = Party.getParentChannelId(false)
					
					if ParentChannelId ~= nil and ParentChannelId == p3.ChannelId then
						LogModule.debug(`Parent squad channel RTN received. Detail: {LogModule.serialize(p3)}, CurrentParentChannelId: {ParentChannelId}`)
						
						if p3.Type == SquadsConstantsModule.DETAIL_DELETED or p3.Type == SquadsConstantsModule.DETAIL_ARCHIVED or p3.Type == SquadsConstantsModule.DETAIL_LOCAL_USER_REMOVED then
							Party.clearParty()
							
							return
						end
						if p3.Type == SquadsConstantsModule.DETAIL_PARTICIPANTS_REMOVED then
							fetchActiveParty()
						end
					end
				end
			end
		})))
		table.insert(List, (SignalsModule.createEffect(function(p3)
			-- upvalues: Chat (upval), Party (upval), LeavePartyModule (upval), p1 (upval)
			local IsChatEnabled = Chat.getIsChatEnabled(p3)
			local PartyId = Party.getPartyId(p3)
			
			if Chat.getIsRetrieved(p3) and not IsChatEnabled and PartyId ~= nil then
				LeavePartyModule({ party = Party, invite = p1.invite })
			end
		end)))
		
		return function()
			-- upvalues: List (copy)
			for i = #List, 1, -1 do
				List[i]()
			end
		end
	end
	
	return {
		start = function()
			-- upvalues: CreatePersistedValueModule (upval), Host (copy), SquadsConstantsModule (upval), SquadsErrorsModule (upval), SignalsModule (upval), GateModule (copy), Party (copy), Computed (copy), mount (copy)
			local PersistedValueModule = CreatePersistedValueModule(Host, {
				backend = "appStorage",
				format = "text",
				key = SquadsConstantsModule.ACTIVE_PARTY_STORAGE_KEY,
				onError = function(p3, p4)
					-- upvalues: SquadsErrorsModule (upval)
					if p3 == "write" then
						SquadsErrorsModule.report("storage", p4, { source = "Squads.activePartyId" })
					end
				end
			})
			local List = {}
			
			local function _(p3)
				-- upvalues: List (copy)
				table.insert(List, p3)
			end
			
			table.insert(List, (SignalsModule.createEffect(function(p3)
				-- upvalues: GateModule (upval), Party (upval)
				if not GateModule(p3) then
					Party.clearParty()
				end
			end)))
			table.insert(List, (Host.lifecycle.onExperienceJoin(function()
				-- upvalues: Party (upval)
				Party.setIsFrozen(true)
			end)))
			table.insert(List, (Host.lifecycle.onExperienceLeave(function()
				-- upvalues: Party (upval)
				Party.setIsFrozen(false)
				Party.adoptStored()
			end)))
			local Callback = nil
			table.insert(List, (SignalsModule.createEffect(function(p3)
				-- upvalues: Computed (upval), Callback (ref), mount (upval), PersistedValueModule (copy)
				local ComputedResult = Computed(p3)
				
				if ComputedResult and Callback == nil then
					Callback = mount(PersistedValueModule)
					
					return
				end
				if not ComputedResult and Callback ~= nil then
					Callback()
					Callback = nil
				end
			end)))
			table.insert(List, function()
				-- upvalues: Callback (ref)
				if Callback ~= nil then
					Callback()
					Callback = nil
				end
			end)
			table.insert(List, PersistedValueModule.dispose)
			
			return function()
				-- upvalues: List (copy)
				for i = #List, 1, -1 do
					List[i]()
				end
			end
		end,
		setViewFlags = Signal2,
		fetchActiveParty = fetchActiveParty
	}
end