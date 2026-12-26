-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.7ms ]]

local RoundingBehaviourModule = require(script.Parent.RoundingBehaviour)
local LoggerModule = require(script.Parent.Logger)
game:DefineFastFlag("AllowNumberLocalizationSigFigParam", false)
local Map = {
	["en-us"] = {
		decimalSeparator = ".",
		groupDelimiter = ",",
		{ 1, "" },
		{ 1000, "K" },
		{ 1000000, "M" },
		{ 1000000000, "B" }
	},
	["es-es"] = {
		decimalSeparator = ",",
		groupDelimiter = ".",
		{ 1, "" },
		{ 1000, " mil" },
		{ 1000000, " M" }
	},
	["fr-fr"] = {
		decimalSeparator = ",",
		groupDelimiter = " ",
		{ 1, "" },
		{ 1000, " k" },
		{ 1000000, " M" },
		{ 1000000000, " Md" }
	},
	["de-de"] = {
		decimalSeparator = ",",
		groupDelimiter = " ",
		{ 1, "" },
		{ 1000, " Tsd." },
		{ 1000000, " Mio." },
		{ 1000000000, " Mrd." }
	},
	["pt-br"] = {
		decimalSeparator = ",",
		groupDelimiter = ".",
		{ 1, "" },
		{ 1000, " mil" },
		{ 1000000, " mi" },
		{ 1000000000, " bi" }
	},
	["zh-cn"] = {
		decimalSeparator = ".",
		groupDelimiter = ",",
		{ 1, "" },
		{ 1000, "千" },
		{ 10000, "万" },
		{ 100000000, "亿" }
	},
	["zh-cjv"] = {
		decimalSeparator = ".",
		groupDelimiter = ",",
		{ 1, "" },
		{ 1000, "千" },
		{ 10000, "万" },
		{ 100000000, "亿" }
	},
	["zh-tw"] = {
		decimalSeparator = ".",
		groupDelimiter = ",",
		{ 1, "" },
		{ 1000, "千" },
		{ 10000, "萬" },
		{ 100000000, "億" }
	},
	["ko-kr"] = {
		decimalSeparator = ".",
		groupDelimiter = ",",
		{ 1, "" },
		{ 1000, "천" },
		{ 10000, "만" },
		{ 100000000, "억" }
	},
	["ja-jp"] = {
		decimalSeparator = ".",
		groupDelimiter = ",",
		{ 1, "" },
		{ 1000, "千" },
		{ 10000, "万" },
		{ 100000000, "億" }
	},
	["it-it"] = {
		decimalSeparator = ",",
		groupDelimiter = " ",
		{ 1, "" },
		{ 1000, " mila" },
		{ 1000000, " Mln" },
		{ 1000000000, " Mld" }
	},
	["ru-ru"] = {
		decimalSeparator = ",",
		groupDelimiter = ".",
		{ 1, "" },
		{ 1000, " тыс" },
		{ 1000000, " млн" },
		{ 1000000000, " млрд" }
	},
	["id-id"] = {
		decimalSeparator = ",",
		groupDelimiter = ".",
		{ 1, "" },
		{ 1000, " rb" },
		{ 1000000, " jt" },
		{ 1000000000, " M" }
	},
	["vi-vn"] = {
		decimalSeparator = ".",
		groupDelimiter = " ",
		{ 1, "" },
		{ 1000, " N" },
		{ 1000000, " Tr" },
		{ 1000000000, " T" }
	},
	["tr-tr"] = {
		decimalSeparator = ",",
		groupDelimiter = ".",
		{ 1, "" },
		{ 1000, " B" },
		{ 1000000, " Mn" },
		{ 1000000000, " Mr" }
	}
}
Map["en-gb"] = Map["en-us"]
Map["es-mx"] = Map["es-es"]
Map["th-th"] = Map["en-us"]

local function findDecimalPointIndex(Text: string): number --[[ Line: 172 | Recovered 2 calls inlined by the compiler ]]
	return string.find(Text, "%.") or #Text + 1
end

local function findDecimalOffset(Value: number) --[[ Line: 177 | Recovered 2 calls inlined by the compiler ]]
	return if Value == 0 then 0 else -(math.floor((math.log10((math.abs(Value))))) + 1)
end

