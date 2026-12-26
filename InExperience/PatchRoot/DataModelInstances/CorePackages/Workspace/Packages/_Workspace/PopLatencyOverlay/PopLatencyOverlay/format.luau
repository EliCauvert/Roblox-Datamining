-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 24.1ms ]]

local List = {
	" ", "▁", "▂", "▃", "▄", "▅", "▆", "▇", "█"
}
local _Color3 = Color3.fromRGB(70, 180, 200)
local _Color3_1 = Color3.fromRGB(255, 255, 255)
local _Color3_2 = Color3.fromRGB(140, 140, 150)
local _Color3_3 = Color3.fromRGB(200, 200, 220)
local _Color3_4 = Color3.fromRGB(80, 220, 100)
local _Color3_5 = Color3.fromRGB(220, 200, 80)
local _Color3_6 = Color3.fromRGB(220, 80, 80)
local _Color3_7 = Color3.fromRGB(110, 110, 120)

local function rgbTag(p1): string
	return string.format("rgb(%d,%d,%d)", math.floor(p1.R * 255), math.floor(p1.G * 255), (math.floor(p1.B * 255)))
end

local function colorTag(p1, Repeated): string
	return string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(p1.R * 255), math.floor(p1.G * 255), (math.floor(p1.B * 255))), Repeated)
end

local function glyphPad(Count: number): string --[[ Line: 68 | Recovered 6 calls inlined by the compiler ]]
	return "<font transparency=\"1\">" .. string.rep("█", Count) .. "</font>"
end

local function cellPad(Count: number, p1): string --[[ Line: 75 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: _Color3_7 (copy), glyphPad (copy)
	return if p1 then glyphPad(Count) else string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(_Color3_7.R * 255), math.floor(_Color3_7.G * 255), (math.floor(_Color3_7.B * 255))), (string.rep(" ", Count)))
end

local function bar(Sort: number)
	-- upvalues: colorTag (copy), _Color3_7 (copy), _Color3_4 (copy), _Color3_5 (copy), _Color3_6 (copy)
	if Sort < 0 then
		return colorTag(_Color3_7, string.rep("░", 18))
	else
		local Largest = math.max(1, (math.min(18, (math.floor(math.min(Sort / 300, 1) * 18 + 0.5)))))
		local Color = if Sort < 0 then _Color3_7 elseif Sort < 30 then _Color3_4 elseif Sort < 80 then _Color3_5 else _Color3_6
		
		return string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(Color.R * 255), math.floor(Color.G * 255), (math.floor(Color.B * 255))), (string.rep("█", Largest))) .. string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(_Color3_7.R * 255), math.floor(_Color3_7.G * 255), (math.floor(_Color3_7.B * 255))), (string.rep("▒", 18 - Largest)))
	end
end

local function sparkline(List1, p1): string
	-- upvalues: _Color3_7 (copy), colorTag (copy), List (copy), _Color3_4 (copy), _Color3_5 (copy), _Color3_6 (copy), glyphPad (copy), cellPad (copy)
	if not List1 or #List1 == 0 then
		return cellPad(12, p1)
	end
	local A = 1
	
	for _, Value in ipairs(List1) do
		if Value >= 0 and A < Value then
			A = Value
		end
	end
	local B = 12 - #List1
	local List2 = {}
	
	if B > 0 then
		table.insert(List2, cellPad(B, p1))
	end
	for _, Value in ipairs(List1) do
		if Value < 0 then
			table.insert(List2, colorTag(_Color3_7, if p1 then "░" else "×"))
			continue
		end
		local Smallest = math.min(#List, (math.max(1, (math.floor(Value / A * (#List - 1) + 1)))))
		local Formatted = nil
		
		if Smallest == 1 and p1 then
			Formatted = glyphPad(1)
		else
			local Color = if Value < 0 then _Color3_7 elseif Value < 30 then _Color3_4 elseif Value < 80 then _Color3_5 else _Color3_6
			Formatted = string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(Color.R * 255), math.floor(Color.G * 255), (math.floor(Color.B * 255))), List[Smallest])
		end
		table.insert(List2, Formatted)
	end
	return table.concat(List2)
end

