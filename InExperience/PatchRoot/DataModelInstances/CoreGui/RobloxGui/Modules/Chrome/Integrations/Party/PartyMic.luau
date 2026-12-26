-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local Players = game:GetService("Players")
local CrossExperienceVoiceModule = require(CorePackages.Workspace.Packages.CrossExperienceVoice)
local GetFFlagEnableCrossExpVoiceFunction = require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagEnableCrossExpVoice
local FFlagKeepSideSheetOpenBesideMenu = require(CorePackages.Workspace.Packages.SharedFlags).FFlagKeepSideSheetOpenBesideMenu
local ChromeModule = require(CorePackages.Workspace.Packages.Chrome)
local SideSheetOpenBehavior = ChromeModule.Enums.SideSheetOpenBehavior
local SideSheetPlacement = ChromeModule.Enums.SideSheetPlacement
local ServiceModule = require(Chrome.Service)
local ChromeUtilsModule = require(Chrome.ChromeShared.Service.ChromeUtils)
local PartyMicIconModule = require(Chrome.Integrations.Party.PartyMicIcon)
local ConstantsModule = require(Chrome.Integrations.Party.Constants)
local Signal = require(CorePackages.Workspace.Packages.AppCommonLib).Signal
local MappedSignal = ChromeUtilsModule.MappedSignal
local Default = CrossExperienceVoiceModule.CrossExperienceVoiceManager.default
local Enabled = nil
local v1 = false
local NewSignal = Signal.new()
local NewSignal1 = Signal.new()
NewSignal:connect(function(p1)
	-- upvalues: Enabled (ref)
	Enabled = p1
end)
NewSignal1:connect(function(p1)
	-- upvalues: v1 (ref)
	v1 = p1
end)
local NewMappedSignal = MappedSignal.new(NewSignal, function(): boolean
	-- upvalues: v1 (ref), Enabled (ref)
	return v1 and Enabled == false
end)

return if GetFFlagEnableCrossExpVoiceFunction() then ServiceModule:register({
	label = "CoreScripts.TopBar.Mic",
	id = ConstantsModule.TOGGLE_MIC_INTEGRATION_ID,
	sideSheetPlacement = SideSheetPlacement.Unibar,
	sideSheetOpenBehavior = if FFlagKeepSideSheetOpenBesideMenu then SideSheetOpenBehavior.CloseSheet else nil,
	isActivated = NewMappedSignal,
	activated = function()
		-- upvalues: Players (copy), v1 (ref), Enabled (ref), Default (copy)
		local UserId = Players and Players.LocalPlayer and Players.LocalPlayer.UserId or -1
		
		if UserId ~= -1 and v1 and Enabled ~= nil then
			if Enabled then
				Default:unmuteVoiceParticipant(UserId)
				
				return
			end
			Default:muteVoiceParticipant(UserId)
		end
	end,
	components = {
		Icon = function()
			-- upvalues: PartyMicIconModule (copy), NewSignal (copy), NewSignal1 (copy)
			return PartyMicIconModule({
				isLocalPlayerMutedSignal = NewSignal,
				isVoiceConnectedSignal = NewSignal1
			})
		end
	},
	initialAvailability = ServiceModule.AvailabilitySignal.Unavailable
}) else nil