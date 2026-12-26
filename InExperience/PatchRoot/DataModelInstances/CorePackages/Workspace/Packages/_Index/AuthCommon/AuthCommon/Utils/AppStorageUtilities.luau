-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.8ms ]]

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local AuthLocalStorageKeysModule = require(AuthCommon.Enums.AuthLocalStorageKeys)
local AppStorageService = game:GetService("AppStorageService")
local HttpService = game:GetService("HttpService")
local GetFFlagEnableMultiPageSignupFunction = require(Parent.SharedFlags).GetFFlagEnableMultiPageSignup
local _ = require(AuthCommon.Utils.PreviousAccountEntry)
local GameParams = require(Parent.ExperienceService).GameParams
local Module = {
	setRobloxLocaleId = function(Value)
		-- upvalues: AppStorageService (copy), AuthLocalStorageKeysModule (copy)
		AppStorageService:SetItem(AuthLocalStorageKeysModule.RobloxLocaleId, Value)
	end,
	setGameLocaleId = function(Value)
		-- upvalues: AppStorageService (copy), AuthLocalStorageKeysModule (copy)
		AppStorageService:SetItem(AuthLocalStorageKeysModule.GameLocaleId, Value)
	end,
	getAuthenticatedTheme = function()
		-- upvalues: AppStorageService (copy), AuthLocalStorageKeysModule (copy)
		return AppStorageService:GetItem(AuthLocalStorageKeysModule.AuthenticatedTheme)
	end,
	setAuthenticatedTheme = function(Value)
		-- upvalues: AppStorageService (copy), AuthLocalStorageKeysModule (copy)
		AppStorageService:SetItem(AuthLocalStorageKeysModule.AuthenticatedTheme, Value)
	end,
	getAccountBlob = function()
		-- upvalues: AppStorageService (copy), AuthLocalStorageKeysModule (copy)
		return game:GetEngineFeature("AccountSwitchFeatureEnabled") and AppStorageService:GetItem(AuthLocalStorageKeysModule.AccountBlob) or ""
	end,
	setAccountBlob = function(p1)
		-- upvalues: AppStorageService (copy), AuthLocalStorageKeysModule (copy)
		if game:GetEngineFeature("AccountSwitchFeatureEnabled") then
			AppStorageService:SetItem(AuthLocalStorageKeysModule.AccountBlob, p1 or "")
		end
	end,
	getDefaultUsername = function()
		-- upvalues: AppStorageService (copy), AuthLocalStorageKeysModule (copy)
		return AppStorageService:GetItem(AuthLocalStorageKeysModule.CredentialValue)
	end,
	getSignupActionRequired = function()
		-- upvalues: AppStorageService (copy), AuthLocalStorageKeysModule (copy)
		return AppStorageService:GetItem(AuthLocalStorageKeysModule.SignupActionRequired)
	end,
	setSignupActionRequired = function(Value)
		-- upvalues: AppStorageService (copy), AuthLocalStorageKeysModule (copy)
		AppStorageService:SetItem(AuthLocalStorageKeysModule.SignupActionRequired, Value)
	end,
	getAccountSwitcherMetadataMap = function()
		-- upvalues: AppStorageService (copy), AuthLocalStorageKeysModule (copy)
		return game:GetEngineFeature("AccountSwitcherMetadataMapKeyAvailable") and AppStorageService:GetItem(AuthLocalStorageKeysModule.AccountSwitcherMetadataMap) or ""
	end,
	setAccountSwitcherMetadataMap = function(Json)
		-- upvalues: AppStorageService (copy), AuthLocalStorageKeysModule (copy)
		if game:GetEngineFeature("AccountSwitcherMetadataMapKeyAvailable") then
			AppStorageService:SetItem(AuthLocalStorageKeysModule.AccountSwitcherMetadataMap, Json or "")
		end
	end
}

