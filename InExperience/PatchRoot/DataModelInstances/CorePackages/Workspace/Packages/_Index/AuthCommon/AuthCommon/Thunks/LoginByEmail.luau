-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.9ms ]]

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local HttpService = game:GetService("HttpService")
local PromiseModule = require(Parent.Promise)
local LoginRequestsModule = require(AuthCommon.Http.Requests.LoginRequests)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local NavigateDownFunction = require(Parent.NavigationRodux).Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if FFlagSignalsNavP3Dispatch then require(Parent.RobloxAppNavigation).NavigationCommands else nil
local LoginResultModule = require(AuthCommon.Models.LoginResult)
local LoginErrorCodesModule = require(AuthCommon.Enums.LoginErrorCodes)
local LoginMethodsModule = require(AuthCommon.Enums.LoginMethods)
local AppStorageUtilitiesModule = require(AuthCommon.Utils.AppStorageUtilities)
local GetMultipleUsersPerCredentialErrorDataModule = require(AuthCommon.Utils.GetMultipleUsersPerCredentialErrorData)
local GetDxBlobModule = require(AuthCommon.Utils.GetDxBlob)
local GetCaptchaDataJsonModule = require(AuthCommon.Utils.GetCaptchaDataJson)
local GetLoginByCredentialSsoErrorMessageModule = require(AuthCommon.Utils.GetLoginByCredentialSsoErrorMessage)
local LoginByEmailSSOErrorsTelemetryModule = require(AuthCommon.Utils.LoginByEmailSSOErrorsTelemetry)
local GetFFlagLuaAppUsingSecurityQuestionsForLuaLoginFunction = require(Parent.SharedFlags).GetFFlagLuaAppUsingSecurityQuestionsForLuaLogin
local GetFFlagEnableLoginAccountSelectorFunction = require(Parent.SharedFlags).GetFFlagEnableLoginAccountSelector
local FFlagEnableLastLoginMethodTracking = require(Parent.SharedFlags).FFlagEnableLastLoginMethodTracking
local RecordLoginModule = require(AuthCommon.Utils.recordLogin)
local FFlagEnableRecordLogin = require(Parent.SharedFlags).FFlagEnableRecordLogin
local LoggingProtocolModule = require(Parent.LoggingProtocol)
local GetAppFeaturePoliciesFunction = require(Parent.UniversalAppPolicy).getAppFeaturePolicies
local EnableIllegalChildAccountLinkingErrorMessageOnLoginByEmail = game:DefineFastFlag("EnableIllegalChildAccountLinkingErrorMessageOnLoginByEmail", false)
local FFlagEnableEmailSsoConnectModule = require(AuthCommon.Flags.FFlagEnableEmailSsoConnect)

local function loginRequest(p1, Cvalue, p2, p3, p4, p5)
	-- upvalues: FFlagEnableEmailSsoConnectModule (copy), GetAppFeaturePoliciesFunction (copy), LoginRequestsModule (copy)
	if FFlagEnableEmailSsoConnectModule and GetAppFeaturePoliciesFunction().getUseSingleSignOn() then
		return LoginRequestsModule.singleSignOnConnectWithCredential(p1, Cvalue, p2, "Email")
	else
		return LoginRequestsModule.logByEmail(p1, Cvalue, p2, p3, p4, p5)
	end
end

