-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Set = {
	UserAgreement = true,
	AgreementConsents = true,
	PinEntry = true,
	VerificationMethodSelection = true,
	OdpAgeEstimation = true,
	OdpGovernmentId = true,
	SessionPolling = true,
	Redirect = true
}
local Set1 = { NeedToReverify = true, ReverificationNotice = true }

return function(p1, p2): boolean
	-- upvalues: Set (copy), Set1 (copy)
	return if Set[p1] then true else p1 == "TextScreen" and p2 ~= nil and Set1[p2] == true
end