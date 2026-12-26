-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local SignalsModule = require(AvatarExperienceCommon.Parent.Signals)
local ConstantsModule = require(AvatarExperienceCommon.Constants)
local SafeAppStorageServiceModule = require(AvatarExperienceCommon.Lib.SafeAppStorageService)
local AXTooltipAllowedTooltips = game:DefineFastString("AXTooltipAllowedTooltips", "")
local AXTooltipUseMemStorage = game:DefineFastFlag("AXTooltipUseMemStorage", false)
local AXTooltipMaxNumberOfTimesSeen = game:DefineFastInt("AXTooltipMaxNumberOfTimesSeen", 2)

local function deserializeSeenTooltips(Text: string)
	local T = {}
	
	for _, Value in Text:split(",") do
		T[Value] = if T[Value] then T[Value] + 1 else 1
	end
	return T
end

local function serializeSeenTooltips(AXTooltipMaxNumberOfTimesSeens): string
	-- upvalues: AXTooltipMaxNumberOfTimesSeen (copy)
	local List = {}
	
	for i, AXTooltipMaxNumberOfTimesSeen1 in AXTooltipMaxNumberOfTimesSeens do
		for _ = 1, math.min(AXTooltipMaxNumberOfTimesSeen, AXTooltipMaxNumberOfTimesSeen1) do
			table.insert(List, i)
		end
	end
	return table.concat(List, ",")
end

return function()
	-- upvalues: AXTooltipAllowedTooltips (copy), SafeAppStorageServiceModule (copy), ConstantsModule (copy), AXTooltipUseMemStorage (copy), deserializeSeenTooltips (copy), AXTooltipMaxNumberOfTimesSeen (copy), serializeSeenTooltips (copy), SignalsModule (copy)
	local v1 = AXTooltipAllowedTooltips:split(",")
	local DeserializeSeenTooltipsResult = deserializeSeenTooltips((SafeAppStorageServiceModule.getItem(ConstantsModule.AX_TOOLTIP_STORAGE_KEY, AXTooltipUseMemStorage)))
	local T = {}
	local T1 = {}
	
	for _, Value in v1 do
		local DeserializeSeenTooltipsResultEntry = DeserializeSeenTooltipsResult[Value] or 0
		
		if DeserializeSeenTooltipsResultEntry < AXTooltipMaxNumberOfTimesSeen then
			T[Value] = true
		end
		T1[Value] = DeserializeSeenTooltipsResultEntry
	end
	SafeAppStorageServiceModule.setItem(ConstantsModule.AX_TOOLTIP_STORAGE_KEY, serializeSeenTooltips(T1), AXTooltipUseMemStorage)
	SafeAppStorageServiceModule.flush()
	local Signal, Signal2 = SignalsModule.createSignal(T)
	local Signal1, Signal2_1 = SignalsModule.createSignal(T1)
	local T2 = {}
	
	return {
		getIsTooltipAllowedToBeShown = function(Key)
			-- upvalues: T2 (copy), SignalsModule (upval), Signal (copy)
			if T2[Key] == nil then
				T2[Key] = SignalsModule.createComputed(function(p1): boolean
					-- upvalues: Signal (upval), Key (copy)
					return Signal(p1)[Key] == true
				end)
			end
			return T2[Key]
		end,
		dismissTooltip = function(Key, p1)
			-- upvalues: Signal (copy), Signal2 (copy), Signal1 (copy), AXTooltipMaxNumberOfTimesSeen (upval), SafeAppStorageServiceModule (upval), ConstantsModule (upval), serializeSeenTooltips (upval), AXTooltipUseMemStorage (upval), Signal2_1 (copy)
			local Copy = table.clone(Signal(false))
			
			if Copy[Key] ~= true then return end
			Copy[Key] = false
			Signal2(Copy)
			local SignalResult = Signal1(false)
			local SignalResultEntry = SignalResult[Key] or 0
			
			if not p1 or AXTooltipMaxNumberOfTimesSeen <= SignalResultEntry then
				SignalResult[Key] = AXTooltipMaxNumberOfTimesSeen
			else
				SignalResult[Key] = SignalResultEntry + 1
			end
			SafeAppStorageServiceModule.setItem(ConstantsModule.AX_TOOLTIP_STORAGE_KEY, serializeSeenTooltips(SignalResult), AXTooltipUseMemStorage)
			SafeAppStorageServiceModule.flush()
			Signal2_1(SignalResult)
		end
	}
end