function Module.setAccountSwitchStartupQueryParams(AccountSwitchStartupQueryParams)
	-- upvalues: HttpService (copy), Module (copy)
	if typeof(AccountSwitchStartupQueryParams) == "table" then
		AccountSwitchStartupQueryParams = HttpService:JSONEncode(AccountSwitchStartupQueryParams)
	end
	if game:GetEngineFeature("AccountSwitcherMetadataMapKeyAvailable") then
		local AccountSwitcherMetadataMap = Module.getAccountSwitcherMetadataMap()
		local Data = nil
		
		if AccountSwitcherMetadataMap == nil or AccountSwitcherMetadataMap == "" then
			Data = {
				AccountSwitchStartupQueryParams = AccountSwitchStartupQueryParams
			}
		else
			Data = HttpService:JSONDecode(AccountSwitcherMetadataMap)
			Data.AccountSwitchStartupQueryParams = AccountSwitchStartupQueryParams
		end
		Module.setAccountSwitcherMetadataMap(HttpService:JSONEncode(Data))
	end
end

function Module.clearAccountSwitchStartupGameParams()
	-- upvalues: Module (copy)
	Module.setAccountSwitchStartupQueryParams("")
end

function Module.getAccountSwitchStartupGameParams()
	-- upvalues: Module (copy), HttpService (copy), GameParams (copy)
	if not game:GetEngineFeature("AccountSwitcherMetadataMapKeyAvailable") then
		return nil
	end
	local AccountSwitcherMetadataMap = Module.getAccountSwitcherMetadataMap()
	
	if AccountSwitcherMetadataMap == nil or AccountSwitcherMetadataMap == "" then
		return nil
	end
	local Data = HttpService:JSONDecode(AccountSwitcherMetadataMap)
	
	if Data == nil or Data == "" or next(Data) == nil or next(Data) == "" or Data.AccountSwitchTargetUsername == nil then
		return nil
	end
	local AccountSwitchStartupQueryParams = Data.AccountSwitchStartupQueryParams
	
	if AccountSwitchStartupQueryParams == nil or AccountSwitchStartupQueryParams == "" then
		return nil
	end
	local Data1 = HttpService:JSONDecode(AccountSwitchStartupQueryParams)
	
	local function v13(p1) --[[ Line: 124 | Recovered 1 call inlined by the compiler ]]
		local Number: number? = tonumber(p1)
		
		return if Number then Number else p1 == "true" or p1 ~= "false" and p1
	end
	
	local FromParamsResult = GameParams.fromParams(Data1)
	
	for i, Entry in pairs(Data1) do
		FromParamsResult[i] = v13(Entry)
	end
	return FromParamsResult
end

function Module.getAccountSwitchTargetUsername()
	-- upvalues: Module (copy), HttpService (copy)
	if not game:GetEngineFeature("AccountSwitcherMetadataMapKeyAvailable") then
		return ""
	end
	local AccountSwitcherMetadataMap = Module.getAccountSwitcherMetadataMap()
	
	if AccountSwitcherMetadataMap == nil or AccountSwitcherMetadataMap == "" then
		return ""
	else
		local Data = HttpService:JSONDecode(AccountSwitcherMetadataMap)
		
		return if Data == nil or Data == "" or next(Data) == nil or next(Data) == "" or Data.AccountSwitchTargetUsername == nil then "" else Data.AccountSwitchTargetUsername
	end
end

function Module.setAccountSwitchTargetUsername(AccountSwitchTargetUsername)
	-- upvalues: Module (copy), HttpService (copy)
	if game:GetEngineFeature("AccountSwitcherMetadataMapKeyAvailable") then
		local AccountSwitcherMetadataMap = Module.getAccountSwitcherMetadataMap()
		local Data = nil
		
		if AccountSwitcherMetadataMap == nil or AccountSwitcherMetadataMap == "" then
			Data = {
				AccountSwitchTargetUsername = AccountSwitchTargetUsername
			}
		else
			Data = HttpService:JSONDecode(AccountSwitcherMetadataMap)
			Data.AccountSwitchTargetUsername = AccountSwitchTargetUsername
		end
		Module.setAccountSwitcherMetadataMap(HttpService:JSONEncode(Data))
	end
end

