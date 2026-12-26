-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local HttpService = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")
local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local Base64Module = require(AuthCommon.Utils.Base64)
local PromiseModule = require(Parent.Promise)
local Url = require(Parent.Http).Url
local Default = require(Parent.CredentialsProtocol).CredentialsProtocol.default
local Logger = require(Parent.Loggers).Logger
local FFlagPasskeyRegistrationTimeoutGuardModule = require(AuthCommon.Flags.FFlagPasskeyRegistrationTimeoutGuard)
local PasskeyConstantsModule = require(AuthCommon.Common.PasskeyConstants)

local function getStartPreauthRegistrationUrl(): string
	-- upvalues: Url (copy)
	return string.format("%sv1/passkey/start-preauth-registration", Url.AUTH_URL)
end

local function startPreauthPasskeyRegistration(Callback, Username)
	-- upvalues: HttpService (copy), Url (copy), PromiseModule (copy), PasskeyConstantsModule (copy)
	return Callback(string.format("%sv1/passkey/start-preauth-registration", Url.AUTH_URL), "POST", {
		postBody = HttpService:JSONEncode({ username = Username })
	}):andThen(function(Entry)
		-- upvalues: PromiseModule (upval)
		return PromiseModule.resolve(Entry[1])
	end, function(Input)
		-- upvalues: HttpService (upval), PromiseModule (upval), PasskeyConstantsModule (upval)
		local Json = if type(Input) == "table" then HttpService:JSONEncode(Input) else nil
		
		return PromiseModule.reject({
			body = Json,
			name = PasskeyConstantsModule.BACKEND_CREATION_ERROR_NAME,
			source = PasskeyConstantsModule.START_STEP
		})
	end)
end

return function(p1, Username)
	-- upvalues: startPreauthPasskeyRegistration (copy), HttpService (copy), PasskeyConstantsModule (copy), UserInputService (copy), Base64Module (copy), Default (copy), FFlagPasskeyRegistrationTimeoutGuardModule (copy), PromiseModule (copy), Logger (copy)
	return startPreauthPasskeyRegistration(p1, Username):andThen(function(Result)
		-- upvalues: HttpService (upval), PasskeyConstantsModule (upval), UserInputService (upval), Base64Module (upval), Default (upval), FFlagPasskeyRegistrationTimeoutGuardModule (upval), PromiseModule (upval), Logger (upval)
		local Data = HttpService:JSONDecode(Result.creationOptions)
		local Number: number? = tonumber(Data.publicKey.timeout)
		Data.keyType = PasskeyConstantsModule.PLATFORM
		Data.deviceBoundOnly = true
		
		if UserInputService:GetPlatform() ~= Enum.Platform.Android then
			Data.publicKey.challenge = Base64Module.FromUrlSafeBase64(Data.publicKey.challenge)
			Data.publicKey.user.id = Base64Module.FromUrlSafeBase64(Data.publicKey.user.id)
		end
		return Default:registerCredentials(Default.CredentialsTypes.FIDO2, HttpService:JSONEncode(Data), Number / PasskeyConstantsModule.PASSKEY_TIMEOUT_DURATION):andThen(function(Result1)
			-- upvalues: FFlagPasskeyRegistrationTimeoutGuardModule (upval), PromiseModule (upval), PasskeyConstantsModule (upval), HttpService (upval), Logger (upval), Base64Module (upval), Result (copy)
			if FFlagPasskeyRegistrationTimeoutGuardModule and Result1 == nil then
				return PromiseModule.reject({
					body = "Null result",
					name = PasskeyConstantsModule.USER_OS_DIALOG_ERROR_NAME,
					source = PasskeyConstantsModule.CREDENTIALS_PROTOCOL_REGISTER_CREDENTIALS_EMPTY_RESPONSE
				})
			end
			local Data = HttpService:JSONDecode(Result1)
			
			if Data == nil or next(Data) == nil then
				return PromiseModule.reject({
					body = "Null resultTable",
					name = PasskeyConstantsModule.USER_OS_DIALOG_ERROR_NAME,
					source = PasskeyConstantsModule.CREDENTIALS_PROTOCOL_REGISTER_CREDENTIALS_EMPTY_RESPONSE
				})
			elseif Data.errorCode == nil then
				Data.id = Base64Module.ToUrlSafeBase64(Data.id)
				Data.rawId = Base64Module.ToUrlSafeBase64(Data.rawId)
				Data.response.attestationObject = Base64Module.ToUrlSafeBase64(Data.response.attestationObject)
				Data.response.clientDataJSON = Base64Module.ToUrlSafeBase64(Data.response.clientDataJSON)
				
				return PromiseModule.resolve({
					result = HttpService:JSONEncode(Data),
					sessionId = Result.sessionId
				})
			else
				Logger:warning("Passkey credential signing failed. Error {} ({}) returned.", Data.errorCode, Data.errorMsg)
				
				return PromiseModule.reject({
					body = Data.errorMsg,
					name = PasskeyConstantsModule.USER_OS_DIALOG_ERROR_NAME,
					source = PasskeyConstantsModule.CREDENTIALS_PROTOCOL_REGISTER_CREDENTIALS_ERROR_CODE
				})
			end
		end, function(Body)
			-- upvalues: PromiseModule (upval), PasskeyConstantsModule (upval)
			return PromiseModule.reject({
				body = Body,
				name = PasskeyConstantsModule.USER_OS_DIALOG_ERROR_NAME,
				source = PasskeyConstantsModule.CREDENTIALS_PROTOCOL_REGISTER_CREDENTIALS_OTHER_ERR
			})
		end)
	end, function(Body)
		-- upvalues: PromiseModule (upval), PasskeyConstantsModule (upval)
		if type(Body) == "table" and Body.name then
			return PromiseModule.reject(Body)
		else
			return PromiseModule.reject({
				body = Body,
				name = PasskeyConstantsModule.BACKEND_CREATION_ERROR_NAME,
				source = PasskeyConstantsModule.UNKNOWN_BACKEND_ERROR
			})
		end
	end)
end