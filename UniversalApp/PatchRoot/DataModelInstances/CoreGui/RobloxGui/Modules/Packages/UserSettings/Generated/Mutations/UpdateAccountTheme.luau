local UserSettings = script:FindFirstAncestor("UserSettings")
local CreateMutationModule = require(UserSettings.Parent.Data.createMutation)
local UserSettingsRequestsModule = require(UserSettings.Generated.UserSettingsRequests)
local UserSettingsStateStoreModule = require(UserSettings.Generated.StateStores.UserSettingsStateStore)

return table.freeze({
	call = function(p1)
		-- upvalues: UserSettingsStateStoreModule (copy), UserSettingsRequestsModule (copy), CreateMutationModule (copy)
		local IdentityCheckResult = UserSettingsStateStoreModule.get().identityCheck()
		
		return CreateMutationModule({
			name = "UpdateAccountTheme",
			send = function(p2)
				-- upvalues: UserSettingsRequestsModule (upval)
				return (UserSettingsRequestsModule.UpdateUserSettings(p2))
			end,
			afterSuccess = {
				function(p2)
					-- upvalues: IdentityCheckResult (copy), UserSettingsStateStoreModule (upval)
					if IdentityCheckResult() then
						UserSettingsStateStoreModule.get().setAccountTheme(p2.accountTheme)
						
						return
					end
				end
			}
		})(p1)
	end
})