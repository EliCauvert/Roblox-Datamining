local _ = script:FindFirstAncestor("RobloxAppHost").Parent
local AuthLocalStorageKeysModule = require(script.Parent.AuthLocalStorageKeys)

return function(p1)
	-- upvalues: AuthLocalStorageKeysModule (copy)
	local Number: number? = tonumber(p1.getItem(AuthLocalStorageKeysModule.UserId))
	
	if Number == nil or Number < 1 then
		return nil
	end
	local Item = p1.getItem(AuthLocalStorageKeysModule.CountryCode)
	
	if p1.normalizeMissingCountryCode and Item == "nil" then
		Item = ""
		p1.setItem(AuthLocalStorageKeysModule.CountryCode, "")
	end
	local IsTrue = false
	
	if p1.hasEngineFeature("HasRobloxSubscriptionStorageKey") then
		local Success, Result = pcall(p1.getItem, AuthLocalStorageKeysModule.HasRobloxSubscription)
		IsTrue = Success and Result == "true"
		
		if not Success then
			p1.log(`failed to read HasRobloxSubscription from local storage: {tostring(Result)}`)
		end
	end
	local LocalUserResult = if p1.localUserId() == Number then p1.localUser() else nil
	
	return table.freeze({
		userId = Number,
		username = p1.getItem(AuthLocalStorageKeysModule.Username) or "",
		displayName = p1.getItem(AuthLocalStorageKeysModule.DisplayName) or "",
		membershipType = tonumber(p1.getItem(AuthLocalStorageKeysModule.Membership)) or 0,
		isUnder13 = p1.getItem(AuthLocalStorageKeysModule.IsUnder13) == "true",
		isVerified = LocalUserResult ~= nil and LocalUserResult.isVerified,
		hasRobloxSubscription = IsTrue,
		countryCode = Item or ""
	})
end