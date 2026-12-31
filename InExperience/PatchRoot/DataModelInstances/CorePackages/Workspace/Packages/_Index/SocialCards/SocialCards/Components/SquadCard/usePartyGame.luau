local Parent = script:FindFirstAncestor("SocialCards").Parent
local DataHydrationModule = require(Parent.DataHydration)
local PartyStatesInChatModule = require(Parent.Squads.PartyStatesInChat)
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local CanPartyShowGameModule = require(script.Parent.canPartyShowGame)
local IsSamePartyGameModule = require(script.Parent.isSamePartyGame)
local ResolvePartyGameModule = require(script.Parent.resolvePartyGame)
local ClearIntervalFunction = LuauPolyfillModule.clearInterval
local SetIntervalFunction = LuauPolyfillModule.setInterval
local DataStatus = DataHydrationModule.DataStatus
local ScaledLargest = math.max(game:DefineFastInt("PartyGameCardPresencePollInterval", 60), 1) * 1000

return function(Tbl, p1, p2)
	-- upvalues: CanPartyShowGameModule (copy), ReactModule (copy), SignalsModule (copy), ResolvePartyGameModule (copy), DataHydrationModule (copy), IsSamePartyGameModule (copy), DataStatus (copy), SetIntervalFunction (copy), ScaledLargest (copy), ClearIntervalFunction (copy), PartyStatesInChatModule (copy), SignalsReactModule (copy)
	local CanPartyShowGameModule1 = CanPartyShowGameModule(Tbl, p1)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: Tbl (copy), CanPartyShowGameModule1 (copy), SignalsModule (upval), ResolvePartyGameModule (upval), p2 (copy), DataHydrationModule (upval), IsSamePartyGameModule (upval), DataStatus (upval)
		local Copy = table.clone(Tbl)
		
		if not CanPartyShowGameModule1 then
			return {
				getPartyGame = SignalsModule.createComputed(function(_)
					-- upvalues: ResolvePartyGameModule (upval), Copy (copy), p2 (upval)
					return ResolvePartyGameModule(Copy, {}, false, p2)
				end),
				getIsPresenceSettled = SignalsModule.createComputed(function(_): boolean
					return true
				end)
			}
		end
		local GetResult = DataHydrationModule.Presence.PresenceStore.get()
		local PresenceByUserIds = {}
		
		for _, value in Copy do
			PresenceByUserIds[tostring(value)] = GetResult.GetPresenceByUserId((tostring(value)))
		end
		return {
			getPartyGame = SignalsModule.createComputed(function(p3)
				-- upvalues: PresenceByUserIds (copy), ResolvePartyGameModule (upval), Copy (copy), p2 (upval)
				local t = {}
				
				for i, presenceByUserId in PresenceByUserIds do
					local DataResult = presenceByUserId.data(p3)
					
					if DataResult ~= nil then
						t[i] = {
							userPresenceType = DataResult.userPresenceType,
							universeId = DataResult.universeId,
							lastLocation = DataResult.lastLocation
						}
					end
				end
				return ResolvePartyGameModule(Copy, t, true, p2)
			end, IsSamePartyGameModule),
			getIsPresenceSettled = SignalsModule.createComputed(function(p4): boolean
				-- upvalues: PresenceByUserIds (copy), DataStatus (upval)
				for _, presenceByUserId in PresenceByUserIds do
					if presenceByUserId.data(p4) == nil and presenceByUserId.status(p4) == DataStatus.NotReady then
						return false
					end
				end
				return true
			end)
		}
	end, { table.concat(Tbl, ","), CanPartyShowGameModule1, p2 })
	ReactModule.useEffect(function()
		-- upvalues: CanPartyShowGameModule1 (copy), DataHydrationModule (upval), Tbl (copy), SetIntervalFunction (upval), ScaledLargest (upval), ClearIntervalFunction (upval)
		local v1 = nil
		
		if CanPartyShowGameModule1 then
			local GetResult = DataHydrationModule.Presence.PresenceStore.get()
			local Copy = table.clone(Tbl)
			
			local function refreshPresence()
				-- upvalues: Copy (copy), GetResult (copy)
				for _, value in Copy do
					GetResult.RefreshPresenceByUserId((tostring(value)))
				end
			end
			
			for _, value in Copy do
				GetResult.RefreshPresenceByUserId((tostring(value)))
			end
			v1 = SetIntervalFunction(refreshPresence, ScaledLargest)
		end
		return function()
			-- upvalues: v1 (ref), ClearIntervalFunction (upval)
			if v1 then
				ClearIntervalFunction(v1)
			end
		end
	end, { table.concat(Tbl, ","), CanPartyShowGameModule1 })
	
	return SignalsReactModule.useSignalState(UseMemoResult.getPartyGame), not PartyStatesInChatModule.FFlagPartyStatesInChatIxpEnabled or SignalsReactModule.useSignalState(UseMemoResult.getIsPresenceSettled)
end