return function(p1, Cvalue, p2, CaptchaCallback, p3, SecurityQuestionsCallback, p4, p5, p6)
	-- upvalues: FFlagEnableEmailSsoConnectModule (copy), GetAppFeaturePoliciesFunction (copy), loginRequest (copy), LoginResultModule (copy), PromiseModule (copy), LoginErrorCodesModule (copy), FFlagEnableLastLoginMethodTracking (copy), AppStorageUtilitiesModule (copy), LoginMethodsModule (copy), FFlagEnableRecordLogin (copy), RecordLoginModule (copy), HttpService (copy), GetLoginByCredentialSsoErrorMessageModule (copy), LoggingProtocolModule (copy), LoginByEmailSSOErrorsTelemetryModule (copy), GetMultipleUsersPerCredentialErrorDataModule (copy), GetDxBlobModule (copy), GetCaptchaDataJsonModule (copy), AppPage (copy), FFlagSignalsNavP3Dispatch (copy), NavigationCommands (copy), NavigateDownFunction (copy), GetFFlagLuaAppUsingSecurityQuestionsForLuaLoginFunction (copy), GetFFlagEnableLoginAccountSelectorFunction (copy), EnableIllegalChildAccountLinkingErrorMessageOnLoginByEmail (copy)
	return function(p7)
		-- upvalues: FFlagEnableEmailSsoConnectModule (upval), GetAppFeaturePoliciesFunction (upval), loginRequest (upval), p1 (copy), Cvalue (copy), p2 (copy), p3 (copy), p4 (copy), p5 (copy), LoginResultModule (upval), PromiseModule (upval), LoginErrorCodesModule (upval), FFlagEnableLastLoginMethodTracking (upval), AppStorageUtilitiesModule (upval), LoginMethodsModule (upval), FFlagEnableRecordLogin (upval), RecordLoginModule (upval), HttpService (upval), GetLoginByCredentialSsoErrorMessageModule (upval), LoggingProtocolModule (upval), LoginByEmailSSOErrorsTelemetryModule (upval), SecurityQuestionsCallback (copy), p6 (copy), GetMultipleUsersPerCredentialErrorDataModule (upval), GetDxBlobModule (upval), GetCaptchaDataJsonModule (upval), AppPage (upval), CaptchaCallback (copy), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), NavigateDownFunction (upval), GetFFlagLuaAppUsingSecurityQuestionsForLuaLoginFunction (upval), GetFFlagEnableLoginAccountSelectorFunction (upval), EnableIllegalChildAccountLinkingErrorMessageOnLoginByEmail (upval)
		local UseSingleSignOn = FFlagEnableEmailSsoConnectModule and GetAppFeaturePoliciesFunction().getUseSingleSignOn()
		
		return loginRequest(p1, Cvalue, p2, p3, p4, p5):andThen(function(Entry)
			-- upvalues: LoginResultModule (upval), UseSingleSignOn (copy), GetAppFeaturePoliciesFunction (upval), PromiseModule (upval), LoginErrorCodesModule (upval), FFlagEnableLastLoginMethodTracking (upval), AppStorageUtilitiesModule (upval), LoginMethodsModule (upval), FFlagEnableRecordLogin (upval), RecordLoginModule (upval), Cvalue (upval)
			assert(Entry, "no login attempt result")
			assert(#Entry == 1, "no result or more than one result")
			local FromJsonDataResult = LoginResultModule.fromJsonData(Entry[1])
			assert(FromJsonDataResult, "result invalid")
			
			if UseSingleSignOn then
				local AppFeaturePolicies = GetAppFeaturePoliciesFunction()
				
				if (not AppFeaturePolicies.getLinkedAuthEndpointsEnabled() or not AppFeaturePolicies.getWebViewSupport()) and LoginResultModule.hasTwoStepData(FromJsonDataResult) then
					return PromiseModule.reject({
						errorKey = "Authentication.Login.Response.Require2FAGeneric",
						errorCode = LoginErrorCodesModule.ServiceUnavailable
					})
				end
			end
			if FFlagEnableLastLoginMethodTracking then
				AppStorageUtilitiesModule.setLastSuccessfulSignInMethod(LoginMethodsModule.Email)
			end
			if FFlagEnableRecordLogin then
				pcall(function()
					-- upvalues: RecordLoginModule (upval), FromJsonDataResult (copy), LoginMethodsModule (upval), Cvalue (upval)
					RecordLoginModule(FromJsonDataResult, LoginMethodsModule.Email, Cvalue)
				end)
			end
			return FromJsonDataResult
		end, function(p8)
			-- upvalues: HttpService (upval), UseSingleSignOn (copy), GetLoginByCredentialSsoErrorMessageModule (upval), LoggingProtocolModule (upval), LoginByEmailSSOErrorsTelemetryModule (upval), SecurityQuestionsCallback (upval), p6 (upval), GetMultipleUsersPerCredentialErrorDataModule (upval), PromiseModule (upval), LoginErrorCodesModule (upval), GetDxBlobModule (upval), GetCaptchaDataJsonModule (upval), AppPage (upval), CaptchaCallback (upval), Cvalue (upval), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), p7 (copy), NavigateDownFunction (upval), GetFFlagLuaAppUsingSecurityQuestionsForLuaLoginFunction (upval), GetFFlagEnableLoginAccountSelectorFunction (upval), EnableIllegalChildAccountLinkingErrorMessageOnLoginByEmail (upval)
			local Data = HttpService:JSONDecode(p8.Body)
			local Entry = nil
			local Code = Data.errors[1].code
			local SecurityQuestionsData = nil
			local UserFacingMessage = Data and (Data.errors and (Data.errors[1] and Data.errors[1].userFacingMessage))
			
			if UseSingleSignOn then
				warn("Login ErrorCode:", Code)
				Entry = GetLoginByCredentialSsoErrorMessageModule.getMessage(Code, "Authentication.Login.Response.IncorrectEmailOrPassword", "Authentication.Login.Response.UnverifiedEmailLoginWithUsername")
				LoggingProtocolModule.default:logRobloxTelemetryEvent(LoginByEmailSSOErrorsTelemetryModule, nil, {
					ssoErrorCode = Code,
					msgShown = if type(Entry) == "table" then Entry[1] else Entry
				})
				local Data1 = {
					errorKey = Entry,
					errorCode = GetLoginByCredentialSsoErrorMessageModule.getUiErrorCode(Code),
					securityQuestionsCallback = SecurityQuestionsCallback,
					userFacingMessage = UserFacingMessage
				}
				
				if p6 and GetLoginByCredentialSsoErrorMessageModule.isMultipleAccountsError(Code) then
					Data1.errorCode = Code
					Data1.usersData = GetMultipleUsersPerCredentialErrorDataModule(Data)
				end
				return PromiseModule.reject(Data1)
			else
				if Code == LoginErrorCodesModule.IncorrectCValueOrPassword then
					Entry = "Authentication.Login.Response.IncorrectEmailOrPassword"
				elseif Code == LoginErrorCodesModule.Captcha then
					local _ = GetDxBlobModule(Data)
					local CaptchaDataJsonModule, CaptchaDataJsonModule2 = GetCaptchaDataJsonModule(Data)
					local Data2 = {
						detail = "",
						name = AppPage.CaptchaNative,
						extraProps = {
							captchaType = "login",
							cvalueType = "email",
							backNavigationDisabledWhileLoading = true,
							captchaCallback = CaptchaCallback,
							captchaId = CaptchaDataJsonModule,
							cvalue = Cvalue,
							dxBlob = CaptchaDataJsonModule2
						}
					}
					
					if FFlagSignalsNavP3Dispatch then
						NavigationCommands.down(NavigationCommands.fromLegacyPage(Data2))
					else
						p7:dispatch(NavigateDownFunction(Data2))
					end
				elseif GetFFlagLuaAppUsingSecurityQuestionsForLuaLoginFunction() and Code == LoginErrorCodesModule.SecurityQuestions then
					Entry = "Authentication.Login.Response.SomethingWentWrong"
					
					if Data.errors[1].fieldData then
						local Data3 = HttpService:JSONDecode(Data.errors[1].fieldData)
						
						if Data3.sessionId and Data3.userId then
							SecurityQuestionsData = Data3
							Entry = nil
						end
					end
				else
					if GetFFlagEnableLoginAccountSelectorFunction() and Code == LoginErrorCodesModule.MultipleUsersPerCredential then
						return PromiseModule.reject({
							errorKey = Entry,
							errorCode = Code,
							usersData = GetMultipleUsersPerCredentialErrorDataModule(Data)
						})
					end
					if Code == LoginErrorCodesModule.MoreThanOneUsername then
						Entry = "Authentication.Login.Response.MoreThanOneUsername"
					elseif Code == LoginErrorCodesModule.ServiceUnavailable then
						Entry = "Authentication.Login.Response.ServiceUnavailable"
					elseif Code == LoginErrorCodesModule.AccountNotVerified then
						Entry = "Authentication.Login.Response.UnverifiedEmailLoginWithUsername"
					elseif EnableIllegalChildAccountLinkingErrorMessageOnLoginByEmail and Code == LoginErrorCodesModule.IllegalChildAccountLinking then
						Entry = "Authentication.Login.LinkIllegalChildAccountLinking"
					elseif Code ~= LoginErrorCodesModule.AccountLocked then
						Entry = "Authentication.Login.Response.UnknownErrorLoginWithDifferentMethod"
					end
				end
				return PromiseModule.reject({
					errorKey = Entry,
					errorCode = Code,
					securityQuestionsData = SecurityQuestionsData,
					securityQuestionsCallback = SecurityQuestionsCallback,
					userFacingMessage = UserFacingMessage
				})
			end
		end)
	end
end