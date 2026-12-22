local _ = script:FindFirstAncestor("RobloxAppHost").Parent
local AuthLocalStorageKeysModule = require(script.Parent.AuthLocalStorageKeys)
local UserId = AuthLocalStorageKeysModule.UserId
local Username = AuthLocalStorageKeysModule.Username
local DisplayName = AuthLocalStorageKeysModule.DisplayName
local Membership = AuthLocalStorageKeysModule.Membership
local IsUnder13 = AuthLocalStorageKeysModule.IsUnder13
local CountryCode = AuthLocalStorageKeysModule.CountryCode
local HasRobloxSubscription = AuthLocalStorageKeysModule.HasRobloxSubscription
local AccountBlob = AuthLocalStorageKeysModule.AccountBlob
local AccountSwitcherMetadataMap = AuthLocalStorageKeysModule.AccountSwitcherMetadataMap

local function defaultServices()
	local HttpService = game:GetService("HttpService")
	
	return {
		players = game:GetService("Players"),
		appStorage = game:GetService("AppStorageService"),
		guiService = game:GetService("GuiService"),
		ixp = game:GetService("IXPService"),
		jsonEncode = function(Input)
			-- upvalues: HttpService (copy)
			return HttpService:JSONEncode(Input)
		end,
		jsonDecode = function(Input)
			-- upvalues: HttpService (copy)
			return HttpService:JSONDecode(Input)
		end,
		hasEngineFeature = function(Name)
			return game:GetEngineFeature(Name)
		end,
		isStudio = function()
			return game:GetService("RunService"):IsStudio()
		end
	}
end

local function _(p1, p2): string
	return if p2 then if p1 == "signUp" or p1 == "multiPageSignUp" then "switchedFromSignup" else "switchedFromLogin" else "switched"
end

