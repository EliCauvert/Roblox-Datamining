local MockableProxyServicesModule = require(script:FindFirstAncestor("AppCommonLib").Parent.MockableProxyServices)
local config = {
	eventName = "WindowFullscreenFallback",
	description = "A fullscreen control fell back to GuiService:ToggleFullscreen because WindowProtocol didn't take the request, by control (method) and Enum.Platform (platform).",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 26, 12, 11 }
}

local function logFallback(Method)
	-- upvalues: MockableProxyServicesModule (copy), config (copy)
	MockableProxyServicesModule.TelemetryService:LogCounter(config, {
		customFields = {
			method = Method,
			platform = MockableProxyServicesModule.UserInputService:GetPlatform().Name
		}
	})
end

local WindowFullscreenModule = {
	isMainWindowFullscreen = function()
		-- upvalues: MockableProxyServicesModule (copy)
		return MockableProxyServicesModule.WindowProtocolService:IsFullscreen(Enum.KnownWindow.Main.Value)
	end
}

function WindowFullscreenModule.requestMainWindowFullscreen(IsMainWindowFullscreen, p1)
	-- upvalues: MockableProxyServicesModule (copy), logFallback (copy), WindowFullscreenModule (copy)
	if MockableProxyServicesModule.WindowProtocolService:SetFullscreen(Enum.KnownWindow.Main.Value, IsMainWindowFullscreen, { Method = Enum.WindowFullscreenMethod[p1] }) then return end
	if not MockableProxyServicesModule.RunService:IsStudio() then
		pcall(logFallback, p1)
	end
	if WindowFullscreenModule.isMainWindowFullscreen() ~= IsMainWindowFullscreen then
		MockableProxyServicesModule.GuiService:ToggleFullscreen()
	end
end

return WindowFullscreenModule