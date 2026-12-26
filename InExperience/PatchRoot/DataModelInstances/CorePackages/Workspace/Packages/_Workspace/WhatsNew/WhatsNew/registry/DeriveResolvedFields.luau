-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.3ms ]]

local WhatsNew = script:FindFirstAncestor("WhatsNew")
local EnumsModule = require(WhatsNew.Enums)
local _ = require(WhatsNew.Types)

local function clientGatesPass(Onboarding, p1) --[[ Line: 11 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: EnumsModule (copy)
	return Onboarding ~= EnumsModule.TourType.Onboarding or p1.onboardingEligible
end

local function isNonEmptyString(Title): boolean --[[ Line: 18 | Recovered 2 calls inlined by the compiler ]]
	return Title ~= nil and Title ~= ""
end

local function isoDateToUnix(DisabledTime) --[[ Line: 22 | Recovered 2 calls inlined by the compiler ]]
	local _DateTime = DateTime.fromIsoDate(DisabledTime)
	
	return _DateTime and _DateTime.UnixTimestamp or nil
end

local Module = {
	isEntryInScopeSubtree = function(p1, ScopeId, p2): boolean
		local ScopeId1 = p1.scopeId
		while ScopeId1 ~= nil do
			if ScopeId1 == ScopeId then
				return true
			end
			local v1 = p2[ScopeId1]
			
			if v1 == nil then
				return false
			end
			ScopeId1 = v1.parentScopeId
		end
		return false
	end,
	isEntryExpired = function(p3, Onboarding, p4): boolean
		-- upvalues: EnumsModule (copy), isoDateToUnix (copy)
		local IsoDateToUnixResult = nil
		if p3.publishedTime == nil then
			IsoDateToUnixResult = nil
		else
			IsoDateToUnixResult = isoDateToUnix(p3.publishedTime)
		end
		if IsoDateToUnixResult ~= nil and p4.currentTime < IsoDateToUnixResult then
			return true
		end
		if Onboarding == EnumsModule.TourType.Onboarding then
			return false
		end
		if p3.disabledTime ~= nil then
			local IsoDateToUnixResult1 = isoDateToUnix(p3.disabledTime)
			
			if IsoDateToUnixResult1 ~= nil and IsoDateToUnixResult1 <= p4.currentTime then
				return true
			end
		end
		return false
	end
}

function Module.deriveEntryDisplay(p3, p4, p5)
	-- upvalues: Module (copy), EnumsModule (copy), clientGatesPass (copy)
	local IsEntryExpired = Module.isEntryExpired(p3, p4, p5)
	local StorageEntry = p5.storage[p3.id]
	local Seen = if StorageEntry then StorageEntry.seen else nil
	local ClientGatesPassResult = clientGatesPass(p4, p5)
	
	return {
		id = p3.id,
		scopeId = p3.scopeId,
		title = p3.title,
		text = p3.text,
		icon = p3.icon,
		enabled = p3.enabled,
		publishedTime = p3.publishedTime,
		disabledTime = p3.disabledTime,
		expired = IsEntryExpired,
		seen = Seen,
		optOutCount = if StorageEntry then StorageEntry.optOutCount else 0,
		adopted = if StorageEntry then StorageEntry.adopted else false,
		toShow = p3.enabled and (not IsEntryExpired and (Seen == nil and ClientGatesPassResult))
	}
end

function Module.getLabels(p3, Onboarding)
	-- upvalues: EnumsModule (copy)
	return if Onboarding == EnumsModule.TourType.Onboarding then {
		title = p3.onboardingTitle or "",
		text = p3.onboardingText or ""
	} else {
		title = p3.updatesTitle or "",
		text = p3.updatesText or ""
	}
end

function Module.hasLabels(p3): boolean
	-- upvalues: isNonEmptyString (copy)
	local Title = p3.title
	local IsNonEmptyString: boolean = isNonEmptyString(Title)
	
	if not IsNonEmptyString then
		local Text = p3.text
		IsNonEmptyString = isNonEmptyString(Text)
	end
	return IsNonEmptyString
end

function Module.countScopeSteps(p3): number
	local NewStepCount = 0
	
	for _, TourTip in p3.tourTips do
		NewStepCount += TourTip.stepCount
	end
	return NewStepCount
end

return Module