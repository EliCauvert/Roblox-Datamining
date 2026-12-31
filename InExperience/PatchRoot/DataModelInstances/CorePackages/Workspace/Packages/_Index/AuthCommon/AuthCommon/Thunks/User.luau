local AuthCommon = script:FindFirstAncestor("AuthCommon")
local AppStorageService = game:GetService("AppStorageService")
local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local AuthLocalStorageKeysModule = require(AuthCommon.Enums.AuthLocalStorageKeys)
local Logger = require(AuthCommon.Parent.Loggers).Logger
local FFlagUserNormalizeMissingCountryCodeModule = require(AuthCommon.Flags.FFlagUserNormalizeMissingCountryCode)
local HasRobloxSubscriptionStorageKeyEngineFeature = game:GetEngineFeature("HasRobloxSubscriptionStorageKey")
local UserModule = {}
UserModule.__index = UserModule

function UserModule.new(UserId, Username, Number, IsAgeBracketMatch, CountryCode: string, DisplayName, IsHasRobloxSubscription)
	-- upvalues: FFlagUserNormalizeMissingCountryCodeModule (copy), UserModule (copy)
	if FFlagUserNormalizeMissingCountryCodeModule and CountryCode == nil then
		CountryCode = ""
	end
	local config = {
		userId = UserId,
		username = Username,
		displayName = DisplayName or nil,
		membershipType = Number,
		isUnder13 = IsAgeBracketMatch,
		countryCode = CountryCode,
		hasRobloxSubscription = IsHasRobloxSubscription
	}
	setmetatable(config, UserModule)
	
	return config
end

function UserModule:fromRequest()
	-- upvalues: UserModule (copy)
	return UserModule.new(self.responseBody.UserId, self.responseBody.Username, tonumber(self.responseBody.MembershipType), self.responseBody.AgeBracket == 1, self.responseBody.CountryCode, self.responseBody.DisplayName or nil, self.responseBody.HasRobloxSubscription == true)
end

function UserModule:fromUserInfoRequest()
	-- upvalues: UserModule (copy)
	return UserModule.new(self.responseBody.id, self.responseBody.name, if self.responseBody.isPremium then 4 else 0, self.responseBody.ageBracket == 1, self.responseBody.countryCode, self.responseBody.displayName or nil, self.responseBody.hasRobloxSubscription == true)
end

function UserModule.fromLocalStorage()
	-- upvalues: HasRobloxSubscriptionStorageKeyEngineFeature (copy), AppStorageService (copy), AuthLocalStorageKeysModule (copy), Logger (copy), FFlagUserNormalizeMissingCountryCodeModule (copy), UserModule (copy)
	local IsTrue: boolean? = nil
	
	if HasRobloxSubscriptionStorageKeyEngineFeature then
		local Success, Result = pcall(function()
			-- upvalues: AppStorageService (upval), AuthLocalStorageKeysModule (upval)
			return AppStorageService:GetItem(AuthLocalStorageKeysModule.HasRobloxSubscription)
		end)
		
		if Success then
			IsTrue = Result == "true"
		else
			Logger:warning("Failed to read HasRobloxSubscription from local storage: {}", (tostring(Result)))
		end
	end
	local Item = AppStorageService:GetItem(AuthLocalStorageKeysModule.CountryCode) or nil
	
	if FFlagUserNormalizeMissingCountryCodeModule and Item == "nil" then
		Item = ""
		AppStorageService:SetItem(AuthLocalStorageKeysModule.CountryCode, "")
	end
	return UserModule.new(tonumber(AppStorageService:GetItem(AuthLocalStorageKeysModule.UserId)) or -1, AppStorageService:GetItem(AuthLocalStorageKeysModule.Username), tonumber(AppStorageService:GetItem(AuthLocalStorageKeysModule.Membership)) or 0, AppStorageService:GetItem(AuthLocalStorageKeysModule.IsUnder13) == "true", Item, AppStorageService:GetItem(AuthLocalStorageKeysModule.DisplayName) or nil, IsTrue)
end

