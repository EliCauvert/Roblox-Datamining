-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Parent = script:FindFirstAncestor("SocialServerDrivenUi").Parent
local GetSduiTelemetryHandlerNameRegistryFunction = require(Parent.SduiCoreSystem).getSduiTelemetryHandlerNameRegistry
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagSduiSearchPeoplePlayerTileTelemetry = SharedFlagsModule.FFlagSduiSearchPeoplePlayerTileTelemetry
local FFlagSduiSocialUpsellButtonClickTelemetry = SharedFlagsModule.FFlagSduiSocialUpsellButtonClickTelemetry

return function()
	-- upvalues: GetSduiTelemetryHandlerNameRegistryFunction (copy), FFlagSduiSearchPeoplePlayerTileTelemetry (copy), FFlagSduiSocialUpsellButtonClickTelemetry (copy)
	GetSduiTelemetryHandlerNameRegistryFunction().registerTelemetryHandlers({
		PlayerTileClick = if FFlagSduiSearchPeoplePlayerTileTelemetry then {
			lazyHandler = function()
				return require(script.Parent.SduiPlayerTileClickTelemetryHandler)
			end
		} else nil,
		SocialUpsellButtonClick = if FFlagSduiSocialUpsellButtonClickTelemetry then {
			lazyHandler = function()
				return require(script.Parent.SduiSocialUpsellButtonClickTelemetryHandler)
			end
		} else nil,
		SocialProofTextClick = {
			lazyHandler = function()
				return require(script.Parent.SduiSocialProofTextClickTelemetryHandler)
			end
		}
	})
end