function Module.getAccountSwitchStatus()
	-- upvalues: Module (copy), HttpService (copy)
	if not game:GetEngineFeature("AccountSwitcherMetadataMapKeyAvailable") then
		return ""
	end
	local AccountSwitcherMetadataMap = Module.getAccountSwitcherMetadataMap()
	
	if AccountSwitcherMetadataMap == nil or AccountSwitcherMetadataMap == "" then
		return ""
	else
		local Data = HttpService:JSONDecode(AccountSwitcherMetadataMap)
		
		return if Data == nil or Data == "" or next(Data) == nil or next(Data) == "" or Data.AccountSwitchStatus == nil then "" else Data.AccountSwitchStatus
	end
end

function Module.setAccountSwitchStatus(AccountSwitchStatus)
	-- upvalues: Module (copy), HttpService (copy)
	if game:GetEngineFeature("AccountSwitcherMetadataMapKeyAvailable") then
		local AccountSwitcherMetadataMap = Module.getAccountSwitcherMetadataMap()
		local Data = nil
		
		if AccountSwitcherMetadataMap == nil or AccountSwitcherMetadataMap == "" then
			Data = { AccountSwitchStatus = AccountSwitchStatus }
		else
			Data = HttpService:JSONDecode(AccountSwitcherMetadataMap)
			Data.AccountSwitchStatus = AccountSwitchStatus
		end
		Module.setAccountSwitcherMetadataMap(HttpService:JSONEncode(Data))
	end
end

function Module.getMultipageSignupMetadataMap()
	-- upvalues: AppStorageService (copy), AuthLocalStorageKeysModule (copy)
	return AppStorageService:GetItem(AuthLocalStorageKeysModule.MultipageSignupMetadataMap) or ""
end

function Module.setMultipageSignupMetadataMap(Json)
	-- upvalues: AppStorageService (copy), AuthLocalStorageKeysModule (copy)
	AppStorageService:SetItem(AuthLocalStorageKeysModule.MultipageSignupMetadataMap, Json or "")
end

function Module.getIncompleteSignupUserId()
	-- upvalues: Module (copy), HttpService (copy)
	local MultipageSignupMetadataMap = Module.getMultipageSignupMetadataMap()
	
	if MultipageSignupMetadataMap == nil or MultipageSignupMetadataMap == "" then
		return ""
	else
		local Data = HttpService:JSONDecode(MultipageSignupMetadataMap)
		
		return if Data == nil or Data == "" or next(Data) == nil or next(Data) == "" or Data.IncompleteSignupUserId == nil then "" else Data.IncompleteSignupUserId
	end
end

function Module.setIncompleteSignupUserId(IncompleteSignupUserId)
	-- upvalues: GetFFlagEnableMultiPageSignupFunction (copy), Module (copy), HttpService (copy)
	if GetFFlagEnableMultiPageSignupFunction() then
		local MultipageSignupMetadataMap = Module.getMultipageSignupMetadataMap()
		local Data = nil
		
		if MultipageSignupMetadataMap == nil or MultipageSignupMetadataMap == "" then
			Data = { IncompleteSignupUserId = IncompleteSignupUserId }
		else
			Data = HttpService:JSONDecode(MultipageSignupMetadataMap)
			Data.IncompleteSignupUserId = IncompleteSignupUserId
		end
		Module.setMultipageSignupMetadataMap(HttpService:JSONEncode(Data))
	end
end

function Module.getIncompleteSignupUsername()
	-- upvalues: Module (copy), HttpService (copy)
	local MultipageSignupMetadataMap = Module.getMultipageSignupMetadataMap()
	
	if MultipageSignupMetadataMap == nil or MultipageSignupMetadataMap == "" then
		return ""
	else
		local Data = HttpService:JSONDecode(MultipageSignupMetadataMap)
		
		return if Data == nil or Data == "" or next(Data) == nil or next(Data) == "" or Data.IncompleteSignupUsername == nil then "" else Data.IncompleteSignupUsername
	end
end

