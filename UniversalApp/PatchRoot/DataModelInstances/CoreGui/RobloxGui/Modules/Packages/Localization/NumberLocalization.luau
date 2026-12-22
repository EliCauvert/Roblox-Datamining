local RoundingBehaviourModule = require(script.Parent.RoundingBehaviour)
local config = {
	decimalSeparator = ".",
	groupDelimiter = ",",
	denominations = {
		{ value = 1, suffix = "" },
		{ value = 1000, suffix = "K" },
		{ value = 1000000, suffix = "M" },
		{ value = 1000000000, suffix = "B" }
	}
}
local LocalizationBuiltLocaleInfos = require(script:FindFirstAncestor("Localization").Parent.Host.HostScope).declare("Localization.builtLocaleInfos", function()
	return {}
end)
local config1 = {
	["es-es"] = function()
		return {
			decimalSeparator = ",",
			groupDelimiter = ".",
			denominations = {
				{ value = 1, suffix = "" },
				{ value = 1000, suffix = " mil" },
				{ value = 1000000, suffix = " M" }
			}
		}
	end,
	["fr-fr"] = function()
		return {
			decimalSeparator = ",",
			groupDelimiter = " ",
			denominations = {
				{ value = 1, suffix = "" },
				{ value = 1000, suffix = " k" },
				{ value = 1000000, suffix = " M" },
				{ value = 1000000000, suffix = " Md" }
			}
		}
	end,
	["de-de"] = function()
		return {
			decimalSeparator = ",",
			groupDelimiter = " ",
			denominations = {
				{ value = 1, suffix = "" },
				{ value = 1000, suffix = " Tsd." },
				{ value = 1000000, suffix = " Mio." },
				{ value = 1000000000, suffix = " Mrd." }
			}
		}
	end,
	["pt-br"] = function()
		return {
			decimalSeparator = ",",
			groupDelimiter = ".",
			denominations = {
				{ value = 1, suffix = "" },
				{ value = 1000, suffix = " mil" },
				{ value = 1000000, suffix = " mi" },
				{ value = 1000000000, suffix = " bi" }
			}
		}
	end,
	["zh-cn"] = function()
		return {
			decimalSeparator = ".",
			groupDelimiter = ",",
			denominations = {
				{ value = 1, suffix = "" },
				{ value = 1000, suffix = "千" },
				{ value = 10000, suffix = "万" },
				{ value = 100000000, suffix = "亿" }
			}
		}
	end,
	["zh-cjv"] = function()
		return {
			decimalSeparator = ".",
			groupDelimiter = ",",
			denominations = {
				{ value = 1, suffix = "" },
				{ value = 1000, suffix = "千" },
				{ value = 10000, suffix = "万" },
				{ value = 100000000, suffix = "亿" }
			}
		}
	end,
	["zh-tw"] = function()
		return {
			decimalSeparator = ".",
			groupDelimiter = ",",
			denominations = {
				{ value = 1, suffix = "" },
				{ value = 1000, suffix = "千" },
				{ value = 10000, suffix = "萬" },
				{ value = 100000000, suffix = "億" }
			}
		}
	end,
	["ko-kr"] = function()
		return {
			decimalSeparator = ".",
			groupDelimiter = ",",
			denominations = {
				{ value = 1, suffix = "" },
				{ value = 1000, suffix = "천" },
				{ value = 10000, suffix = "만" },
				{ value = 100000000, suffix = "억" }
			}
		}
	end,
	["ja-jp"] = function()
		return {
			decimalSeparator = ".",
			groupDelimiter = ",",
			denominations = {
				{ value = 1, suffix = "" },
				{ value = 1000, suffix = "千" },
				{ value = 10000, suffix = "万" },
				{ value = 100000000, suffix = "億" }
			}
		}
	end,
	["it-it"] = function()
		return {
			decimalSeparator = ",",
			groupDelimiter = " ",
			denominations = {
				{ value = 1, suffix = "" },
				{ value = 1000, suffix = " mila" },
				{ value = 1000000, suffix = " Mln" },
				{ value = 1000000000, suffix = " Mld" }
			}
		}
	end,
	["ru-ru"] = function()
		return {
			decimalSeparator = ",",
			groupDelimiter = ".",
			denominations = {
				{ value = 1, suffix = "" },
				{ value = 1000, suffix = " тыс" },
				{ value = 1000000, suffix = " млн" },
				{ value = 1000000000, suffix = " млрд" }
			}
		}
	end,
	["id-id"] = function()
		return {
			decimalSeparator = ",",
			groupDelimiter = ".",
			denominations = {
				{ value = 1, suffix = "" },
				{ value = 1000, suffix = " rb" },
				{ value = 1000000, suffix = " jt" },
				{ value = 1000000000, suffix = " M" }
			}
		}
	end,
	["vi-vn"] = function()
		return {
			decimalSeparator = ".",
			groupDelimiter = " ",
			denominations = {
				{ value = 1, suffix = "" },
				{ value = 1000, suffix = " N" },
				{ value = 1000000, suffix = " Tr" },
				{ value = 1000000000, suffix = " T" }
			}
		}
	end,
	["tr-tr"] = function()
		return {
			decimalSeparator = ",",
			groupDelimiter = ".",
			denominations = {
				{ value = 1, suffix = "" },
				{ value = 1000, suffix = " B" },
				{ value = 1000000, suffix = " Mn" },
				{ value = 1000000000, suffix = " Mr" }
			}
		}
	end,
	["en-us"] = function()
		-- upvalues: config (copy)
		return config
	end
}

