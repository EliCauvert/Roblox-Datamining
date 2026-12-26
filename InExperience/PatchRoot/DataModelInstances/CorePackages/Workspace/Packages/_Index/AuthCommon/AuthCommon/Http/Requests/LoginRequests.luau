-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.8ms ]]

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local PromiseModule = require(Parent.Promise)
local Url = require(Parent.Http).Url
local GetSingleSignOnUrlsModule = require(AuthCommon.Utils.getSingleSignOnUrls)
local ConsoleAuthRequestWrapperFunction = require(Parent.Http).Utils.ConsoleAuthRequestWrapper
local HttpService = game:GetService("HttpService")
local AppStorageUtilitiesModule = require(AuthCommon.Utils.AppStorageUtilities)
local LoginErrorCodesModule = require(AuthCommon.Enums.LoginErrorCodes)
local GetFFlagLuaAppUsingSecurityQuestionsForLuaLoginFunction = require(Parent.SharedFlags).GetFFlagLuaAppUsingSecurityQuestionsForLuaLogin
local GetFFlagEnableLoginAccountSelectorFunction = require(Parent.SharedFlags).GetFFlagEnableLoginAccountSelector
local FFlagEnableLuaAccountSwitch = require(Parent.SharedFlags).FFlagEnableLuaAccountSwitch
local FFlagClearAccountBlobForPioneerLoginModule = require(AuthCommon.Flags.FFlagClearAccountBlobForPioneerLogin)
local IsPioneerLaunchFunction = require(Parent.PioneerUtils).isPioneerLaunch

local function getLoginUrl(): string
	-- upvalues: Url (copy)
	return string.format("%sv2/login", Url.AUTH_URL)
end

local function getAccountBlobForLogin() --[[ Line: 38 | Recovered 6 calls inlined by the compiler ]]
	-- upvalues: FFlagClearAccountBlobForPioneerLoginModule (copy), IsPioneerLaunchFunction (copy), AppStorageUtilitiesModule (copy), FFlagEnableLuaAccountSwitch (copy)
	if FFlagClearAccountBlobForPioneerLoginModule and IsPioneerLaunchFunction() then
		AppStorageUtilitiesModule.setAccountBlob("")
		AppStorageUtilitiesModule.flush()
	end
	return FFlagEnableLuaAccountSwitch and AppStorageUtilitiesModule.getAccountBlob() or nil
end

