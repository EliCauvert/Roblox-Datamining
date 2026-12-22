local Parent = script:FindFirstAncestor("AppThemeKeys").Parent
local SignalsExperimentalModule = require(Parent.SignalsExperimental)
local RuntimeHostModule = require(Parent.Host.RuntimeHost)
local AppThemeKeys = require(Parent.Host.createLogger)("AppThemeKeys")

return function(AccountTheme)
	-- upvalues: RuntimeHostModule (copy), Parent (copy), SignalsExperimentalModule (copy), AppThemeKeys (copy)
	local RuntimeHost = RuntimeHostModule.getRuntimeHost()
	local GetResult = require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get()
	local UserIdResult = RuntimeHost.identity.userId(false)
	
	if UserIdResult ~= nil and GetResult.getWriteStatus(false) ~= "Pending" then
		local AccountKey = GetResult.getAccountKey(false)
		GetResult.setAccountKey(AccountTheme)
		GetResult.setWriterUserId(UserIdResult)
		GetResult.setWriteStatus("Pending")
		require(Parent.UserSettings.Generated.Mutations.UpdateAccountTheme).call({ accountTheme = AccountTheme }).promise:andThen(function()
			-- upvalues: SignalsExperimentalModule (upval), GetResult (copy)
			SignalsExperimentalModule.batch(function()
				-- upvalues: GetResult (upval)
				GetResult.setWriteStatus("Idle")
				GetResult.setWriterUserId(nil)
			end)
		end, function(p1)
			-- upvalues: RuntimeHost (copy), UserIdResult (copy), GetResult (copy), AccountTheme (copy), AccountKey (copy), SignalsExperimentalModule (upval), AppThemeKeys (upval)
			if RuntimeHost.identity.userId(false) == UserIdResult and GetResult.getAccountKey(false) == AccountTheme then
				GetResult.setAccountKey(AccountKey)
			end
			SignalsExperimentalModule.batch(function()
				-- upvalues: GetResult (upval)
				GetResult.setWriteStatus("Error")
				GetResult.setWriterUserId(nil)
			end)
			local v1 = if type(p1) == "table" then p1 else nil
			local HasResponseCode: boolean = v1 ~= nil and (v1.responseCode ~= nil or v1.errorMessage ~= nil)
			AppThemeKeys.warning("The account theme could not be saved", {
				responseCode = if v1 == nil then nil else v1.responseCode,
				errorMessage = if v1 == nil then nil else v1.errorMessage,
				error = if HasResponseCode then nil else tostring(p1)
			})
		end)
		
		return
	end
end