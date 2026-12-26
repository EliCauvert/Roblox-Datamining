-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local TextChatService = game:GetService("TextChatService")
local Parent = script:FindFirstAncestor("TextChannelWindow").Parent
local SocialLuaAnalyticsModule = require(Parent.SocialLuaAnalytics)
local LoggingProtocolModule = require(Parent.LoggingProtocol)
local Module = {
	getChannelCategory = function(p1): string
		return if p1 and p1 ~= "" then if p1:match("^RBXGeneral") then "general" elseif p1:match("^RBXTeam") then "team" elseif p1:match("^RBXWhisper") then "whisper" elseif p1:match("^RBXSystem") then "system" else "custom" else "none"
	end,
	getEnableProtectedChat = function()
		-- upvalues: TextChatService (copy)
		if game:GetEngineFeature("TextChatServiceProtectedChatEnabled") then
			return TextChatService:IsProtectedChatEnabled()
		else
			return false
		end
	end
}
local Emitter = SocialLuaAnalyticsModule.Telemetry.createEmitter({
	shouldUseTelemetryService = true,
	telemetryImpl = LoggingProtocolModule.default,
	defaultTelemetryConfig = {
		throttlingThousandths = 10000,
		links = "https://roblox.atlassian.net/wiki/spaces/SOCIAL/pages/4918804707"
	},
	getSharedInfo = function()
		-- upvalues: Module (copy)
		return { enableProtectedChat = Module.getEnableProtectedChat() }
	end
})

local function passthroughCounterBackend()
	return {
		type = "RobloxTelemetryCounter",
		format = function(Tbl, p1)
			local Copy = table.clone(Tbl)
			Copy.enable_protected_chat = tostring(p1.enableProtectedChat)
			
			return Copy
		end
	}
end

Module.Counters = {
	Mount = SocialLuaAnalyticsModule.Telemetry.new({
		name = "TextChannelWindowMount",
		description = "Mount outcome per occurrence. result = success | failed | deferred.",
		lastUpdated = { 26, 7, 7 },
		backendsList = {
			{
				type = "RobloxTelemetryCounter",
				format = function(Tbl, p1)
					local Copy = table.clone(Tbl)
					Copy.enable_protected_chat = tostring(p1.enableProtectedChat)
					
					return Copy
				end
			}
		},
		throttlingThousandths = game:DefineFastInt("TCWMountCountThrottlePerMyriad", 10000)
	}),
	Send = SocialLuaAnalyticsModule.Telemetry.new({
		name = "TextChannelWindowSend",
		description = "Send outcome per occurrence. result = success | failure.",
		lastUpdated = { 26, 7, 7 },
		backendsList = {
			{
				type = "RobloxTelemetryCounter",
				format = function(Tbl, p1)
					local Copy = table.clone(Tbl)
					Copy.enable_protected_chat = tostring(p1.enableProtectedChat)
					
					return Copy
				end
			}
		},
		throttlingThousandths = game:DefineFastInt("TCWSendCountThrottlePerMyriad", 10000)
	}),
	MessageReceived = SocialLuaAnalyticsModule.Telemetry.new({
		name = "TextChannelWindowMessageReceived",
		description = "Receive outcome by TextChatMessage.Status.",
		lastUpdated = { 26, 7, 7 },
		backendsList = {
			{
				type = "RobloxTelemetryCounter",
				format = function(Tbl, p1)
					local Copy = table.clone(Tbl)
					Copy.enable_protected_chat = tostring(p1.enableProtectedChat)
					
					return Copy
				end
			}
		},
		throttlingThousandths = game:DefineFastInt("TCWMessageReceivedCountThrottlePerMyriad", 1000)
	})
}

function Module.emit(p1, p2)
	-- upvalues: Emitter (copy)
	Emitter.emit(p1, p2)
end

local TextChannelWindowEventStreamEnabled = game:DefineFastFlag("TextChannelWindowEventStreamEnabled", false)
local TextChannelWindowMessageRenderedEnabled = game:DefineFastFlag("TextChannelWindowMessageRenderedEnabled", false)
local TextChannelWindowMessageRenderedPermyriad = game:DefineFastInt("TextChannelWindowMessageRenderedPermyriad", 0)

function Module.getFFlagExpChatTelemetryEnabled()
	-- upvalues: TextChannelWindowEventStreamEnabled (copy)
	return TextChannelWindowEventStreamEnabled and game:GetEngineFeature("ExpChatTelemetryEventTrigger")
end

function Module.getFFlagExpChatUseUpdatedMessageRendered()
	-- upvalues: TextChannelWindowMessageRenderedEnabled (copy)
	return TextChannelWindowMessageRenderedEnabled and game:GetEngineFeature("ExpChatAddMessageRenderedSurfaceFields")
end

function Module.shouldSendMessageRenderedTelemetry(): boolean
	-- upvalues: TextChannelWindowMessageRenderedPermyriad (copy)
	local LocalPlayer = game:GetService("Players").LocalPlayer
	
	return if LocalPlayer then LocalPlayer.UserId % 10000 < TextChannelWindowMessageRenderedPermyriad else false
end

Module.FIntTextChannelWindowScrollThrottleMs = game:DefineFastInt("TextChannelWindowScrollThrottleMs", 400)

local function throttle(p1, p2)
	local DelayedThread = nil
	
	return function()
		-- upvalues: DelayedThread (ref), p1 (copy), p2 (copy)
		if not DelayedThread then
			p1()
			DelayedThread = task.delay(p2() / 1000, function()
				-- upvalues: DelayedThread (upval)
				DelayedThread = nil
			end)
		end
	end
end

function Module.createOnScrollCallback(p1)
	-- upvalues: Module (copy), TextChatService (copy)
	if Module.getFFlagExpChatTelemetryEnabled() then
		local function v13()
			-- upvalues: TextChatService (upval), p1 (copy)
			TextChatService:SendExpChatWindowScroll("text_channel_window", p1 or "")
		end
		
		local function getFIntTextChannelWindowScrollThrottleMs()
			-- upvalues: Module (upval)
			return Module.FIntTextChannelWindowScrollThrottleMs
		end
		
		local DelayedThread = nil
		
		return function()
			-- upvalues: DelayedThread (ref), v13 (copy), getFIntTextChannelWindowScrollThrottleMs (copy)
			if not DelayedThread then
				v13()
				DelayedThread = task.delay(getFIntTextChannelWindowScrollThrottleMs() / 1000, function()
					-- upvalues: DelayedThread (upval)
					DelayedThread = nil
				end)
			end
		end
	else
		return nil
	end
end

return Module