local function roundToSignificantDigits(A: number, B, RoundToClosest): number --[[ Line: 186 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: RoundingBehaviourModule (copy), findDecimalOffset (copy)
	local C = 10 ^ (B + findDecimalOffset(A))
	
	return (if RoundToClosest == RoundingBehaviourModule.Truncate then math.modf(A * C) else math.floor(A * C + 0.5)) / C
end

local function addGroupDelimiters(Segment, GroupDelimiter): string
	local Text: string = Segment
	local Formatted = string.format("%%1%s%%2", GroupDelimiter)
	repeat
		local Replaced2
		Text, Replaced2 = string.gsub(Text, "^(-?%d+)(%d%d%d)", Formatted)
	until Replaced2 == 0
	return Text
end

local function findDenominationEntry(Entry, Value: number, RoundToClosest)
	-- upvalues: RoundingBehaviourModule (copy)
	local Entry1 = Entry[1]
	local Magnitude = math.abs(Value)
	local Entry2 = nil
	
	for i = #Entry, 2, -1 do
		Entry2 = Entry[i]
		
		if (if RoundToClosest == RoundingBehaviourModule.Truncate then Entry2[1] else Entry2[1] - Entry[i - 1][1] / 2) <= Magnitude then
			Entry1 = Entry2
			
			return Entry1
		end
	end
	return Entry1
end

local Module = {
	localize = function(p1, p2)
		-- upvalues: Map (copy), LoggerModule (copy), addGroupDelimiters (copy)
		if p1 == 0 then
			return "0"
		end
		local Entry = Map[p2]
		
		if not Entry then
			Entry = Map["en-us"]
			LoggerModule:warning(string.format("Warning: Locale not found: '%s', reverting to '%s' instead.", tostring(p2), "en-us"))
		end
		return if Entry.groupDelimiter then addGroupDelimiters(p1, Entry.groupDelimiter) else p1
	end,
	abbreviate = function(p1, p2, Truncate, p3: number): string
		-- upvalues: RoundingBehaviourModule (copy), Map (copy), LoggerModule (copy), findDenominationEntry (copy), addGroupDelimiters (copy), findDecimalOffset (copy), findDecimalPointIndex (copy), roundToSignificantDigits (copy)
		if p1 == 0 then
			return "0"
		end
		if Truncate == nil then
			Truncate = RoundingBehaviourModule.RoundToClosest
		end
		if game:GetFastFlag("AllowNumberLocalizationSigFigParam") then
			if p3 == nil then
				p3 = 3
			end
		else
			p3 = 3
		end
		local Entry = Map[p2]
		
		if not Entry then
			Entry = Map["en-us"]
			LoggerModule:warning(string.format("Warning: Locale not found: '%s', reverting to '%s' instead.", tostring(p2), "en-us"))
		end
		local DenominationEntry = findDenominationEntry(Entry, p1, Truncate)
		local DenominationEntry1 = DenominationEntry[2]
		local A = p1 / DenominationEntry[1]
		local RoundToSignificantDigitsResult: number = roundToSignificantDigits(A, p3, Truncate)
		local Text = tostring(if Truncate == RoundingBehaviourModule.Truncate then math.modf(RoundToSignificantDigitsResult * 10) / 10 else math.floor(RoundToSignificantDigitsResult * 10 + 0.5) / 10)
		local DecimalPointIndex: number = findDecimalPointIndex(Text)
		local Segment = string.sub(Text, 1, DecimalPointIndex - 1)
		local Segment1 = string.sub(Text, DecimalPointIndex + 1, #Text)
		
		if Entry.groupDelimiter then
			Segment = addGroupDelimiters(Segment, Entry.groupDelimiter)
		end
		return if #Segment1 > 0 then Segment .. Entry.decimalSeparator .. Segment1 .. DenominationEntry1 else Segment .. DenominationEntry1
	end,
	localizeDecimal = function(Value: number, p1, p2: number): string
		-- upvalues: Map (copy), LoggerModule (copy), addGroupDelimiters (copy), findDecimalPointIndex (copy)
		if Value == 0 then
			return "0"
		end
		if p2 == nil then
			p2 = 2
		end
		local Entry = Map[p1]
		
		if not Entry then
			Entry = Map["en-us"]
			LoggerModule:warning(string.format("Warning: Locale not found: '%s', reverting to '%s' instead.", tostring(p1), "en-us"))
		end
		local A = 10 ^ p2
		local FlooredRatio = math.floor(math.abs(Value) * A + 0.5) / A
		local Str: string = if Value < 0 and FlooredRatio ~= 0 then "-" else ""
		local Formatted = string.format(string.format("%%.%df", p2), FlooredRatio)
		local DecimalPointIndex: number = findDecimalPointIndex(Formatted)
		local Segment = string.sub(Formatted, 1, DecimalPointIndex - 1)
		local Segment1 = string.sub(Formatted, DecimalPointIndex + 1, #Formatted)
		
		if Entry.groupDelimiter then
			Segment = addGroupDelimiters(Segment, Entry.groupDelimiter)
		end
		local Replaced = string.gsub(Segment1, "0+$", "")
		
		return if #Replaced > 0 then Str .. Segment .. Entry.decimalSeparator .. Replaced else Str .. Segment
	end
}

function Module.abbreviateDecimal(p1, p2, p3): string
	-- upvalues: Map (copy), findDenominationEntry (copy), RoundingBehaviourModule (copy), Module (copy)
	local DenominationEntry = findDenominationEntry(Map[p2] or Map["en-us"], p1, RoundingBehaviourModule.RoundToClosest)
	
	return Module.localizeDecimal(p1 / DenominationEntry[1], p2, p3) .. DenominationEntry[2]
end

Module.logger = LoggerModule

return Module