-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 13.7ms ]]

local FormatModule = require(script.Parent.format)

local function regionOf(Text: string): string
	return string.upper((string.sub(Text, 1, 3)))
end

local function median(p1)
	-- upvalues: FormatModule (copy)
	return FormatModule.historyMedian(p1)
end

local function pooledHistory(List)
	-- upvalues: FormatModule (copy)
	local Largest = 0
	
	for _, Value in List do
		Largest = math.max(Largest, #Value)
	end
	local Buffer = table.create(Largest, -1)
	
	for i = 0, Largest - 1 do
		local List1 = {}
		
		for _, Value1 in List do
			local A: number = Value1[#Value1 - i]
			
			if A ~= nil and A >= 0 then
				table.insert(List1, A)
			end
		end
		Buffer[Largest - i] = FormatModule.historyMedian(List1) or -1
	end
	return Buffer
end

local function statsByRegion(List)
	-- upvalues: FormatModule (copy), pooledHistory (copy)
	local T = {}
	local T1 = {}
	
	for _, Value in List do
		if typeof(Value.popCode) == "string" then
			local Uppered = string.upper((string.sub(Value.popCode, 1, 3)))
			T[Uppered] = T[Uppered] or {}
			T1[Uppered] = T1[Uppered] or {}
			local CommittedHistoryResult = FormatModule.committedHistory(Value.history or {})
			local Flag = false
			
			for _, Value1 in CommittedHistoryResult do
				if Value1 >= 0 then
					table.insert(T[Uppered], Value1)
					Flag = true
				end
			end
			if not Flag and typeof(Value.rttMs) == "number" and Value.rttMs >= 0 then
				table.insert(T[Uppered], Value.rttMs)
			end
			if #CommittedHistoryResult > 0 then
				table.insert(T1[Uppered], CommittedHistoryResult)
			end
		end
	end
	local T2 = {}
	
	for i, Value in T do
		local HistoryMedianResult = FormatModule.historyMedian(Value)
		
		if HistoryMedianResult then
			local _, _, HistoryStatsResult3 = FormatModule.historyStats(Value)
			T2[i] = {
				medianMs = HistoryMedianResult,
				jitterMs = if #Value >= 2 then HistoryStatsResult3 else nil,
				history = pooledHistory(T1[i])
			}
		end
	end
	return T2
end

local function msText(A: number)
	-- upvalues: FormatModule (copy)
	if A == nil or A < 0 then
		return FormatModule.colorTag(FormatModule.COLOR_RED, "—")
	else
		return FormatModule.colorTag(FormatModule.rttColor(A), string.format("%.0f ms", A))
	end
end

local function jitterText(JitterMs) --[[ Line: 172 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: FormatModule (copy)
	return if JitterMs then FormatModule.colorTag(FormatModule.COLOR_DIM, string.format(" ±%.0f ms jitter", JitterMs)) else ""
end

local function alternatives(List, Uppered)
	local List1 = {}
	
	for Region, Value in List do
		if Region ~= Uppered then
			table.insert(List1, {
				region = Region,
				medianMs = Value.medianMs,
				jitterMs = Value.jitterMs
			})
		end
	end
	table.sort(List1, function(A, B): boolean
		return A.medianMs < B.medianMs
	end)
	while #List1 > 3 do
		table.remove(List1)
	end
	return List1
end

local function dim(PoPRegionsProbeOnly)
	-- upvalues: FormatModule (copy)
	return FormatModule.colorTag(FormatModule.COLOR_DIM, PoPRegionsProbeOnly)
end

local Repeated = string.rep(" ", 24)

local function deltaText(DataMs, MedianMs) --[[ Line: 235 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: FormatModule (copy)
	return if DataMs and MedianMs then FormatModule.colorTag(FormatModule.COLOR_DIM, string.format("%+.0f ms", DataMs - MedianMs)) else nil
end

local Config = { Server = "Server", Automatic = "Client (Automatic)" }

local function addPingLines(List, p1): boolean
	-- upvalues: FormatModule (copy), Repeated (copy)
	local HasClientMs: boolean = p1.lastMs ~= nil and (p1.serverMs ~= nil and p1.clientMs ~= nil)
	local DataMs: number = p1.dataMs
	table.insert(List, "  Data Ping (RCC)       " .. (if DataMs == nil or DataMs < 0 then FormatModule.colorTag(FormatModule.COLOR_RED, "—") else FormatModule.colorTag(FormatModule.rttColor(DataMs), string.format("%.0f ms", DataMs))))
	
	if HasClientMs then
		local LastMs: number = p1.lastMs
		table.insert(List, "  Last ping             " .. (if LastMs == nil or LastMs < 0 then FormatModule.colorTag(FormatModule.COLOR_RED, "—") else FormatModule.colorTag(FormatModule.rttColor(LastMs), string.format("%.0f ms", LastMs))))
		local ServerMs: number = p1.serverMs
		table.insert(List, "    server              " .. (if ServerMs == nil or ServerMs < 0 then FormatModule.colorTag(FormatModule.COLOR_RED, "—") else FormatModule.colorTag(FormatModule.rttColor(ServerMs), string.format("%.0f ms", ServerMs))))
		local ClientMs: number = p1.clientMs
		table.insert(List, "    client              " .. (if ClientMs == nil or ClientMs < 0 then FormatModule.colorTag(FormatModule.COLOR_RED, "—") else FormatModule.colorTag(FormatModule.rttColor(ClientMs), string.format("%.0f ms", ClientMs))))
		local SplitRakMs: number = p1.splitRakMs
		table.insert(List, "    network (RakNet)    " .. (if SplitRakMs == nil or SplitRakMs < 0 then FormatModule.colorTag(FormatModule.COLOR_RED, "—") else FormatModule.colorTag(FormatModule.rttColor(SplitRakMs), string.format("%.0f ms", SplitRakMs))))
		local LastMsDelta = if p1.lastMs and p1.serverMs and p1.clientMs and p1.splitRakMs then p1.lastMs - (p1.serverMs + p1.clientMs + p1.splitRakMs) else nil
		
		if LastMsDelta and LastMsDelta < -10 then
			table.insert(List, "    unaccounted         " .. FormatModule.colorTag(FormatModule.COLOR_DIM, "stages out of sync"))
		elseif LastMsDelta and LastMsDelta > 10 then
			table.insert(List, "    unaccounted         " .. FormatModule.colorTag(FormatModule.COLOR_DIM, (string.format("+%.0f ms", LastMsDelta))))
		end
	end
	if p1.fps and p1.fps > 0 then
		table.insert(List, "  Client frame rate     " .. string.format("%.0f fps", p1.fps) .. FormatModule.colorTag(FormatModule.COLOR_DIM, (string.format(" · %.1f ms/frame", 1000 / p1.fps))))
		
		if p1.worstFrameMs then
			local Formatted = string.format("worst frame %.0f ms", p1.worstFrameMs)
			table.insert(List, Repeated .. (if p1.worstFrameMs >= 100 then FormatModule.colorTag(FormatModule.COLOR_RED, Formatted) else FormatModule.colorTag(FormatModule.COLOR_DIM, Formatted)))
		end
	end
	return HasClientMs
end

local function addProbeLines(List, p1, p2)
	-- upvalues: FormatModule (copy), Repeated (copy), jitterText (copy)
	local MedianMs = if p2 then p2.medianMs else nil
	local JitterMs = if p2 then p2.jitterMs else nil
	table.insert(List, "  PoP probe             " .. (if MedianMs == nil or MedianMs < 0 then FormatModule.colorTag(FormatModule.COLOR_RED, "—") else FormatModule.colorTag(FormatModule.rttColor(MedianMs), string.format("%.0f ms", MedianMs))) .. jitterText(JitterMs))
	
	if p2 and #p2.history > 0 then
		table.insert(List, Repeated .. FormatModule.sparkline(p2.history))
	end
	if p1.probeIntervalMs and p1.probeIntervalMs > 0 then
		local ProbeTargets = p1.probeTargets or {}
		table.insert(List, string.format("  Probe rate            %.0f/s", 1000 / p1.probeIntervalMs) .. FormatModule.colorTag(FormatModule.COLOR_DIM, (string.format(" · every %.0f ms · %d PoP%s", p1.probeIntervalMs, #ProbeTargets, if #ProbeTargets == 1 then "" else "s"))))
	end
	if p1.probeDown then
		table.insert(List, "  Probe loss (1 s)      " .. FormatModule.colorTag(FormatModule.COLOR_DIM, "no replies · probe server may be draining"))
		
		return
	end
	if p1.probeLoss then
		local Formatted = string.format("%.0f %%", p1.probeLoss * 100)
		local ProbeSilentPops = p1.probeSilentPops
		local ColorTagResult = if p1.probeLoss > 0 then FormatModule.colorTag(FormatModule.COLOR_RED, Formatted) else Formatted
		local Text: string = if ProbeSilentPops and #ProbeSilentPops > 0 then " · " .. FormatModule.escapeRich(table.concat(ProbeSilentPops, ", ")) .. " not answering" else " · your link to the edge"
		table.insert(List, "  Probe loss (1 s)      " .. ColorTagResult .. FormatModule.colorTag(FormatModule.COLOR_DIM, Text))
	end
end

local function addPeerLines(List, p1)
	-- upvalues: FormatModule (copy)
	if p1.peerStatsInvalid then
		table.insert(List, "  RakNet peer stats     " .. FormatModule.colorTag(FormatModule.COLOR_DIM, "unavailable"))
	end
	if p1.loss then
		local Formatted = string.format("%.1f %%", p1.loss * 100)
		table.insert(List, "  Packet loss           " .. (if p1.loss >= 0.01 then FormatModule.colorTag(FormatModule.COLOR_RED, Formatted) else Formatted))
	end
	if p1.resendMsgs then
		table.insert(List, string.format("  Resend queue          %d %s%s", p1.resendMsgs, if p1.resendMsgs == 1 then "msg" else "msgs", if p1.resendBytes then FormatModule.colorTag(FormatModule.COLOR_DIM, (string.format(" · %.1f KB", p1.resendBytes / 1024))) else ""))
	end
	if p1.sendKbps or p1.receiveKbps then
		table.insert(List, string.format("  Bandwidth             ↑ %.0f kB/s · ↓ %.0f kB/s", p1.sendKbps or 0, p1.receiveKbps or 0))
	end
	if p1.congested ~= nil then
		table.insert(List, "  Congestion limited    " .. (if p1.congested then FormatModule.colorTag(FormatModule.COLOR_RED, "<b>YES</b>") else "no"))
	end
end

local function locationText(p1, Uppered)
	-- upvalues: FormatModule (copy)
	if p1 == nil then
		return "Connecting…"
	elseif p1.localServer == true then
		return "LOCAL RCC" .. FormatModule.colorTag(FormatModule.COLOR_DIM, " · this machine, region not applicable")
	elseif Uppered then
		return FormatModule.escapeRich(if p1.popCode then string.upper(p1.popCode) else Uppered)
	else
		return FormatModule.escapeRich(string.format("unknown location (DC %s)", (tostring(p1.dataCenterId or "?"))))
	end
end

return {
	render = function(p1, p2, p3, p4): string
		-- upvalues: statsByRegion (copy), dim (copy), locationText (copy), FormatModule (copy), Config (copy), addPingLines (copy), addProbeLines (copy), addPeerLines (copy), alternatives (copy), jitterText (copy), deltaText (copy)
		local StatsByRegionResult = statsByRegion(p2)
		local Uppered = if p1 == nil or p1.localServer then nil elseif p1.popCode then string.upper((string.sub(p1.popCode, 1, 3))) else nil
		local StatsByRegionResultEntry = if Uppered then StatsByRegionResult[Uppered] else nil
		local IsLocalServer: boolean = p1 ~= nil and p1.localServer == true
		local List = {}
		table.insert(List, dim("CONNECTED TO"))
		table.insert(List, "<b>" .. locationText(p1, Uppered) .. "</b>")
		
		if p1 and p1.udmuxEndpoint then
			table.insert(List, "  Edge (UDMUX)          " .. FormatModule.colorTag(FormatModule.COLOR_DIM, (FormatModule.escapeRich(p1.udmuxEndpoint))))
		end
		if p1 and p1.rccEndpoint then
			table.insert(List, "  RCC                   " .. FormatModule.colorTag(FormatModule.COLOR_DIM, (FormatModule.escapeRich(p1.rccEndpoint))))
		end
		if p1 and p1.ipVersion then
			table.insert(List, "  IP version            IPv" .. tostring(p1.ipVersion))
		end
		if p4 then
			table.insert(List, "  Authority             " .. FormatModule.escapeRich(Config[p4] or p4))
		end
		local AddPingLinesResult = addPingLines(List, p3)
		table.insert(List, "")
		table.insert(List, dim("CONNECTION"))
		local RakMs: number = p3.rakMs
		table.insert(List, "  RakPing               " .. (if RakMs == nil or RakMs < 0 then FormatModule.colorTag(FormatModule.COLOR_RED, "—") else FormatModule.colorTag(FormatModule.rttColor(RakMs), string.format("%.0f ms", RakMs))))
		
		if not IsLocalServer then
			addProbeLines(List, p3, StatsByRegionResultEntry)
		end
		if not AddPingLinesResult then
			local DataMs = p3.dataMs
			local RakMs1 = p3.rakMs
			local DeltaTextResult = deltaText(DataMs, RakMs1)
			
			if DeltaTextResult then
				table.insert(List, "  Replication overhead  " .. DeltaTextResult)
			end
		end
		local v1 = nil
		if IsLocalServer then
			v1 = nil
		else
			local RakMs2 = p3.rakMs
			local MedianMs = if StatsByRegionResultEntry then StatsByRegionResultEntry.medianMs else nil
			v1 = deltaText(RakMs2, MedianMs)
		end
		if v1 then
			table.insert(List, "  RakPing vs probe      " .. v1)
		end
		addPeerLines(List, p3)
		local AlternativesResult = alternatives(StatsByRegionResult, Uppered)
		
		if #AlternativesResult > 0 then
			table.insert(List, "")
			table.insert(List, dim(if IsLocalServer then "PoP REGIONS · probe only" else "OTHER REGIONS · probe only"))
			
			for _, Value in AlternativesResult do
				local MedianMs: number = Value.medianMs
				local JitterMs = Value.jitterMs
				table.insert(List, string.format("  %-20s  %s%s", FormatModule.escapeRich(Value.region), if MedianMs == nil or MedianMs < 0 then FormatModule.colorTag(FormatModule.COLOR_RED, "—") else FormatModule.colorTag(FormatModule.rttColor(MedianMs), string.format("%.0f ms", MedianMs)), jitterText(JitterMs)))
			end
		end
		return table.concat(List, "\n")
	end,
	peerStatsPlausible = function(A: number, B: number): boolean
		return not (A and (A < 0 or A > 1)) and not (B and (B < 0 or B > 1000000))
	end,
	statsByRegion = statsByRegion,
	currentRegion = function(p5)
		-- upvalues: regionOf (copy)
		if p5 == nil or p5.localServer then
			return nil
		elseif p5.popCode then
			return regionOf(p5.popCode)
		else
			return nil
		end
	end,
	recentProbe = function(List, Uppered, p5)
		-- upvalues: FormatModule (copy)
		local Total = 0
		local Total1 = 0
		local Count = 0
		local List1 = {}
		local SilentPops = {}
		
		for _, Value in List do
			if typeof(Value.popCode) == "string" and string.upper((string.sub(Value.popCode, 1, 3))) == Uppered then
				Count += 1
				local CommittedHistoryResult = FormatModule.committedHistory(Value.history or {})
				local List2 = {}
				
				for i = math.max(1, #CommittedHistoryResult - p5 + 1), #CommittedHistoryResult do
					table.insert(List2, CommittedHistoryResult[i])
				end
				local List3 = {}
				
				for _, Value1 in List2 do
					if Value1 >= 0 then
						table.insert(List3, Value1)
					end
				end
				if p5 <= #List2 and #List3 == 0 then
					table.insert(SilentPops, Value.popCode)
				else
					Total += #List2
					Total1 += #List2 - #List3
					
					for _, Value2 in List3 do
						table.insert(List1, Value2)
					end
				end
			end
		end
		return {
			loss = if Total > 0 then Total1 / Total else nil,
			medianMs = FormatModule.historyMedian(List1),
			silentPops = SilentPops,
			allSilent = Count > 0 and #SilentPops == Count
		}
	end
}