return function(p1, Callback, p2)
	-- upvalues: defaultServices (copy), AccountSwitcherMetadataMap (copy), HasRobloxSubscription (copy), UserId (copy), Username (copy), Membership (copy), IsUnder13 (copy), DisplayName (copy), CountryCode (copy), AccountBlob (copy)
	local P6 = p2 or defaultServices()
	
	local function readMetadata()
		-- upvalues: P6 (copy), AccountSwitcherMetadataMap (upval), Callback (copy)
		if not P6.hasEngineFeature("AccountSwitcherMetadataMapKeyAvailable") then
			return {}
		end
		local Item = P6.appStorage:GetItem(AccountSwitcherMetadataMap)
		
		if Item == nil or Item == "" then
			return {}
		end
		local Success, Result = pcall(P6.jsonDecode, Item)
		
		if Success and type(Result) == "table" then
			return Result
		else
			Callback(`the account switcher metadata is not JSON, it is rewritten: {tostring(Result)}`)
			
			return {}
		end
	end
	
	local function _(Callback: (any) -> ())
		-- upvalues: P6 (copy), readMetadata (copy), AccountSwitcherMetadataMap (upval)
		if P6.hasEngineFeature("AccountSwitcherMetadataMapKeyAvailable") then
			local Metadata = readMetadata()
			Callback(Metadata)
			P6.appStorage:SetItem(AccountSwitcherMetadataMap, P6.jsonEncode(Metadata))
			
			return
		end
	end
	
	local _ = function()
		-- upvalues: readMetadata (copy)
		local AccountSwitchStatus = readMetadata().AccountSwitchStatus
		
		return if type(AccountSwitchStatus) == "string" then AccountSwitchStatus else ""
	end
	
	local _ = function(p3)
		-- upvalues: P6 (copy)
		local NotificationType = P6.guiService:GetNotificationTypeList()[p3]
		
		if NotificationType == nil then
			error(`the engine has no notification type {p3}`)
		end
		return NotificationType
	end
	
	local function userJson(p3)
		-- upvalues: P6 (copy)
		return P6.jsonEncode({
			userId = p3.userId,
			username = p3.username,
			displayName = p3.displayName,
			membershipType = p3.membershipType,
			isUnder13 = p3.isUnder13,
			countryCode = p3.countryCode,
			hasRobloxSubscription = p3.hasRobloxSubscription
		})
	end
	
	return {
		setLocalPlayer = function(p3)
			-- upvalues: P6 (copy)
			if p3 == nil then
				P6.players:SetLocalPlayerInfo(-1, "", "", 0, true, false)
				
				return
			else
				P6.players:SetLocalPlayerInfo(p3.userId, p3.username, p3.displayName, p3.membershipType, p3.isUnder13, p3.hasRobloxSubscription)
			end
		end,
		writeCachedUser = function(p3)
			-- upvalues: P6 (copy), HasRobloxSubscription (upval), Callback (copy), UserId (upval), Username (upval), Membership (upval), IsUnder13 (upval), DisplayName (upval), CountryCode (upval)
			local AppStorage = P6.appStorage
			local HasRobloxSubscriptionStorageKey = P6.hasEngineFeature("HasRobloxSubscriptionStorageKey")
			
			local function _(p4)
				-- upvalues: AppStorage (copy), HasRobloxSubscription (upval), Callback (upval)
				local Success, Result = pcall(AppStorage.SetItem, AppStorage, HasRobloxSubscription, p4)
				
				if not Success then
					Callback(`failed to save HasRobloxSubscription to local storage: {tostring(Result)}`)
				end
			end
			
			if p3 == nil then
				AppStorage:SetItem(UserId, "-1")
				AppStorage:SetItem(Username, "")
				AppStorage:SetItem(Membership, "")
				AppStorage:SetItem(IsUnder13, "")
				AppStorage:SetItem(DisplayName, "")
				AppStorage:SetItem(CountryCode, "")
				
				if HasRobloxSubscriptionStorageKey then
					local Success, Result = pcall(AppStorage.SetItem, AppStorage, HasRobloxSubscription, "")
					
					if not Success then
						Callback(`failed to save HasRobloxSubscription to local storage: {tostring(Result)}`)
					end
				end
			else
				AppStorage:SetItem(UserId, (tostring(p3.userId)))
				AppStorage:SetItem(Username, p3.username)
				AppStorage:SetItem(Membership, (tostring(p3.membershipType)))
				AppStorage:SetItem(IsUnder13, (tostring(p3.isUnder13)))
				AppStorage:SetItem(DisplayName, p3.displayName)
				AppStorage:SetItem(CountryCode, p3.countryCode)
				
				if HasRobloxSubscriptionStorageKey then
					local Success1, Result1 = pcall(AppStorage.SetItem, AppStorage, HasRobloxSubscription, (tostring(p3.hasRobloxSubscription)))
					
					if not Success1 then
						Callback(`failed to save HasRobloxSubscription to local storage: {tostring(Result1)}`)
					end
				end
			end
			AppStorage:Flush()
		end,
		writeAccountBlob = function(p3)
			-- upvalues: P6 (copy), AccountBlob (upval)
			if P6.hasEngineFeature("AccountSwitchFeatureEnabled") then
				P6.appStorage:SetItem(AccountBlob, p3)
			end
		end,
		writeSwitchStatus = function(p3)
			-- upvalues: p1 (copy), P6 (copy), readMetadata (copy), AccountSwitcherMetadataMap (upval)
			local SwitchedFromSignup: string = if p1.FFlagLuaEnableLoginAndSignupDifferentiatedStatusValues then if p3 == "signUp" or p3 == "multiPageSignUp" then "switchedFromSignup" else "switchedFromLogin" else "switched"
			
			local function _(p4)
				-- upvalues: SwitchedFromSignup (copy)
				p4.AccountSwitchStatus = SwitchedFromSignup
			end
			
			if P6.hasEngineFeature("AccountSwitcherMetadataMapKeyAvailable") then
				local Metadata = readMetadata()
				Metadata.AccountSwitchStatus = SwitchedFromSignup
				P6.appStorage:SetItem(AccountSwitcherMetadataMap, P6.jsonEncode(Metadata))
				
				return
			end
		end,
		initializeUserLayers = function(UserId)
			-- upvalues: P6 (copy)
			P6.ixp:InitializeUserLayers(UserId)
		end,
		clearUserLayers = function()
			-- upvalues: P6 (copy)
			P6.ixp:ClearUserLayers()
		end,
		flush = function()
			-- upvalues: P6 (copy)
			P6.appStorage:Flush()
		end,
		notify = function(p3, p4, p5)
			-- upvalues: P6 (copy), userJson (copy), p1 (copy)
			if p3 == "didLogIn" then
				local GuiService = P6.guiService
				local UserJsonResult = if p4 == nil then "" else userJson(p4)
				local DIDLOGIN = P6.guiService:GetNotificationTypeList().DID_LOG_IN
				
				if DIDLOGIN == nil then
					error("the engine has no notification type DID_LOG_IN")
				end
				GuiService:BroadcastNotification(UserJsonResult, DIDLOGIN)
				
				return
			elseif p3 == "didLogOut" then
				local GuiService = P6.guiService
				local v1 = ""
				local DIDLOGOUT = P6.guiService:GetNotificationTypeList().DID_LOG_OUT
				
				if DIDLOGOUT == nil then
					error("the engine has no notification type DID_LOG_OUT")
				end
				GuiService:BroadcastNotification(v1, DIDLOGOUT)
				
				return
			else
				local IsTicket: boolean = p5 == "ticket" or p5 == "multiPageSignUp"
				local DIDSWITCHACCOUNT: string = if IsTicket or p1.FFlagLuaEnableDidSwitchAccount then "DID_SWITCH_ACCOUNT" else "DID_LOG_OUT"
				local GuiService1 = P6.guiService
				local v2 = ""
				local NotificationType = P6.guiService:GetNotificationTypeList()[DIDSWITCHACCOUNT]
				
				if NotificationType == nil then
					error(`the engine has no notification type {DIDSWITCHACCOUNT}`)
				end
				GuiService1:BroadcastNotification(v2, NotificationType)
			end
		end,
		hasSavedAccounts = function(): boolean
			-- upvalues: p1 (copy), P6 (copy), AccountBlob (upval)
			if p1.FFlagEnableLuaAccountSwitchRelease2 and P6.hasEngineFeature("AccountSwitchFeatureEnabled") then
				local Item = P6.appStorage:GetItem(AccountBlob)
				
				return Item ~= nil and Item ~= ""
			else
				return false
			end
		end,
		takeSwitch = function(): boolean
			-- upvalues: p1 (copy), readMetadata (copy), P6 (copy), AccountSwitcherMetadataMap (upval)
			if not p1.FFlagEnableLuaAccountSwitchRelease2 then
				return false
			end
			local AccountSwitchStatus = readMetadata().AccountSwitchStatus
			local AccountSwitchStatus1 = if type(AccountSwitchStatus) == "string" then AccountSwitchStatus else ""
			
			if AccountSwitchStatus1 ~= "switched" and AccountSwitchStatus1 ~= "switchedFromLogin" and AccountSwitchStatus1 ~= "switchedFromSignup" then
				return false
			end
			local function _(p3)
				p3.AccountSwitchStatus = ""
				p3.AccountSwitchTargetUsername = ""
			end
			
			if P6.hasEngineFeature("AccountSwitcherMetadataMapKeyAvailable") then
				local Metadata = readMetadata()
				Metadata.AccountSwitchStatus = ""
				Metadata.AccountSwitchTargetUsername = ""
				P6.appStorage:SetItem(AccountSwitcherMetadataMap, P6.jsonEncode(Metadata))
			end
			return true
		end,
		writeSwitchStartupQueryParameters = function(p3)
			-- upvalues: P6 (copy), readMetadata (copy), AccountSwitcherMetadataMap (upval)
			local function _(p4)
				-- upvalues: P6 (upval), p3 (copy)
				p4.AccountSwitchStartupQueryParams = P6.jsonEncode(p3)
			end
			
			if P6.hasEngineFeature("AccountSwitcherMetadataMapKeyAvailable") then
				local Metadata = readMetadata()
				Metadata.AccountSwitchStartupQueryParams = P6.jsonEncode(p3)
				P6.appStorage:SetItem(AccountSwitcherMetadataMap, P6.jsonEncode(Metadata))
				
				return
			end
		end,
		canRelaunch = function(): boolean
			-- upvalues: p1 (copy), P6 (copy)
			return p1.FFlagEnableLuaAccountSwitchRelease2 and not P6.isStudio()
		end,
		log = Callback
	}
end