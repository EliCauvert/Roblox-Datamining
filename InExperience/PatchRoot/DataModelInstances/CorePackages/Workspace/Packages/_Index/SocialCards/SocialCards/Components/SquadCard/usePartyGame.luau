local Parent = script:FindFirstAncestor("SocialCards").Parent
local DataHydrationModule = require(Parent.DataHydration)
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local CanPartyShowGameModule = require(script.Parent.canPartyShowGame)
local IsSamePartyGameModule = require(script.Parent.isSamePartyGame)
local ResolvePartyGameModule = require(script.Parent.resolvePartyGame)
local ClearIntervalFunction = LuauPolyfillModule.clearInterval
local SetIntervalFunction = LuauPolyfillModule.setInterval
local ScaledLargest = math.max(game:DefineFastInt("PartyGameCardPresencePollInterval", 60), 1) * 1000

return function(Tbl, p1, p2)
	-- upvalues: CanPartyShowGameModule (copy), ReactModule (copy), SignalsModule (copy), ResolvePartyGameModule (copy), DataHydrationModule (copy), IsSamePartyGameModule (copy), SetIntervalFunction (copy), ScaledLargest (copy), ClearIntervalFunction (copy), SignalsReactModule (copy)
	local CanPartyShowGameModule1 = CanPartyShowGameModule(Tbl, p1)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: Tbl (copy), CanPartyShowGameModule1 (copy), SignalsModule (upval), ResolvePartyGameModule (upval), p2 (copy), DataHydrationModule (upval), IsSamePartyGameModule (upval)
		local Copy = table.clone(Tbl)
		
		if not CanPartyShowGameModule1 then
			return SignalsModule.createComputed(function(_)
				-- upvalues: ResolvePartyGameModule (upval), Copy (copy), p2 (upval)
				return ResolvePartyGameModule(Copy, {}, false, p2)
			end)
		end
		local GetResult = DataHydrationModule.Presence.PresenceStore.get()
		local PresenceByUserIds = {}
		
		for _, value in Copy do
			PresenceByUserIds[tostring(value)] = GetResult.GetPresenceByUserId((tostring(value)))
		end
		return SignalsModule.createComputed(function(p3)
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
		end, IsSamePartyGameModule)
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
	
	return SignalsReactModule.useSignalState(UseMemoResult)
end