local function _(p1)
	return if p1 == "en-gb" or p1 == "th-th" then "en-us" elseif p1 == "es-mx" then "es-es" else p1
end

local function freezeLocaleInfo(Tbl)
	for _, denomination in Tbl.denominations do
		if not table.isfrozen(denomination) then
			table.freeze(denomination)
		end
	end
	if not table.isfrozen(Tbl.denominations) then
		table.freeze(Tbl.denominations)
	end
	if not table.isfrozen(Tbl) then
		table.freeze(Tbl)
	end
	return Tbl
end

local _ = function(p1)
	-- upvalues: LocalizationBuiltLocaleInfos (copy), config1 (copy), freezeLocaleInfo (copy)
	local EnUs = if p1 == "en-gb" or p1 == "th-th" then "en-us" elseif p1 == "es-mx" then "es-es" else p1
	local GetResultEntry = LocalizationBuiltLocaleInfos.get()[EnUs]
	
	if GetResultEntry ~= nil then
		return GetResultEntry
	end
	local Entry = config1[EnUs]
	
	if Entry == nil then
		return nil
	else
		local FreezeLocaleInfoResult = freezeLocaleInfo(Entry())
		LocalizationBuiltLocaleInfos.get()[EnUs] = FreezeLocaleInfoResult
		
		return FreezeLocaleInfoResult
	end
end

local _ = function(Text: string): number
	return string.find(Text, "%.") or #Text + 1
end

local _ = function(Value: number)
	return if Value == 0 then 0 else -(math.floor((math.log10((math.abs(Value))))) + 1)
end

local _ = function(Value: number, p1, Truncate): number
	-- upvalues: RoundingBehaviourModule (copy)
	local v1 = 10 ^ (p1 + (if Value == 0 then 0 else -(math.floor((math.log10((math.abs(Value))))) + 1)))
	
	return (if Truncate == RoundingBehaviourModule.Truncate then math.modf(Value * v1) else math.floor(Value * v1 + 0.5)) / v1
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