function Module.setIncompleteSignupUsername(IncompleteSignupUsername)
	-- upvalues: GetFFlagEnableMultiPageSignupFunction (copy), Module (copy), HttpService (copy)
	if GetFFlagEnableMultiPageSignupFunction() then
		local MultipageSignupMetadataMap = Module.getMultipageSignupMetadataMap()
		local Data = nil
		
		if MultipageSignupMetadataMap == nil or MultipageSignupMetadataMap == "" then
			Data = { IncompleteSignupUsername = IncompleteSignupUsername }
		else
			Data = HttpService:JSONDecode(MultipageSignupMetadataMap)
			Data.IncompleteSignupUsername = IncompleteSignupUsername
		end
		Module.setMultipageSignupMetadataMap(HttpService:JSONEncode(Data))
	end
end

function getMultiPageSignupKey(p1)
	-- upvalues: Module (copy), HttpService (copy)
	local MultipageSignupMetadataMap = Module.getMultipageSignupMetadataMap()
	
	if MultipageSignupMetadataMap == nil or MultipageSignupMetadataMap == "" then
		return ""
	else
		local Data = HttpService:JSONDecode(MultipageSignupMetadataMap)
		
		return if Data == nil or Data == "" or next(Data) == nil or next(Data) == "" or Data[p1] == nil then "" else Data[p1]
	end
end

function setMultiPageSignupKey(Key, p1)
	-- upvalues: Module (copy), HttpService (copy)
	if game:GetEngineFeature("MultipageSignupMetadataMapKeyAvailable") then
		local MultipageSignupMetadataMap = Module.getMultipageSignupMetadataMap()
		local Map = nil
		
		if MultipageSignupMetadataMap == nil or MultipageSignupMetadataMap == "" then
			Map = { [Key] = p1 }
		else
			Map = HttpService:JSONDecode(MultipageSignupMetadataMap)
			Map[Key] = p1
		end
		Module.setMultipageSignupMetadataMap(HttpService:JSONEncode(Map))
	end
end

function Module.getPasskeySignupUsername()
	return getMultiPageSignupKey("PasskeySignupName")
end

function Module.setPasskeySignupUsername(p1)
	setMultiPageSignupKey("PasskeySignupName", p1)
end

function Module.getPreviousAccountsList()
	-- upvalues: AppStorageService (copy), AuthLocalStorageKeysModule (copy), HttpService (copy)
	if game:GetEngineFeature("PreviousAccountsListAvailable") then
		local Item = AppStorageService:GetItem(AuthLocalStorageKeysModule.PreviousAccountsList) or ""
		
		return if Item == "" then {} else HttpService:JSONDecode(Item)
	else
		return {}
	end
end

function Module.setPreviousAccountsList(Input)
	-- upvalues: HttpService (copy), AppStorageService (copy), AuthLocalStorageKeysModule (copy)
	if game:GetEngineFeature("PreviousAccountsListAvailable") then
		AppStorageService:SetItem(AuthLocalStorageKeysModule.PreviousAccountsList, (HttpService:JSONEncode(Input)))
		AppStorageService:Flush()
	end
end

function Module.getLastSuccessfulSignInMethod()
	-- upvalues: AppStorageService (copy), AuthLocalStorageKeysModule (copy)
	if game:GetEngineFeature("LastSuccessfulSignInMethodKeyAvailable") then
		return AppStorageService:GetItem(AuthLocalStorageKeysModule.LastSuccessfulSignInMethod)
	else
		return ""
	end
end

function Module.setLastSuccessfulSignInMethod(Value)
	-- upvalues: AppStorageService (copy), AuthLocalStorageKeysModule (copy)
	if game:GetEngineFeature("LastSuccessfulSignInMethodKeyAvailable") then
		AppStorageService:SetItem(AuthLocalStorageKeysModule.LastSuccessfulSignInMethod, Value)
	end
end

function Module.setDiscoveryClientFallbackCache(Value)
	-- upvalues: AppStorageService (copy), AuthLocalStorageKeysModule (copy)
	if game:GetEngineFeature("UniversalAppDiscoveryClientFallbackCacheStorageKey") then
		AppStorageService:SetItem(AuthLocalStorageKeysModule.DiscoveryClientFallbackCache, Value)
	end
end

function Module.flush()
	-- upvalues: AppStorageService (copy)
	AppStorageService:Flush()
end

return Module