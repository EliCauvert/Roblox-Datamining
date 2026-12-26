-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Parent = script:FindFirstAncestor("BugReporting").Parent
local FFlagLuaAppDefaultHttpRetry = require(Parent.SharedFlags).FFlagLuaAppDefaultHttpRetry
local LoggingProtocolModule = require(Parent.LoggingProtocol)
local SystemInfoProtocol = require(Parent.SystemInfoProtocol).SystemInfoProtocol
local HttpRequestModule = require(Parent.HttpRequest)

return {
	bugReporterService = if game:GetEngineFeature("BugReporterProtocol") then game:GetService("BugReporterService") else nil,
	guiService = game:GetService("GuiService"),
	loggingProtocol = LoggingProtocolModule.default,
	logReporterService = game:GetService("LogReporterService"),
	runService = game:GetService("RunService"),
	safetyService = game:GetService("SafetyService"),
	userInputService = game:GetService("UserInputService"),
	voiceChatService = game:GetService("VoiceChatService"),
	systemInfoProtocol = SystemInfoProtocol.default,
	localPlayer = game:GetService("Players").LocalPlayer,
	getPlaceId = function()
		return game.PlaceId
	end,
	networking = HttpRequestModule.config({
		requestFunction = HttpRequestModule.requestFunctions.RequestInternal,
		maxRetryCount = if FFlagLuaAppDefaultHttpRetry then game:DefineFastInt("BugReportingHttpRetryCount", 4) else nil
	}),
	makeLogger = require(script.Parent.analytics.makeBugReporterLogger)
}