-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local LocalizationService = game:GetService("LocalizationService")
local SignalsModule = require(script:FindFirstAncestor("Localization").Parent.Signals)

return function()
	-- upvalues: SignalsModule (copy), LocalizationService (copy)
	local Signal, Signal2 = SignalsModule.createSignal(LocalizationService.RobloxLocaleId)
	local Data = {
		robloxLocaleId = LocalizationService:GetPropertyChangedSignal("RobloxLocaleId"):Connect(function()
			-- upvalues: Signal2 (copy), LocalizationService (upval)
			Signal2(LocalizationService.RobloxLocaleId)
		end)
	}
	
	return {
		getRobloxLocaleId = Signal,
		cleanUp = function()
			-- upvalues: Data (ref)
			for _, Entry in Data do
				Entry:Disconnect()
			end
			Data = {}
		end
	}
end