-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local AccountSettingsEntryPoints = script:FindFirstAncestor("AccountSettingsEntryPoints")
local SduiCoreSystemModule = require(AccountSettingsEntryPoints.Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystemModule.SduiActionType
local GetSduiActionHandlerRegistryFunction = SduiCoreSystemModule.getSduiActionHandlerRegistry

return function()
	-- upvalues: SduiActionType (copy), AccountSettingsEntryPoints (copy), GetSduiActionHandlerRegistryFunction (copy)
	GetSduiActionHandlerRegistryFunction().registerActionHandlerConfigs({
		[SduiActionType.OpenAccountSettings] = {
			skipUnifiedLogging = false,
			lazyHandler = function()
				-- upvalues: AccountSettingsEntryPoints (upval)
				return require(AccountSettingsEntryPoints.Sdui.SduiOpenAccountSettingsAction)
			end
		}
	})
end