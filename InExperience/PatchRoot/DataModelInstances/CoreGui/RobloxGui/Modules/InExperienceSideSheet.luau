local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local InExperienceSideSheetModule = require(game:GetService("CorePackages").Workspace.Packages.InExperienceSideSheet)
local VoiceStateContextModule = require(RobloxGui.Modules.VoiceChat.VoiceStateContext)
local ChatSelectorModule = require(RobloxGui.Modules.ChatSelector)
local TopBarModule = require(RobloxGui.Modules.TopBar)

local function createSideSheet()
	-- upvalues: InExperienceSideSheetModule (copy), VoiceStateContextModule (copy), ChatSelectorModule (copy), TopBarModule (copy)
	return InExperienceSideSheetModule.createSideSheet({ VoiceStateContextModule.Provider }, { ChatSelector = ChatSelectorModule }, TopBarModule.store)
end

local v1 = nil

if InExperienceSideSheetModule.Flags.FIntSideSheetLoadBehavior == InExperienceSideSheetModule.Constants.SideSheetLoadBehavior.Startup then
	v1 = createSideSheet()
	
	return v1
else
	InExperienceSideSheetModule.scheduleSideSheetCreation(createSideSheet)
	
	return v1
end