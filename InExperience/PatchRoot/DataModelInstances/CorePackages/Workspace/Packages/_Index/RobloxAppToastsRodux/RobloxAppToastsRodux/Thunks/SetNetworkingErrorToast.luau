-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local HttpService = game:GetService("HttpService")
local GetLocalizedToastStringFromHttpErrorModule = require(script.Parent.getLocalizedToastStringFromHttpError)
local Parent = script:FindFirstAncestor("RobloxAppToastsRodux").Parent
local MutedErrorFunction = require(Parent.Loggers).mutedError
local ToastRoduxModule = require(Parent.ToastRodux)
local ToastType = ToastRoduxModule.Enums.ToastType
local SetCurrentToastMessageFunction = ToastRoduxModule.Actions.SetCurrentToastMessage
local TutilsModule = require(Parent.tutils)
local LuaAppMutedSetNetworkingErrorToast = game:DefineFastFlag("LuaAppMutedSetNetworkingErrorToast", false)

local function getUserFacingMessage(p1)
	-- upvalues: HttpService (copy), LuaAppMutedSetNetworkingErrorToast (copy), MutedErrorFunction (copy), TutilsModule (copy)
	local Success, Result = pcall(HttpService.JSONDecode, HttpService, p1.Body)
	
	if not Success then
		return nil
	end
	local Errors = Result.errors
	
	if Errors then
		local UserFacingMessage = nil
		for _, Error in ipairs(Errors) do
			UserFacingMessage = Error.userFacingMessage
			
			if UserFacingMessage ~= nil then
				return UserFacingMessage
			end
		end
	elseif LuaAppMutedSetNetworkingErrorToast then
		MutedErrorFunction("No errors given in err.Body, err = " .. TutilsModule.toString(p1))
	end
	return nil
end

return function(p2)
	-- upvalues: getUserFacingMessage (copy), SetCurrentToastMessageFunction (copy), ToastType (copy), GetLocalizedToastStringFromHttpErrorModule (copy)
	local p3 = p2 or {}
	assert(p3, "not nil")
	
	return function(p4)
		-- upvalues: getUserFacingMessage (upval), p3 (ref), SetCurrentToastMessageFunction (upval), ToastType (upval), GetLocalizedToastStringFromHttpErrorModule (upval)
		local UserFacingMessage = getUserFacingMessage(p3)
		
		if UserFacingMessage then
			p4:dispatch(SetCurrentToastMessageFunction({
				isLocalized = true,
				toastType = ToastType.InformationMessage,
				toastMessage = UserFacingMessage
			}))
			
			return
		end
		local LocalizedToastStringFromHttpErrorModule = GetLocalizedToastStringFromHttpErrorModule(p3.HttpError, p3.StatusCode)
		
		if LocalizedToastStringFromHttpErrorModule ~= nil then
			p4:dispatch(SetCurrentToastMessageFunction({
				toastType = ToastType.NetworkingError,
				toastMessage = LocalizedToastStringFromHttpErrorModule
			}))
		end
	end
end