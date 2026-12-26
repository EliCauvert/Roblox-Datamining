-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local _ = game:GetService("GuiService")
local _ = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local _ = game:GetService("UserInputService")
local _ = game:GetService("Players")
local RbxAnalyticsServiceExposePlaySessionIdEngineFeature = game:GetEngineFeature("RbxAnalyticsServiceExposePlaySessionId")
local CryoModule = require(game:GetService("CorePackages").Packages.Cryo)
local Parent = script.Parent
local ConstantsModule = require(Parent.Constants)
local _ = require(Parent.Flags.GetFFlagEnableTopBarAnalytics)()
local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: RbxAnalyticsService (copy), Module (copy), RbxAnalyticsServiceExposePlaySessionIdEngineFeature (copy), CryoModule (copy), ConstantsModule (copy)
	local Meta = setmetatable({
		_target = "client",
		_context = "topbar",
		_defaultProps = {
			universeid = tostring(game.GameId),
			placeid = tostring(game.PlaceId),
			sessionid = RbxAnalyticsService:GetSessionId()
		}
	}, Module)
	
	if RbxAnalyticsServiceExposePlaySessionIdEngineFeature then
		Meta._defaultProps.playsessionid = RbxAnalyticsService:GetPlaySessionId()
	end
	function Meta._sendEvent(DismissGamepadNavigationDialog, p1)
		-- upvalues: CryoModule (upval), Meta (copy), RbxAnalyticsService (upval)
		local JoinResult = CryoModule.Dictionary.join(Meta._defaultProps, p1 or {})
		RbxAnalyticsService:SendEventDeferred(Meta._target, Meta._context, DismissGamepadNavigationDialog, JoinResult)
		
		return nil
	end
	
	function Meta._onButtonActivated(Button, p1)
		-- upvalues: Meta (copy), ConstantsModule (upval)
		return Meta._sendEvent(ConstantsModule.Analytics.EventNameTopBarButtonActivated, {
			button = Button,
			status = if p1 then ConstantsModule.Analytics.StatusActive else ConstantsModule.Analytics.StatusInactive
		})
	end
	
	return Meta
end

function Module:onChatButtonActivated(p1)
	-- upvalues: ConstantsModule (copy)
	return self._onButtonActivated(ConstantsModule.Analytics.ChatButtonName, p1)
end

function Module:onMoreMenuActivated()
	-- upvalues: ConstantsModule (copy)
	return self._onButtonActivated(ConstantsModule.Analytics.MoreMenuButtonName, true)
end

function Module:onInventoryActivated(p1)
	-- upvalues: ConstantsModule (copy)
	return self._onButtonActivated(ConstantsModule.Analytics.InventoryButtonName, p1)
end

function Module:onLeaderboardActivated(p1)
	-- upvalues: ConstantsModule (copy)
	return self._onButtonActivated(ConstantsModule.Analytics.LeaderboardButtonName, p1)
end

function Module:onEmotesActivated(p1)
	-- upvalues: ConstantsModule (copy)
	return self._onButtonActivated(ConstantsModule.Analytics.EmotesButtonName, p1)
end

function Module:onShowGamepadNavigationDialog()
	-- upvalues: ConstantsModule (copy)
	return self._sendEvent(ConstantsModule.Analytics.ShowGamepadNavigationDialog)
end

function Module:onDismissGamepadNavigationDialog()
	-- upvalues: ConstantsModule (copy)
	return self._sendEvent(ConstantsModule.Analytics.DismissGamepadNavigationDialog)
end

Module.default = Module.new()

return Module