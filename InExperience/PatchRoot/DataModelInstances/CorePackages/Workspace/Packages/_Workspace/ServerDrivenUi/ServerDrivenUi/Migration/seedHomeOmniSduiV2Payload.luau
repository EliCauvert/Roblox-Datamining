-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local SduiSharedUtilitiesModule = require(Parent.SduiSharedUtilities)
local GetSduiApiStoreFunction = SduiSharedUtilitiesModule.getSduiApiStore
local SduiLoadTimer = SduiSharedUtilitiesModule.SduiLoadTimer
local SduiV2OmniFeedConstantsModule = require(ServerDrivenUi.Migration.SduiV2OmniFeedConstants)

return function(p1, SurfaceKey, p2)
	-- upvalues: SduiLoadTimer (copy), Parent (copy), GetSduiApiStoreFunction (copy), SduiV2OmniFeedConstantsModule (copy)
	local p3 = p2 or SduiLoadTimer.createLoadTimer(SurfaceKey)
	local HomePageResponse = require(Parent.ServiceContractsProto).apppageplatform.home.home_page.HomePageResponse
	GetSduiApiStoreFunction().seedFromDecodedResponse({
		surfaceKey = SurfaceKey,
		configKey = SduiV2OmniFeedConstantsModule.HomeConfigKey,
		decodedResponse = HomePageResponse.jsonDecode(p1),
		loadTimer = p3,
		apiProto = HomePageResponse
	})
end