-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.2ms ]]

local Parent = script.Parent
local _ = require(Parent.LinkingProtocolTypes)
local AttributionTelemetryModule = require(Parent.AttributionTelemetry)
local GetFFlagAdConsentSkipOptOutAuthPublishModule = require(Parent.Flags.getFFlagAdConsentSkipOptOutAuthPublish)
local Set = {
	AT = true,
	BE = true,
	BG = true,
	CY = true,
	CZ = true,
	DE = true,
	DK = true,
	EE = true,
	ES = true,
	FI = true,
	FR = true,
	GR = true,
	HR = true,
	HU = true,
	IE = true,
	IT = true,
	LT = true,
	LU = true,
	LV = true,
	MT = true,
	NL = true,
	PL = true,
	PT = true,
	RO = true,
	SE = true,
	SI = true,
	SK = true,
	IS = true,
	LI = true,
	NO = true,
	GB = true,
	CH = true
}

local function isSubjectToGdpr(Text: string): boolean --[[ Line: 87 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: Set (copy)
	return Text == nil or (string.match(Text, "^%a%a$") == nil or Set[string.upper(Text)] == true)
end

local function toDmaConsent(Consented, Str: string)
	-- upvalues: Set (copy), isSubjectToGdpr (copy)
	return {
		isSubjectToGdpr = isSubjectToGdpr(Str),
		consented = Consented
	}
end

local Module = {
	computeDecision = function(Consented, Str: string)
		-- upvalues: Set (copy), isSubjectToGdpr (copy)
		return if Consented == nil then { applySharingFilter = true, dmaConsent = nil } else {
			applySharingFilter = not Consented,
			dmaConsent = {
				isSubjectToGdpr = isSubjectToGdpr(Str),
				consented = Consented
			}
		}
	end
}

local function shouldPublish(p1, Enabled): boolean
	-- upvalues: GetFFlagAdConsentSkipOptOutAuthPublishModule (copy)
	return not GetFFlagAdConsentSkipOptOutAuthPublishModule() or p1 ~= "Auth" or Enabled ~= false
end

local function isAwaitingConsent(p1): boolean
	return p1 == nil
end

function Module.resolveAndPublish(p1, p2, Enabled, p3)
	-- upvalues: GetFFlagAdConsentSkipOptOutAuthPublishModule (copy), Module (copy), AttributionTelemetryModule (copy)
	if GetFFlagAdConsentSkipOptOutAuthPublishModule() and p2 == "Auth" and Enabled == false then return end
	if Enabled ~= nil then
		local Decision = Module.computeDecision(Enabled, p3)
		p1:adConsentResolved(Decision)
		AttributionTelemetryModule.logDecisionPublished(p2, Decision.applySharingFilter)
	end
end

return Module