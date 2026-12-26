-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local GameJoinCard = script:FindFirstAncestor("GameJoinCard")
local ReactModule = require(GameJoinCard.Parent.React)
local PrefetchGameJoinCardMediaModule = require(GameJoinCard.prefetchGameJoinCardMedia)

return function(p1)
	-- upvalues: ReactModule (copy), PrefetchGameJoinCardMediaModule (copy)
	local UseMemoResult = ReactModule.useMemo(function(): string
		-- upvalues: p1 (copy)
		if not p1 then
			return ""
		end
		local T = {}
		local List = {}
		
		for _, Value in p1 do
			local Presence = Value.presence
			
			if Presence and Presence.userPresenceType == "InGame" then
				local Text = tostring(Presence.universeId or "")
				
				if Text ~= "" and not T[Text] then
					T[Text] = true
					table.insert(List, Text)
				end
			end
		end
		table.sort(List)
		
		return table.concat(List, ",")
	end, { p1 })
	ReactModule.useEffect(function()
		-- upvalues: UseMemoResult (copy), PrefetchGameJoinCardMediaModule (upval)
		if UseMemoResult == "" then return end
		local List = {}
		
		for _, UniverseId in string.split(UseMemoResult, ",") do
			table.insert(List, { universeId = UniverseId })
		end
		PrefetchGameJoinCardMediaModule(List)
	end, { UseMemoResult })
end