local function findDenominationEntry(p1, Value: number, Truncate)
	-- upvalues: RoundingBehaviourModule (copy)
	local Denominations = p1.denominations
	local Denomination = Denominations[1]
	local Magnitude = math.abs(Value)
	local Denomination1 = nil
	
	for i = #Denominations, 2, -1 do
		Denomination1 = Denominations[i]
		
		if (if Truncate == RoundingBehaviourModule.Truncate then Denomination1.value else Denomination1.value - Denominations[i - 1].value / 2) <= Magnitude then
			Denomination = Denomination1
			
			return Denomination
		end
	end
	return Denomination
end

local _ = function(p2)
	print(string.format("Warning: Locale not found: '%s', reverting to '%s' instead.", tostring(p2), "en-us"))
end

local NumberLocalizationModule = {
	localize = function(p2, p3)
		-- upvalues: LocalizationBuiltLocaleInfos (copy), config1 (copy), freezeLocaleInfo (copy), config (copy), addGroupDelimiters (copy)
		if p2 == 0 then
			return "0"
		end
		local v1 = nil
		if p3 then
			local EnUs = if p3 == "en-gb" or p3 == "th-th" then "en-us" elseif p3 == "es-mx" then "es-es" else p3
			local GetResultEntry = LocalizationBuiltLocaleInfos.get()[EnUs]
			
			if GetResultEntry == nil then
				local Entry = config1[EnUs]
				
				if Entry == nil then
					v1 = nil
				else
					local FreezeLocaleInfoResult = freezeLocaleInfo(Entry())
					LocalizationBuiltLocaleInfos.get()[EnUs] = FreezeLocaleInfoResult
					v1 = FreezeLocaleInfoResult
				end
			else
				v1 = GetResultEntry
			end
		else
			v1 = nil
		end
		local V26 = v1 or config
		
		if not v1 then
			print(string.format("Warning: Locale not found: '%s', reverting to '%s' instead.", tostring(p3), "en-us"))
		end
		return if V26.groupDelimiter then addGroupDelimiters(tostring(p2), V26.groupDelimiter) else p2
	end,
	abbreviate = function(p2, p3, p4): string
		-- upvalues: RoundingBehaviourModule (copy), LocalizationBuiltLocaleInfos (copy), config1 (copy), freezeLocaleInfo (copy), config (copy), findDenominationEntry (copy), addGroupDelimiters (copy)
		if p2 == 0 then
			return "0"
		end
		local P13 = p4 or RoundingBehaviourModule.RoundToClosest
		local v1 = nil
		
		if p3 then
			local EnUs = if p3 == "en-gb" or p3 == "th-th" then "en-us" elseif p3 == "es-mx" then "es-es" else p3
			local GetResultEntry = LocalizationBuiltLocaleInfos.get()[EnUs]
			
			if GetResultEntry == nil then
				local Entry = config1[EnUs]
				
				if Entry == nil then
					v1 = nil
				else
					local FreezeLocaleInfoResult = freezeLocaleInfo(Entry())
					LocalizationBuiltLocaleInfos.get()[EnUs] = FreezeLocaleInfoResult
					v1 = FreezeLocaleInfoResult
				end
			else
				v1 = GetResultEntry
			end
		else
			v1 = nil
		end
		local V33 = v1 or config
		
		if not v1 then
			print(string.format("Warning: Locale not found: '%s', reverting to '%s' instead.", tostring(p3), "en-us"))
		end
		local DenominationEntry = findDenominationEntry(V33, p2, P13)
		local Suffix = DenominationEntry.suffix
		local Value = p2 / DenominationEntry.value
		local v2 = 10 ^ ((if Value == 0 then 0 else -(math.floor((math.log10((math.abs(Value))))) + 1)) + 3)
		local v3 = (if P13 == RoundingBehaviourModule.Truncate then math.modf(Value * v2) else math.floor(Value * v2 + 0.5)) / v2
		local Text = tostring(if P13 == RoundingBehaviourModule.Truncate then math.modf(v3 * 10) / 10 else math.floor(v3 * 10 + 0.5) / 10)
		local FoundAt: number = string.find(Text, "%.") or #Text + 1
		local Segment = string.sub(Text, 1, FoundAt - 1)
		local Segment1 = string.sub(Text, FoundAt + 1, #Text)
		
		if V33.groupDelimiter then
			Segment = addGroupDelimiters(Segment, V33.groupDelimiter)
		end
		return if #Segment1 > 0 then Segment .. V33.decimalSeparator .. Segment1 .. Suffix else Segment .. Suffix
	end,
	localizeDecimal = function(Value: number, p2, p3): string
		-- upvalues: LocalizationBuiltLocaleInfos (copy), config1 (copy), freezeLocaleInfo (copy), config (copy), addGroupDelimiters (copy)
		if Value == 0 then
			return "0"
		end
		local P15 = p3 or 2
		local v1 = nil
		
		if p2 then
			local EnUs = if p2 == "en-gb" or p2 == "th-th" then "en-us" elseif p2 == "es-mx" then "es-es" else p2
			local GetResultEntry = LocalizationBuiltLocaleInfos.get()[EnUs]
			
			if GetResultEntry == nil then
				local Entry = config1[EnUs]
				
				if Entry == nil then
					v1 = nil
				else
					local FreezeLocaleInfoResult = freezeLocaleInfo(Entry())
					LocalizationBuiltLocaleInfos.get()[EnUs] = FreezeLocaleInfoResult
					v1 = FreezeLocaleInfoResult
				end
			else
				v1 = GetResultEntry
			end
		else
			v1 = nil
		end
		local V48 = v1 or config
		
		if not v1 then
			print(string.format("Warning: Locale not found: '%s', reverting to '%s' instead.", tostring(p2), "en-us"))
		end
		local v2 = 10 ^ P15
		local FlooredRatio = math.floor(math.abs(Value) * v2 + 0.5) / v2
		local v3: string = if Value < 0 and FlooredRatio ~= 0 then "-" else ""
		local Formatted = string.format(string.format("%%.%df", P15), FlooredRatio)
		local FoundAt: number = string.find(Formatted, "%.") or #Formatted + 1
		local Segment = string.sub(Formatted, 1, FoundAt - 1)
		local Segment1 = string.sub(Formatted, FoundAt + 1, #Formatted)
		
		if V48.groupDelimiter then
			Segment = addGroupDelimiters(Segment, V48.groupDelimiter)
		end
		local Replaced = string.gsub(Segment1, "0+$", "")
		
		return if #Replaced > 0 then v3 .. Segment .. V48.decimalSeparator .. Replaced else v3 .. Segment
	end
}

function NumberLocalizationModule.abbreviateDecimal(p2, p3, p4): string
	-- upvalues: LocalizationBuiltLocaleInfos (copy), config1 (copy), freezeLocaleInfo (copy), config (copy), findDenominationEntry (copy), RoundingBehaviourModule (copy), NumberLocalizationModule (copy)
	local v1 = nil
	if p3 then
		local EnUs = if p3 == "en-gb" or p3 == "th-th" then "en-us" elseif p3 == "es-mx" then "es-es" else p3
		local GetResultEntry = LocalizationBuiltLocaleInfos.get()[EnUs]
		
		if GetResultEntry == nil then
			local Entry = config1[EnUs]
			
			if Entry == nil then
				v1 = nil
			else
				local FreezeLocaleInfoResult = freezeLocaleInfo(Entry())
				LocalizationBuiltLocaleInfos.get()[EnUs] = FreezeLocaleInfoResult
				v1 = FreezeLocaleInfoResult
			end
		else
			v1 = GetResultEntry
		end
	else
		v1 = nil
	end
	if not v1 then
		v1 = config
	end
	local DenominationEntry = findDenominationEntry(v1, p2, RoundingBehaviourModule.RoundToClosest)
	
	return NumberLocalizationModule.localizeDecimal(p2 / DenominationEntry.value, p3, p4) .. DenominationEntry.suffix
end

return NumberLocalizationModule