-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.4ms ]]

local AppStorageService = game:GetService("AppStorageService")
local HttpService = game:GetService("HttpService")
local Parent = script:FindFirstAncestor("PlayWithRewardComponent").Parent
local SharedFlagsModule = require(Parent.SharedFlags)
local TModule = require(Parent.t)
local FFlagPlayWithRewardCoachmarkOverlayFix = SharedFlagsModule.FFlagPlayWithRewardCoachmarkOverlayFix
local PlayWithRewardCoachmarkWindowResets = game:DefineFastFlag("PlayWithRewardCoachmarkWindowResets", false)
local PlayWithRewardCoachmarkMaxImpressions = game:DefineFastInt("PlayWithRewardCoachmarkMaxImpressions", 3)
local PlayWithRewardCoachmarkMaxImpressions2 = game:DefineFastInt("PlayWithRewardCoachmarkMaxImpressions2", 3)
local PlayWithRewardCoachmarkStorageKeyEngineFeature = game:GetEngineFeature("PlayWithRewardCoachmarkStorageKey")
local ScaledPlayWithRewardCoachmarkWindowDays = game:DefineFastInt("PlayWithRewardCoachmarkWindowDays", 30) * 86400
local InterfaceResult = TModule.interface({
	windowStartTime = TModule.number,
	impressionCount = TModule.number,
	isDismissed = TModule.boolean
})

local function getDefaultState()
	return {
		windowStartTime = 0,
		impressionCount = 0,
		isDismissed = false
	}
end

local function parseState(p1) --[[ Line: 57 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: InterfaceResult (copy)
	return if InterfaceResult(p1) then p1 else {
		windowStartTime = 0,
		impressionCount = 0,
		isDismissed = false
	}
end

local function readStateLookup()
	-- upvalues: PlayWithRewardCoachmarkStorageKeyEngineFeature (copy), AppStorageService (copy), HttpService (copy)
	if not PlayWithRewardCoachmarkStorageKeyEngineFeature then
		return nil
	end
	local Success, Result = pcall(function()
		-- upvalues: AppStorageService (upval)
		return AppStorageService:GetItem("PlayWithRewardCoachmark")
	end)
	
	if not Success or type(Result) ~= "string" then
		return nil
	elseif Result == "" then
		return {}
	else
		local Success1, Result1 = pcall(function()
			-- upvalues: HttpService (upval), Result (copy)
			return HttpService:JSONDecode(Result)
		end)
		
		return if Success1 and type(Result1) == "table" then Result1 else {}
	end
end

local function writeStateLookup(Input)
	-- upvalues: HttpService (copy), AppStorageService (copy)
	local Success, Result = pcall(function()
		-- upvalues: HttpService (upval), Input (copy)
		return HttpService:JSONEncode(Input)
	end)
	
	return if Success and type(Result) == "string" then pcall(function()
		-- upvalues: AppStorageService (upval), Result (copy)
		AppStorageService:SetItem("PlayWithRewardCoachmark", Result)
		AppStorageService:Flush()
	end) else false
end

local function mutateStateLookup(p1, Callback)
	-- upvalues: readStateLookup (copy), InterfaceResult (copy), writeStateLookup (copy), parseState (copy)
	local StateLookup = readStateLookup()
	
	if StateLookup == nil then
		return false
	end
	local Text = tostring(p1)
	local State = StateLookup[Text]
	local CallbackResult = Callback(parseState(State))
	
	if CallbackResult == nil then
		return false
	else
		StateLookup[Text] = CallbackResult
		
		return (writeStateLookup(StateLookup))
	end
end

local function hasWindowExpired(p1, Timestamp): boolean --[[ Line: 126 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: ScaledPlayWithRewardCoachmarkWindowDays (copy)
	return p1.windowStartTime > 0 and ScaledPlayWithRewardCoachmarkWindowDays <= Timestamp - p1.windowStartTime
end

return {
	consumeImpressionIfEligible = function(p1)
		-- upvalues: FFlagPlayWithRewardCoachmarkOverlayFix (copy), PlayWithRewardCoachmarkMaxImpressions2 (copy), PlayWithRewardCoachmarkMaxImpressions (copy), PlayWithRewardCoachmarkStorageKeyEngineFeature (copy), ScaledPlayWithRewardCoachmarkWindowDays (copy), PlayWithRewardCoachmarkWindowResets (copy), readStateLookup (copy), InterfaceResult (copy), writeStateLookup (copy), parseState (copy), hasWindowExpired (copy)
		local PlayWithRewardCoachmarkMaxImpressions1 = if FFlagPlayWithRewardCoachmarkOverlayFix then PlayWithRewardCoachmarkMaxImpressions2 else PlayWithRewardCoachmarkMaxImpressions
		
		if not PlayWithRewardCoachmarkStorageKeyEngineFeature or PlayWithRewardCoachmarkMaxImpressions1 <= 0 or ScaledPlayWithRewardCoachmarkWindowDays <= 0 then
			return false
		end
		local Timestamp = os.time()
		local Data = {
			impressionCount = 1,
			isDismissed = false,
			windowStartTime = Timestamp
		}
		
		local function v31(DefaultState) --[[ Line: 148 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: Data (copy), Timestamp (copy), ScaledPlayWithRewardCoachmarkWindowDays (upval), PlayWithRewardCoachmarkWindowResets (upval), PlayWithRewardCoachmarkMaxImpressions1 (copy), hasWindowExpired (upval)
			if DefaultState.windowStartTime == 0 then
				return Data
			elseif hasWindowExpired(DefaultState, Timestamp) then
				return if PlayWithRewardCoachmarkWindowResets then Data else nil
			elseif DefaultState.isDismissed or PlayWithRewardCoachmarkMaxImpressions1 <= DefaultState.impressionCount then
				return nil
			else
				DefaultState.impressionCount += 1
				
				return DefaultState
			end
		end
		
		local StateLookup = readStateLookup()
		
		if StateLookup == nil then
			return false
		end
		local Text = tostring(p1)
		local State = StateLookup[Text]
		local ParseStateResult = parseState(State)
		local v1 = v31(ParseStateResult)
		if v1 == nil then
			return false
		else
			StateLookup[Text] = v1
			
			return (writeStateLookup(StateLookup))
		end
	end,
	dismissCurrentWindow = function(p1)
		-- upvalues: readStateLookup (copy), InterfaceResult (copy), writeStateLookup (copy), parseState (copy)
		local function v37(DefaultState) --[[ Line: 167 | Recovered 1 call inlined by the compiler ]]
			if DefaultState.windowStartTime == 0 or DefaultState.isDismissed then
				return nil
			else
				DefaultState.isDismissed = true
				
				return DefaultState
			end
		end
		
		local StateLookup = readStateLookup()
		
		if StateLookup == nil then return end
		local Text = tostring(p1)
		local State = StateLookup[Text]
		local ParseStateResult = parseState(State)
		local v1 = v37(ParseStateResult)
		if v1 ~= nil then
			StateLookup[Text] = v1
			local _ = writeStateLookup(StateLookup)
		end
	end
}