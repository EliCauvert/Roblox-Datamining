-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local Config = {
	AMS = "Amsterdam",
	ATL = "Atlanta",
	BOM = "Mumbai",
	CDG = "Paris",
	DFW = "Dallas",
	FRA = "Frankfurt",
	GRU = "São Paulo",
	HKG = "Hong Kong",
	IAD = "Washington, DC",
	ICN = "Seoul",
	LAX = "Los Angeles",
	LHR = "London",
	NRT = "Tokyo",
	ORD = "Chicago",
	SEA = "Seattle",
	SFO = "San Francisco",
	SIN = "Singapore",
	SJC = "San Jose",
	SYD = "Sydney"
}

local function isReachablePing(A: number): boolean
	return type(A) == "number" and A >= 0 and A < math.huge
end

return {
	buildRoster = function(List, PopCode)
		local T = {}
		local List1 = {}
		
		for _, Value in ipairs(List) do
			local PopCode1 = Value.popCode
			
			if type(PopCode1) == "string" and PopCode1 ~= "" then
				local Entry = T[PopCode1]
				local Entry1 = Entry or { popCode = PopCode1 }
				
				if not Entry then
					T[PopCode1] = Entry1
					table.insert(List1, Entry1)
				end
				local RttMs: number = Value.rttMs
				
				if type(RttMs) == "number" and (RttMs >= 0 and RttMs < math.huge) and (Entry1.rttMs == nil or RttMs < Entry1.rttMs) then
					Entry1.rttMs = RttMs
				end
			end
		end
		if PopCode ~= "" and T[PopCode] == nil then
			table.insert(List1, { popCode = PopCode })
		end
		table.sort(List1, function(A, B): boolean
			return if A.rttMs == nil or B.rttMs == nil then A.rttMs ~= nil or B.rttMs == nil and A.popCode < B.popCode elseif A.rttMs == B.rttMs then A.popCode < B.popCode else A.rttMs < B.rttMs
		end)
		
		return List1
	end,
	getDisplayCode = function(Text: string): string
		return string.upper(Text)
	end,
	getLocationName = function(Text: string)
		-- upvalues: Config (copy)
		local Uppered = string.upper(Text)
		local Match: string? = string.match(Uppered, "^([A-Z][A-Z][A-Z])%d*$")
		
		return Match and Config[Match] or Uppered
	end,
	formatPing = function(A: number): string
		return if A == nil or not (type(A) == "number" and (A >= 0 and A < math.huge)) then "Ping unavailable" else string.format("%.0f ms", (math.floor(A + 0.5)))
	end,
	getVisibleRoster = function(Tbl, PopCode, p1)
		if p1 then
			return table.clone(Tbl)
		end
		local List = {}
		
		for i, Value in ipairs(Tbl) do
			if i <= 5 or Value.popCode == PopCode then
				table.insert(List, Value)
			end
		end
		return List
	end
}