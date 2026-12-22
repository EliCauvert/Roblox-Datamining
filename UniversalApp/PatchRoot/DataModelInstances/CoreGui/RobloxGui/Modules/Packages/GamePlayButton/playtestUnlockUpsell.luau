local config = {
	ContextualPlayabilityUnverifiedSeventeenPlusUser = true,
	ContextualPlayabilityAgeCheckRequired = true
}
local config1 = {
	ContextualPlayabilityPlaytestDisabled = true,
	ContextualPlayabilityRequireParentApproval = true
}

return table.freeze({
	getType = function(p1)
		-- upvalues: config (copy), config1 (copy)
		return if p1 == nil then nil elseif config[p1] then "AgeVerification" elseif config1[p1] then "UpdatePlaytestSettings" elseif p1 == "ContextualPlayabilityTrustedFriendRequired" then "TrustedFriends" else nil
	end
})