-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local ContentProvider = game:GetService("ContentProvider")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local InterstitialAdPlayer = script:FindFirstAncestor("InterstitialAdPlayer")
local _ = require(InterstitialAdPlayer.Environment)
local StudioPlaceholderVideoModule = require(InterstitialAdPlayer.Components.StudioPlaceholderVideo)
local _ = require(InterstitialAdPlayer.types)

return {
	new = function(p1)
		-- upvalues: RunService (copy), UserInputService (copy), ContentProvider (copy), StudioPlaceholderVideoModule (copy)
		local Heartbeat = RunService.Heartbeat
		
		return {
			learnMoreUrl = "",
			heartbeat = Heartbeat,
			inputBegan = UserInputService.InputBegan,
			isTypingText = function(): boolean
				-- upvalues: UserInputService (upval)
				return UserInputService:GetFocusedTextBox() ~= nil
			end,
			leaveRequested = Instance.new("BindableEvent").Event,
			openBrowser = function(_, _): boolean
				return false
			end,
			closeBrowser = function() end,
			openExternally = function(_) end,
			preloadFonts = function(ContentIdList)
				-- upvalues: ContentProvider (upval)
				ContentProvider:PreloadAsync(ContentIdList)
			end,
			reportAd = function(_, _, _, _): boolean
				return true
			end,
			reportAdAnalytics = function() end,
			illegalContentReportingUrl = function(_, _)
				return nil
			end,
			nowMs = function()
				return DateTime.now().UnixTimestampMillis
			end,
			sink = function(_, _, _) end,
			VideoDisplay = StudioPlaceholderVideoModule.create(Heartbeat, p1)
		}
	end
}