return {
	logByPasskey = function(Callback, Input, Password)
		-- upvalues: HttpService (copy), FFlagClearAccountBlobForPioneerLoginModule (copy), IsPioneerLaunchFunction (copy), AppStorageUtilitiesModule (copy), FFlagEnableLuaAccountSwitch (copy), Url (copy), getAccountBlobForLogin (copy)
		local Data = {
			ctype = "Passkey",
			cvalue = HttpService:JSONEncode(Input),
			password = Password
		}
		Data.accountBlob = getAccountBlobForLogin()
		
		return Callback(string.format("%sv2/login", Url.AUTH_URL), "POST", {
			maxRetryCount = 0,
			postBody = HttpService:JSONEncode(Data)
		})
	end,
	logByUsername = function(Callback, Cvalue, Password, Input, p1)
		-- upvalues: HttpService (copy), GetFFlagLuaAppUsingSecurityQuestionsForLuaLoginFunction (copy), FFlagClearAccountBlobForPioneerLoginModule (copy), IsPioneerLaunchFunction (copy), AppStorageUtilitiesModule (copy), FFlagEnableLuaAccountSwitch (copy), Url (copy), getAccountBlobForLogin (copy)
		local Data = {
			ctype = "Username",
			cvalue = Cvalue,
			password = Password,
			captchaToken = Input and Input.captchaToken or nil,
			captchaProvider = Input and Input.captchaProvider or nil,
			captchaId = Input and Input.captchaId or nil,
			securityQuestionSessionId = GetFFlagLuaAppUsingSecurityQuestionsForLuaLoginFunction() and p1 and p1.sessionId or nil,
			securityQuestionRedemptionToken = GetFFlagLuaAppUsingSecurityQuestionsForLuaLoginFunction() and p1 and p1.redemptionToken or nil
		}
		Data.accountBlob = getAccountBlobForLogin()
		
		return Callback(string.format("%sv2/login", Url.AUTH_URL), "POST", {
			maxRetryCount = 0,
			postBody = HttpService:JSONEncode(Data)
		})
	end,
	logByEmail = function(Callback, Cvalue, Password, Input, p1, p2)
		-- upvalues: HttpService (copy), GetFFlagLuaAppUsingSecurityQuestionsForLuaLoginFunction (copy), GetFFlagEnableLoginAccountSelectorFunction (copy), FFlagClearAccountBlobForPioneerLoginModule (copy), IsPioneerLaunchFunction (copy), AppStorageUtilitiesModule (copy), FFlagEnableLuaAccountSwitch (copy), Url (copy), getAccountBlobForLogin (copy)
		local Data = {
			ctype = "Email",
			cvalue = Cvalue,
			password = Password,
			captchaToken = Input and Input.captchaToken or nil,
			captchaProvider = Input and Input.captchaProvider or nil,
			captchaId = Input and Input.captchaId or nil,
			securityQuestionSessionId = GetFFlagLuaAppUsingSecurityQuestionsForLuaLoginFunction() and p1 and p1.sessionId or nil,
			securityQuestionRedemptionToken = GetFFlagLuaAppUsingSecurityQuestionsForLuaLoginFunction() and p1 and p1.redemptionToken or nil,
			userId = GetFFlagEnableLoginAccountSelectorFunction() and p2 or nil
		}
		Data.accountBlob = getAccountBlobForLogin()
		
		return Callback(string.format("%sv2/login", Url.AUTH_URL), "POST", {
			maxRetryCount = 0,
			postBody = HttpService:JSONEncode(Data)
		})
	end,
	logByPhone = function(Callback, Cvalue, Password, Input, p1, p2)
		-- upvalues: HttpService (copy), GetFFlagLuaAppUsingSecurityQuestionsForLuaLoginFunction (copy), GetFFlagEnableLoginAccountSelectorFunction (copy), FFlagClearAccountBlobForPioneerLoginModule (copy), IsPioneerLaunchFunction (copy), AppStorageUtilitiesModule (copy), FFlagEnableLuaAccountSwitch (copy), Url (copy), getAccountBlobForLogin (copy)
		local Data = {
			ctype = "PhoneNumber",
			cvalue = Cvalue,
			password = Password,
			captchaToken = Input and Input.captchaToken or nil,
			captchaProvider = Input and Input.captchaProvider or nil,
			captchaId = Input and Input.captchaId or nil,
			securityQuestionSessionId = GetFFlagLuaAppUsingSecurityQuestionsForLuaLoginFunction() and p1 and p1.sessionId or nil,
			securityQuestionRedemptionToken = GetFFlagLuaAppUsingSecurityQuestionsForLuaLoginFunction() and p1 and p1.redemptionToken or nil,
			userId = GetFFlagEnableLoginAccountSelectorFunction() and p2 or nil
		}
		Data.accountBlob = getAccountBlobForLogin()
		
		return Callback(string.format("%sv2/login", Url.AUTH_URL), "POST", {
			maxRetryCount = 0,
			postBody = HttpService:JSONEncode(Data)
		})
	end,
	loginWithCode = function(Callback, Cvalue, Password, Input, p1)
		-- upvalues: HttpService (copy), GetFFlagLuaAppUsingSecurityQuestionsForLuaLoginFunction (copy), FFlagClearAccountBlobForPioneerLoginModule (copy), IsPioneerLaunchFunction (copy), AppStorageUtilitiesModule (copy), FFlagEnableLuaAccountSwitch (copy), Url (copy), getAccountBlobForLogin (copy)
		local Data = {
			ctype = "AuthToken",
			cvalue = Cvalue,
			password = Password,
			captchaToken = Input and Input.captchaToken or nil,
			captchaProvider = Input and Input.captchaProvider or nil,
			captchaId = Input and Input.captchaId or nil,
			securityQuestionSessionId = GetFFlagLuaAppUsingSecurityQuestionsForLuaLoginFunction() and p1 and p1.sessionId or nil,
			securityQuestionRedemptionToken = GetFFlagLuaAppUsingSecurityQuestionsForLuaLoginFunction() and p1 and p1.redemptionToken or nil
		}
		Data.accountBlob = getAccountBlobForLogin()
		
		return Callback(string.format("%sv2/login", Url.AUTH_URL), "POST", {
			maxRetryCount = 0,
			postBody = HttpService:JSONEncode(Data)
		})
	end,
	logByOtp = function(Callback, Cvalue, Password, p1, p2)
		-- upvalues: HttpService (copy), GetFFlagLuaAppUsingSecurityQuestionsForLuaLoginFunction (copy), GetFFlagEnableLoginAccountSelectorFunction (copy), FFlagClearAccountBlobForPioneerLoginModule (copy), IsPioneerLaunchFunction (copy), AppStorageUtilitiesModule (copy), FFlagEnableLuaAccountSwitch (copy), Url (copy), getAccountBlobForLogin (copy)
		local Data = {
			ctype = "EmailOtpSessionToken",
			cvalue = Cvalue,
			password = Password,
			securityQuestionSessionId = GetFFlagLuaAppUsingSecurityQuestionsForLuaLoginFunction() and p1 and p1.sessionId or nil,
			securityQuestionRedemptionToken = GetFFlagLuaAppUsingSecurityQuestionsForLuaLoginFunction() and p1 and p1.redemptionToken or nil,
			userId = GetFFlagEnableLoginAccountSelectorFunction() and p2 or nil
		}
		Data.accountBlob = getAccountBlobForLogin()
		
		return Callback(string.format("%sv2/login", Url.AUTH_URL), "POST", {
			maxRetryCount = 0,
			postBody = HttpService:JSONEncode(Data)
		})
	end,
	singleSignOnLogin = function(p1)
		-- upvalues: GetSingleSignOnUrlsModule (copy), HttpService (copy), ConsoleAuthRequestWrapperFunction (copy), PromiseModule (copy), LoginErrorCodesModule (copy)
		local SingleSignOnUrlsModule = GetSingleSignOnUrlsModule()
		local LoginFunction = SingleSignOnUrlsModule.login
		
		if LoginFunction then
			return ConsoleAuthRequestWrapperFunction(p1, LoginFunction(), "POST", {
				maxRetryCount = 0,
				postBody = if SingleSignOnUrlsModule.linkingPlatform then HttpService:JSONEncode({
					identityProvider = SingleSignOnUrlsModule.linkingPlatform
				}) else "{}"
			}, true)
		else
			return PromiseModule.reject({ errorCode = LoginErrorCodesModule.ServiceUnavailable })
		end
	end,
	singleSignOnConnectWithCode = function(p1, Cvalue, Password)
		-- upvalues: GetSingleSignOnUrlsModule (copy), HttpService (copy), ConsoleAuthRequestWrapperFunction (copy), PromiseModule (copy), LoginErrorCodesModule (copy)
		local SingleSignOnUrlsModule = GetSingleSignOnUrlsModule()
		local ConnectFunction = SingleSignOnUrlsModule.connect
		local Json = HttpService:JSONEncode({
			ctype = "AuthToken",
			cvalue = Cvalue,
			password = Password,
			accountLinkParameters = if SingleSignOnUrlsModule.linkingPlatform then { LinkingPlatform = SingleSignOnUrlsModule.linkingPlatform } else nil
		})
		
		if ConnectFunction then
			return ConsoleAuthRequestWrapperFunction(p1, ConnectFunction(), "POST", { maxRetryCount = 0, postBody = Json })
		else
			return PromiseModule.reject({ errorCode = LoginErrorCodesModule.ServiceUnavailable })
		end
	end,
	singleSignOnConnectWithCredential = function(p1, Cvalue, Password, Ctype)
		-- upvalues: GetSingleSignOnUrlsModule (copy), HttpService (copy), ConsoleAuthRequestWrapperFunction (copy), PromiseModule (copy), LoginErrorCodesModule (copy)
		local SingleSignOnUrlsModule = GetSingleSignOnUrlsModule()
		local ConnectFunction = SingleSignOnUrlsModule.connect
		local Json = HttpService:JSONEncode({
			ctype = Ctype,
			cvalue = Cvalue,
			password = Password,
			accountLinkParameters = if SingleSignOnUrlsModule.linkingPlatform then { LinkingPlatform = SingleSignOnUrlsModule.linkingPlatform } else nil
		})
		
		if ConnectFunction then
			return ConsoleAuthRequestWrapperFunction(p1, ConnectFunction(), "POST", { maxRetryCount = 0, postBody = Json })
		else
			return PromiseModule.reject({ errorCode = LoginErrorCodesModule.ServiceUnavailable })
		end
	end
}