function UserModule.clearLocalStorage()
	-- upvalues: AppStorageService (copy), AuthLocalStorageKeysModule (copy), HasRobloxSubscriptionStorageKeyEngineFeature (copy), Logger (copy)
	AppStorageService:SetItem(AuthLocalStorageKeysModule.UserId, "-1")
	AppStorageService:SetItem(AuthLocalStorageKeysModule.Username, "")
	AppStorageService:SetItem(AuthLocalStorageKeysModule.Membership, "")
	AppStorageService:SetItem(AuthLocalStorageKeysModule.IsUnder13, "")
	AppStorageService:SetItem(AuthLocalStorageKeysModule.DisplayName, "")
	AppStorageService:SetItem(AuthLocalStorageKeysModule.CountryCode, "")
	
	if HasRobloxSubscriptionStorageKeyEngineFeature then
		local Success, Result = pcall(function()
			-- upvalues: AppStorageService (upval), AuthLocalStorageKeysModule (upval)
			AppStorageService:SetItem(AuthLocalStorageKeysModule.HasRobloxSubscription, "")
		end)
		
		if not Success then
			Logger:warning("Failed to clear HasRobloxSubscription from local storage: {}", (tostring(Result)))
		end
	end
	AppStorageService:Flush()
end

function UserModule:setToLocalPlayer()
	-- upvalues: Players (copy)
	if self.hasRobloxSubscription == nil then
		Players:SetLocalPlayerInfo(self.userId, self.username, self.displayName or "", self.membershipType, self.isUnder13)
		
		return
	else
		Players:SetLocalPlayerInfo(self.userId, self.username, self.displayName or "", self.membershipType, self.isUnder13, self.hasRobloxSubscription)
	end
end

function UserModule:setToLocalStorage()
	-- upvalues: AppStorageService (copy), AuthLocalStorageKeysModule (copy), FFlagUserNormalizeMissingCountryCodeModule (copy), HasRobloxSubscriptionStorageKeyEngineFeature (copy), Logger (copy)
	AppStorageService:SetItem(AuthLocalStorageKeysModule.UserId, (tostring(self.userId)))
	AppStorageService:SetItem(AuthLocalStorageKeysModule.Username, self.username)
	AppStorageService:SetItem(AuthLocalStorageKeysModule.Membership, (tostring(self.membershipType)))
	AppStorageService:SetItem(AuthLocalStorageKeysModule.IsUnder13, (tostring(self.isUnder13)))
	
	if FFlagUserNormalizeMissingCountryCodeModule then
		AppStorageService:SetItem(AuthLocalStorageKeysModule.DisplayName, self.displayName or "")
		AppStorageService:SetItem(AuthLocalStorageKeysModule.CountryCode, self.countryCode or "")
	else
		AppStorageService:SetItem(AuthLocalStorageKeysModule.DisplayName, (tostring(self.displayName)))
		AppStorageService:SetItem(AuthLocalStorageKeysModule.CountryCode, (tostring(self.countryCode)))
	end
	if HasRobloxSubscriptionStorageKeyEngineFeature then
		local Success, Result = pcall(function()
			-- upvalues: AppStorageService (upval), AuthLocalStorageKeysModule (upval), self (copy)
			AppStorageService:SetItem(AuthLocalStorageKeysModule.HasRobloxSubscription, (tostring(self.hasRobloxSubscription == true)))
		end)
		
		if not Success then
			Logger:warning("Failed to save HasRobloxSubscription to local storage: {}", (tostring(Result)))
		end
	end
	AppStorageService:Flush()
end

function UserModule:isSame(p1): boolean
	return self.userId == p1.userId
end

function UserModule:isEqual(p1): boolean
	return self.userId == p1.userId and (self.username == p1.username and (self.membershipType == p1.membershipType and (self.isUnder13 == p1.isUnder13 and (self.displayName == p1.displayName and self.countryCode == p1.countryCode)))) and self.hasRobloxSubscription == p1.hasRobloxSubscription
end

function UserModule:toString(): string
	return string.format("userId:%s, username:%s, membershipType:%s, isUnder13:%s, countryCode:%s", tostring(self.userId), self.username, tostring(self.membershipType), tostring(self.isUnder13), (tostring(self.countryCode))) .. string.format(", hasRobloxSubscription:%s", (tostring(self.hasRobloxSubscription)))
end

function UserModule:toJsonData()
	-- upvalues: HttpService (copy)
	return HttpService:JSONEncode({
		userId = self.userId,
		username = self.username,
		displayName = self.displayName or nil,
		membershipType = self.membershipType,
		isUnder13 = self.isUnder13,
		countryCode = self.countryCode,
		hasRobloxSubscription = self.hasRobloxSubscription
	})
end

return UserModule