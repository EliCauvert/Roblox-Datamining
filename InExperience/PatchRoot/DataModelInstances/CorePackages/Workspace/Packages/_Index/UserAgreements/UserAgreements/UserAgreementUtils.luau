-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Logging = require(script.Parent.Parent.AppCommonLib).Logging
local Set = {
	TermsOfService = true,
	PrivacyPolicy = true,
	RiderTerms = true,
	ChildrenPrivacyPolicy = true,
	LuobuThirdPartyDataUse = true,
	TransferPersonalInformationPolicy = true,
	OptionalPersonalInformationPolicy = true,
	ThirdPartyPersonalInformationPolicy = true,
	PersonalInformationPolicy = true,
	StudioTermsForVNGSKU = true
}
setmetatable(Set, {
	__index = function(_, p1): boolean
		-- upvalues: Logging (copy)
		Logging.warn(string.format("Unknown User Agreement Type: %s", (tostring(p1))))
		
		return false
	end
})

return {
	agreementTypes = Set,
	CheckAgreementTypeExists = function(p1)
		-- upvalues: Set (copy)
		return Set[p1]
	end
}