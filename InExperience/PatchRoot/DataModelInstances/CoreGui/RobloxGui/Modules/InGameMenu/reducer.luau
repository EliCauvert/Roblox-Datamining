-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.1ms ]]

local Cryo = require(game:GetService("CorePackages").Packages.InGameMenuDependencies).Cryo
local Parent = script.Parent
local SetMenuOpenModule = require(Parent.Actions.SetMenuOpen)
local SetMainPageMoreMenuOpenModule = require(Parent.Actions.SetMainPageMoreMenuOpen)
local SetCurrentPageModule = require(Parent.Actions.SetCurrentPage)
local SetScreenSizeModule = require(Parent.Actions.SetScreenSize)
local StartLeavingGameModule = require(Parent.Actions.StartLeavingGame)
local CancelLeavingGameModule = require(Parent.Actions.CancelLeavingGame)
local SetControlLayoutModule = require(Parent.Actions.SetControlLayout)
local SetRespawningModule = require(Parent.Actions.SetRespawning)
local SetCurrentZoneModule = require(Parent.Actions.SetCurrentZone)
local SetControllerBarHeightModule = require(Parent.Actions.SetControllerBarHeight)
local DecrementControllerBarModule = require(Parent.Actions.DecrementControllerBar)
local IncrementControllerBarModule = require(Parent.Actions.IncrementControllerBar)
local NavigationReducerModule = require(script.navigationReducer)
local RespawnModule = require(script.respawn)
local InvitesModule = require(script.invites)
local GameInfoModule = require(script.gameInfo)
local ReportModule = require(script.report)
local FriendsModule = require(script.friends)
local DisplayOptionsModule = require(script.displayOptions)
local NativeClosePromptModule = require(script.nativeClosePrompt)
local VoiceStateModule = require(Parent.Parent.VoiceChat.Reducers.voiceState)
local ConstantsModule = require(Parent.Resources.Constants)
local ControlsModule = require(Parent.Resources.Controls)
local Methods = {
	[SetMenuOpenModule.name] = function(p1, p2)
		-- upvalues: Cryo (copy)
		return Cryo.Dictionary.join(p1, {
			isMenuOpen = p2.isMenuOpen,
			isMainPageMoreMenuOpen = if p2.isMenuOpen then nil else false,
			currentZone = if p1.isMenuOpen == p2.isMenuOpen then nil else 1
		})
	end,
	[SetMainPageMoreMenuOpenModule.name] = function(p1, p2)
		-- upvalues: Cryo (copy)
		return Cryo.Dictionary.join(p1, { isMainPageMoreMenuOpen = p2.isMainPageMoreMenuOpen })
	end,
	[StartLeavingGameModule.name] = function(p1, _)
		-- upvalues: Cryo (copy)
		return Cryo.Dictionary.join(p1, { leavingGame = true })
	end,
	[CancelLeavingGameModule.name] = function(p1, _)
		-- upvalues: Cryo (copy)
		return Cryo.Dictionary.join(p1, { leavingGame = false })
	end,
	[SetCurrentPageModule.name] = function(p1, p2)
		-- upvalues: Cryo (copy), ConstantsModule (copy)
		return Cryo.Dictionary.join(p1, {
			isMainPageMoreMenuOpen = false,
			menuPage = p2.newPage,
			currentZone = if p2.newPage == ConstantsModule.InitalPageKey then 0 else 1
		})
	end,
	[SetControlLayoutModule.name] = function(p1, p2)
		-- upvalues: Cryo (copy)
		return Cryo.Dictionary.join(p1, { controlLayout = p2.controlLayout })
	end,
	[SetScreenSizeModule.name] = function(p1, p2)
		-- upvalues: Cryo (copy)
		return Cryo.Dictionary.join(p1, { screenSize = p2.newScreenSize })
	end,
	[SetRespawningModule.name] = function(p1, p2)
		-- upvalues: Cryo (copy)
		return Cryo.Dictionary.join(p1, {
			isMainPageMoreMenuOpen = not p2.respawning and p1.isMainPageMoreMenuOpen
		})
	end,
	[SetCurrentZoneModule.name] = function(p1, p2)
		-- upvalues: Cryo (copy)
		return Cryo.Dictionary.join(p1, { currentZone = p2.zone })
	end,
	[SetControllerBarHeightModule.name] = function(p1, p2)
		-- upvalues: Cryo (copy)
		return Cryo.Dictionary.join(p1, { controllerBarHeight = p2.controllerBarHeight })
	end,
	[IncrementControllerBarModule.name] = function(p1, _)
		-- upvalues: Cryo (copy)
		return Cryo.Dictionary.join(p1, { controllerBarCount = p1.controllerBarCount + 1 })
	end,
	[DecrementControllerBarModule.name] = function(p1, _)
		-- upvalues: Cryo (copy)
		return Cryo.Dictionary.join(p1, { controllerBarCount = p1.controllerBarCount - 1 })
	end
}

return function(p1, p2)
	-- upvalues: ControlsModule (copy), ConstantsModule (copy), InvitesModule (copy), RespawnModule (copy), GameInfoModule (copy), FriendsModule (copy), DisplayOptionsModule (copy), NativeClosePromptModule (copy), Methods (copy), NavigationReducerModule (copy), VoiceStateModule (copy), ReportModule (copy)
	if p1 == nil then
		p1 = {
			isMenuOpen = false,
			leavingGame = false,
			currentZone = nil,
			voiceState = nil,
			recording = false,
			isMainPageMoreMenuOpen = false,
			controllerBarHeight = 0,
			controllerBarCount = 0,
			controlLayout = ControlsModule.ControlLayouts.KEYBOARD,
			menuPage = ConstantsModule.defaultPageKey,
			invites = InvitesModule(nil, p2),
			respawn = RespawnModule(nil, p2),
			gameInfo = GameInfoModule(nil, p2),
			friends = FriendsModule(nil, p2),
			displayOptions = DisplayOptionsModule(nil, p2),
			screenSize = Vector2.new(0, 0),
			nativeClosePrompt = NativeClosePromptModule(nil, p2)
		}
	end
	local Method = Methods[p2.type]
	
	if Method ~= nil then
		p1 = Method(p1, p2)
	end
	local NavigationReducerModuleResult = NavigationReducerModule(p1, p2)
	NavigationReducerModuleResult.respawn = RespawnModule(NavigationReducerModuleResult.respawn, p2)
	NavigationReducerModuleResult.invites = InvitesModule(NavigationReducerModuleResult.invites, p2)
	NavigationReducerModuleResult.voiceState = VoiceStateModule(NavigationReducerModuleResult.voiceState, p2)
	NavigationReducerModuleResult.gameInfo = GameInfoModule(NavigationReducerModuleResult.gameInfo, p2)
	NavigationReducerModuleResult.report = ReportModule(NavigationReducerModuleResult.report, p2)
	NavigationReducerModuleResult.friends = FriendsModule(NavigationReducerModuleResult.friends, p2)
	NavigationReducerModuleResult.displayOptions = DisplayOptionsModule(NavigationReducerModuleResult.displayOptions, p2)
	NavigationReducerModuleResult.nativeClosePrompt = NativeClosePromptModule(NavigationReducerModuleResult.nativeClosePrompt, p2)
	
	return NavigationReducerModuleResult
end