local function committedHistory(History)
	local v1: number? = nil
	
	for i = 1, #History do
		local HistoryEntry: number = History[i]
		
		if not (HistoryEntry and HistoryEntry >= 0) then
			continue
		end
		v1 = i
		break
	end
	if not v1 then
		return {}
	end
	local T = {}
	
	for i = v1, #History do
		T[#T + 1] = History[i]
	end
	return T
end

local function historyStats(List)
	local Count = 0
	local Total = 0
	local Count1 = 0
	
	for _, Value in ipairs(List) do
		if Value < 0 then
			Count += 1
		else
			Total += Value
			Count1 += 1
		end
	end
	local SquareRoot = 0
	
	if Count1 >= 2 then
		local TotalRatio = Total / Count1
		local Total1 = 0
		
		for _, Value in ipairs(List) do
			if Value >= 0 then
				Total1 += (Value - TotalRatio) * (Value - TotalRatio)
			end
		end
		SquareRoot = math.sqrt(Total1 / Count1)
	end
	return #List, Count, SquareRoot
end

local function historyMedian(Hist)
	local List = {}
	
	for _, Value in ipairs(Hist) do
		if Value >= 0 then
			List[#List + 1] = Value
		end
	end
	if #List == 0 then
		return nil
	else
		table.sort(List)
		local CountList = #List
		
		return if CountList % 2 == 1 then List[(CountList + 1) // 2] else (List[CountList // 2] + List[CountList // 2 + 1]) / 2
	end
end

local function statsCell(Hist)
	-- upvalues: historyStats (copy), colorTag (copy), _Color3_7 (copy), _Color3_4 (copy), _Color3_6 (copy), _Color3_5 (copy)
	local HistoryStatsResult, HistoryStatsResult2, HistoryStatsResult3 = historyStats(Hist)
	
	if HistoryStatsResult == 0 then
		return colorTag(_Color3_7, (string.format("%-" .. 11 .. "s", "—"):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")))
	else
		local FlooredHistoryStatsResult2 = math.floor(HistoryStatsResult2 / HistoryStatsResult * 100 + 0.5)
		
		return colorTag(HistoryStatsResult2 == 0 and _Color3_4 or (FlooredHistoryStatsResult2 >= 25 and _Color3_6 or _Color3_5), (string.format("%-" .. 11 .. "s", (string.format("%d%% ±%dms", FlooredHistoryStatsResult2, (math.floor(HistoryStatsResult3 + 0.5))))):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")))
	end
end

local function rttCell(RttMs: number)
	-- upvalues: colorTag (copy), _Color3_7 (copy), _Color3_4 (copy), _Color3_5 (copy), _Color3_6 (copy)
	if not RttMs or RttMs < 0 then
		return colorTag(_Color3_7, string.rep(" ", 7) .. "—")
	else
		return colorTag(if RttMs < 0 then _Color3_7 elseif RttMs < 30 then _Color3_4 elseif RttMs < 80 then _Color3_5 else _Color3_6, (string.format("%" .. 8 .. "s", string.format("%.1fms", RttMs)):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")))
	end
end

local function timeoutCell()
	-- upvalues: colorTag (copy), _Color3_7 (copy)
	return colorTag(_Color3_7, (string.format("%" .. 8 .. "s", "timeout"):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")))
end

local function formatInterval(A: number): string
	if not A or A <= 0 then
		return "?"
	end
	local Floored = math.floor(A / 1000 + 0.5)
	
	if Floored < 60 then
		return string.format("%ds", Floored)
	end
	local Value = Floored / 60
	
	if Value == math.floor(Value) then
		return string.format("%dm", Value)
	else
		return string.format("%.1fm", Value)
	end
end

local function formatElapsed(Value: number): string
	local Largest = math.max(0, (math.floor(Value)))
	
	return string.format("%d:%02d:%02d", math.floor(Largest / 3600), math.floor(Largest % 3600 / 60), Largest % 60)
end

local function formatIp(Text: string): string
	local List = {}
	
	for i in Text:gmatch("[^.]+") do
		table.insert(List, string.format("%3s", i))
	end
	return table.concat(List, ".")
end

local function separator(p2)
	-- upvalues: colorTag (copy), _Color3 (copy)
	return colorTag(_Color3, string.rep("─", p2 or 96))
end

local function vipCell(Text: string, Number: number, p2, p3)
	-- upvalues: formatIp (copy), colorTag (copy), _Color3_2 (copy)
	local p4 = p3 or 20
	local Text1 = ":" .. tostring(Number and Number > 0 and Number or 3478)
	local Text2 = nil
	
	if p2 then
		local PDelta = p4 - #Text1 - 2
		
		if #Text <= PDelta then
			Text2 = "[" .. Text .. "]" .. Text1
		else
			local PDeltaDelta = PDelta - 1
			local CeiledPDeltaDelta = math.ceil(PDeltaDelta / 2)
			local Segment = Text:sub(1, CeiledPDeltaDelta)
			local Segment1: string = Text:sub(#Text - (PDeltaDelta - CeiledPDeltaDelta) + 1)
			local v2 = Segment:match("^(.*:)[^:]*$")
			
			if v2 and #Segment <= #v2 * 2 then
				Segment = v2
			end
			local v3: string? = Segment1:match("^[^:]*(:.*)$")
			
			if v3 and #Segment1 <= #v3 * 2 then
				Segment1 = v3
			end
			Text2 = "[" .. Segment .. "~" .. Segment1 .. "]" .. Text1
		end
	else
		Text2 = formatIp(Text) .. Text1
	end
	return colorTag(_Color3_2, ((Text2 .. string.rep(" ", (math.max(0, p4 - (utf8.len(Text2) or #Text2))))):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")))
end

local Text = "    └ v6" .. string.rep(" ", 6)
local Text1 = "    └ v6 dbg" .. string.rep(" ", 2)

local function ipv6DeltaCell(p2, p3): string --[[ Line: 353 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: _Color3_4 (copy), _Color3_6 (copy)
	if p2 and p3 then
		local A = p2 - p3
		local _Color3_4_1 = A <= 0 and _Color3_4 or _Color3_6
		
		return "   " .. string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(_Color3_4_1.R * 255), math.floor(_Color3_4_1.G * 255), (math.floor(_Color3_4_1.B * 255))), (string.format("Δ %+.1fms", A):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")))
	else
		return ""
	end
end

local function renderIpv6Row(p2, Med, p3): string
	-- upvalues: committedHistory (copy), historyMedian (copy), rttCell (copy), _Color3_7 (copy), _Color3_2 (copy), Text1 (copy), Text (copy), statsCell (copy), vipCell (copy), bar (copy), sparkline (copy), _Color3_4 (copy), _Color3_6 (copy), ipv6DeltaCell (copy)
	local CommittedHistoryResult = committedHistory(p2.history or {})
	local IsRttMsAbove: boolean = p2.rttMs ~= nil and p2.rttMs >= 0
	local HistoryMedianResult = IsRttMsAbove and historyMedian(CommittedHistoryResult) or nil
	local v2 = nil
	
	if IsRttMsAbove then
		local Total = 0
		local Count = 0
		
		for _, Value in ipairs(CommittedHistoryResult) do
			if Value >= 0 then
				Total += Value
				Count += 1
			end
		end
		v2 = (if Count == 0 then nil else Total / Count) or nil
	else
		v2 = nil
	end
	local RttCellResult = IsRttMsAbove and rttCell(p2.rttMs) or string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(_Color3_7.R * 255), math.floor(_Color3_7.G * 255), (math.floor(_Color3_7.B * 255))), (string.format("%" .. 8 .. "s", "timeout"):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")))
	local Formatted = string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(_Color3_2.R * 255), math.floor(_Color3_2.G * 255), (math.floor(_Color3_2.B * 255))), p2.debug and Text1 or Text)
	local RttCellResult1 = rttCell(HistoryMedianResult)
	local Str = " "
	local RttCellResult2 = rttCell(v2)
	local Str1 = " "
	local Str2 = "   "
	local StatsCellResult = statsCell(CommittedHistoryResult)
	local Str3 = "   "
	local VipCellResult = vipCell(tostring(p2.ipString or "?"), tonumber(p2.port), true, p3)
	local Str4 = "   "
	local BarResult = bar(HistoryMedianResult or -1)
	local Str5 = "   "
	local SparklineResult = sparkline(CommittedHistoryResult, true)
	local Ipv6DeltaCellResult: string = ipv6DeltaCell(HistoryMedianResult, Med)
	return Formatted .. RttCellResult1 .. Str .. RttCellResult2 .. Str1 .. RttCellResult .. Str2 .. StatsCellResult .. Str3 .. VipCellResult .. Str4 .. BarResult .. Str5 .. SparklineResult .. Ipv6DeltaCellResult
end

local function renderPopRows(List, p4, Formatted, p5, p6, p7)
	-- upvalues: _Color3_1 (copy), _Color3_2 (copy), rttCell (copy), _Color3_7 (copy), statsCell (copy), formatIp (copy), bar (copy), sparkline (copy), renderIpv6Row (copy)
	local Text = tostring(p4.popCode or "?")
	local Text1 = tostring(p4.ipString or "—")
	local _Color3_1_1 = p5 and _Color3_1 or _Color3_2
	local Formatted1 = string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(_Color3_1_1.R * 255), math.floor(_Color3_1_1.G * 255), (math.floor(_Color3_1_1.B * 255))), (string.format("%-10s", Text):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")))
	local RttCellResult = rttCell(p5 and p4.__med or nil)
	local RttCellResult1 = rttCell(p5 and p4.__avg or nil)
	local RttCellResult2 = p5 and rttCell(p4.rttMs) or string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(_Color3_7.R * 255), math.floor(_Color3_7.G * 255), (math.floor(_Color3_7.B * 255))), (string.format("%" .. 8 .. "s", "timeout"):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")))
	local StatsCellResult = statsCell(p4.__hist)
	local Number: number? = tonumber(p4.port)
	local p8 = p6 or 20
	local Text2 = formatIp(Text1) .. (":" .. tostring(Number and Number > 0 and Number or 3478))
	table.insert(List, Formatted .. " " .. Formatted1 .. RttCellResult .. " " .. RttCellResult1 .. " " .. RttCellResult2 .. "   " .. StatsCellResult .. "   " .. string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(_Color3_2.R * 255), math.floor(_Color3_2.G * 255), (math.floor(_Color3_2.B * 255))), ((Text2 .. string.rep(" ", (math.max(0, p8 - (utf8.len(Text2) or #Text2))))):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"))) .. "   " .. bar(p5 and p4.__sort or -1) .. "   " .. sparkline(p4.__hist, p7))
	
	if p4.v6 then
		table.insert(List, (renderIpv6Row(p4.v6, p5 and p4.__med or nil, p6)))
	end
end

local function prepareRows(List)
	-- upvalues: committedHistory (copy), historyMedian (copy)
	local List1 = {}
	local List2 = {}
	
	for _, Value in ipairs(List) do
		Value.__hist = committedHistory(Value.history or {})
		
		if not (Value.rttMs and Value.rttMs >= 0) then
			table.insert(List2, Value)
			continue
		end
		Value.__med = historyMedian(Value.__hist)
		local Total = 0
		local Count = 0
		
		for _, Value1 in ipairs(Value.__hist) do
			if Value1 >= 0 then
				Total += Value1
				Count += 1
			end
		end
		Value.__avg = if Count == 0 then nil else Total / Count
		Value.__sort = Value.__med or Value.rttMs
		table.insert(List1, Value)
	end
	table.sort(List1, function(A, B): boolean
		return A.__sort < B.__sort
	end)
	table.sort(List2, function(A, B): boolean
		return tostring(A.popCode) < tostring(B.popCode)
	end)
	
	return List1, List2
end

local function anyIpv6Enabled(List): boolean
	for _, Value in ipairs(List) do
		if Value.ipv6Enabled then
			return true
		end
	end
	return false
end

return {
	POLL_INTERVAL_SECONDS = 1,
	HISTORY_LEN = 12,
	TEXT_SIZE = 14,
	SEP_WIDTH = 96,
	COLOR_BG = Color3.fromRGB(14, 14, 18),
	COLOR_BORDER = _Color3,
	COLOR_HEADER = _Color3_3,
	COLOR_DIM = _Color3_2,
	COLOR_CLOSE = Color3.fromRGB(220, 90, 90),
	COLOR_RED = _Color3_6,
	rttColor = function(A: number)
		-- upvalues: _Color3_7 (copy), _Color3_4 (copy), _Color3_5 (copy), _Color3_6 (copy)
		return if A < 0 then _Color3_7 elseif A < 30 then _Color3_4 elseif A < 80 then _Color3_5 else _Color3_6
	end,
	colorTag = colorTag,
	escapeRich = function(Text: string)
		return (Text:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"))
	end,
	bar = bar,
	sparkline = sparkline,
	rttCell = rttCell,
	formatIp = formatIp,
	vipCell = vipCell,
	separator = separator,
	formatInterval = formatInterval,
	formatElapsed = formatElapsed,
	committedHistory = committedHistory,
	historyStats = historyStats,
	historyMedian = historyMedian,
	historyMean = function(List)
		local Total = 0
		local Count = 0
		
		for _, Value in ipairs(List) do
			if Value >= 0 then
				Total += Value
				Count += 1
			end
		end
		return if Count == 0 then nil else Total / Count
	end,
	renderSnapshot = function(List, p4, p5, p6: number): string
		-- upvalues: prepareRows (copy), formatInterval (copy), formatElapsed (copy), _Color3_1 (copy), _Color3_2 (copy), separator (copy), colorTag (copy), _Color3_3 (copy), renderPopRows (copy), _Color3_7 (copy), _Color3_4 (copy), _Color3_6 (copy), _Color3_5 (copy), glyphPad (copy)
		local T = {}
		local T1 = {}
		
		for _, Value in ipairs(List) do
			table.insert(Value.debug and T1 or T, Value)
		end
		local PrepareRowsResult, PrepareRowsResult2 = prepareRows(T)
		local PrepareRowsResult1, PrepareRowsResult2_1 = prepareRows(T1)
		local Flag = false
		
		for _, Value1 in ipairs(List) do
			if Value1.v6 then
				Flag = true
				break
			end
		end
		local A: number = if Flag then 107 else 96
		local B = 20
		
		for _, Value2 in ipairs(List) do
			if Flag or (tonumber(Value2.port) or 0) >= 10000 then
				B = 21
				break
			end
		end
		local List1 = {}
		local C = 0
		
		for _, Value4 in ipairs(List) do
			local LastSampleEpochMs = Value4.lastSampleEpochMs or 0
			
			if C < LastSampleEpochMs then
				C = LastSampleEpochMs
			end
		end
		local Formatted: string = if C > 0 and p6 and p6 > 0 then string.format("   next %ds", (math.max(0, (math.floor((C + p6 - os.time() * 1000) / 1000 + 0.5))))) else ""
		local Formatted1 = string.format("probe #%d   every %s%s   up %s", p4, formatInterval(p6), Formatted, formatElapsed(p5))
		local Flag1 = false
		
		for _, Value5 in ipairs(List) do
			if Value5.ipv6Enabled then
				Flag1 = true
				break
			end
		end
		local EngineV6Enabled: string = if Flag1 then "[engine] [v6 enabled]" else "[engine]"
		local Count = A - #("Roblox TURN/STUN UDP Latency Monitor " .. EngineV6Enabled .. "   " .. Formatted1)
		
		if Count < 3 then
			Count = 3
		end
		table.insert(List1, string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(_Color3_1.R * 255), math.floor(_Color3_1.G * 255), (math.floor(_Color3_1.B * 255))), "Roblox TURN/STUN UDP Latency Monitor") .. " " .. string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(_Color3_2.R * 255), math.floor(_Color3_2.G * 255), (math.floor(_Color3_2.B * 255))), EngineV6Enabled) .. string.rep(" ", Count) .. string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(_Color3_2.R * 255), math.floor(_Color3_2.G * 255), (math.floor(_Color3_2.B * 255))), Formatted1))
		table.insert(List1, separator(A))
		local Text = "%" .. 8 .. "s"
		table.insert(List1, colorTag(_Color3_3, string.format("%-3s %-10s" .. Text .. " " .. Text .. " " .. Text .. "   " .. ("%-" .. 11 .. "s") .. "   " .. ("%-" .. B .. "s") .. "   ", "#", "PoP", "Med RTT", "Avg RTT", "Last RTT", "Loss/Jit", "TURN VIP"):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;") .. "Bar" .. (if Flag1 then glyphPad(15) else string.rep(" ", 15)) .. "   Trend" .. (if Flag then glyphPad(7) .. "   Δ v6" else "")))
		table.insert(List1, separator(A))
		local Count1 = 1
		
		for _, Value7 in ipairs(PrepareRowsResult) do
			renderPopRows(List1, Value7, string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(_Color3_2.R * 255), math.floor(_Color3_2.G * 255), (math.floor(_Color3_2.B * 255))), (string.format("%2d.", Count1):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"))), true, B, Flag1)
			Count1 += 1
		end
		for _, Value9 in ipairs(PrepareRowsResult2) do
			renderPopRows(List1, Value9, string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(_Color3_7.R * 255), math.floor(_Color3_7.G * 255), (math.floor(_Color3_7.B * 255))), " — "), false, B, Flag1)
		end
		if #T1 > 0 then
			table.insert(List1, colorTag(_Color3_2, (("debug — public STUN servers, not Roblox PoPs"):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"))))
			
			for _, Value10 in ipairs(PrepareRowsResult1) do
				renderPopRows(List1, Value10, string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(_Color3_2.R * 255), math.floor(_Color3_2.G * 255), (math.floor(_Color3_2.B * 255))), " · "), true, B, Flag1)
			end
			for _, Value6 in ipairs(PrepareRowsResult2_1) do
				renderPopRows(List1, Value6, string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(_Color3_7.R * 255), math.floor(_Color3_7.G * 255), (math.floor(_Color3_7.B * 255))), " — "), false, B, Flag1)
			end
		end
		table.insert(List1, separator(A))
		local D = 0
		local NewSort = 0
		local v3: string? = nil
		local v4: number? = nil
		local v5: string? = nil
		local v6: number? = nil
		
		for _, Value8 in ipairs(PrepareRowsResult) do
			D += 1
			local Sort: number = Value8.__sort
			NewSort += Sort
			
			if not v4 or Sort < v4 then
				v4 = Sort
				v3 = tostring(Value8.popCode)
			end
			if not v6 or v6 < Sort then
				v6 = Sort
				v5 = tostring(Value8.popCode)
			end
		end
		local v7 = D > 0 and NewSort / D or 0
		local CountPrepareRowsResult2 = #PrepareRowsResult2
		local List2 = {}
		
		if v3 then
			table.insert(List2, "best " .. string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(_Color3_4.R * 255), math.floor(_Color3_4.G * 255), (math.floor(_Color3_4.B * 255))), (string.format("%s %.1fms", v3, v4))))
		end
		if v5 then
			table.insert(List2, "worst " .. string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(_Color3_6.R * 255), math.floor(_Color3_6.G * 255), (math.floor(_Color3_6.B * 255))), (string.format("%s %.1fms", v5, v6))))
		end
		if D > 0 then
			table.insert(List2, "avg " .. string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(_Color3_5.R * 255), math.floor(_Color3_5.G * 255), (math.floor(_Color3_5.B * 255))), (string.format("%.1fms", v7))))
		end
		table.insert(List2, string.format("%d ok   ", D) .. string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(_Color3_7.R * 255), math.floor(_Color3_7.G * 255), (math.floor(_Color3_7.B * 255))), (string.format("%d timeout", CountPrepareRowsResult2))))
		local Count2 = 0
		local Count3 = 0
		
		for _, Value3 in ipairs(T) do
			if Value3.v6 and not Value3.v6.debug then
				Count2 += 1
				
				if Value3.v6.rttMs and Value3.v6.rttMs >= 0 then
					Count3 += 1
				end
			end
		end
		if Count2 > 0 then
			local _Color3_4_1 = Count3 > 0 and _Color3_4 or _Color3_6
			table.insert(List2, "v6 " .. string.format("<font color=\"%s\">%s</font>", string.format("rgb(%d,%d,%d)", math.floor(_Color3_4_1.R * 255), math.floor(_Color3_4_1.G * 255), (math.floor(_Color3_4_1.B * 255))), (string.format("%d/%d ok", Count3, Count2))))
		end
		table.insert(List1, (table.concat(List2, "   │   ")))
		
		return table.concat(List1, "\n")
	end
}