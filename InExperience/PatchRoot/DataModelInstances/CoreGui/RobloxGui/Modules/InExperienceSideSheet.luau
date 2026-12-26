-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local InExperienceSideSheetModule = require(game:GetService("CorePackages").Workspace.Packages.InExperienceSideSheet)
local VoiceStateContextModule = require(RobloxGui.Modules.VoiceChat.VoiceStateContext)
local ChatSelectorModule = require(RobloxGui.Modules.ChatSelector)
local TopBarModule = require(RobloxGui.Modules.TopBar)
local SideSheetTraversalButtonContainerModule = if InExperienceSideSheetModule.Flags.FFlagMoveTraversalButtonToSideSheet then require(script.SideSheetTraversalButtonContainer) else nil

local function createSideSheet()
	-- upvalues: InExperienceSideSheetModule (copy), VoiceStateContextModule (copy), ChatSelectorModule (copy), SideSheetTraversalButtonContainerModule (copy), TopBarModule (copy)
	return InExperienceSideSheetModule.createSideSheet({ VoiceStateContextModule.Provider }, {
		ChatSelector = ChatSelectorModule,
		TraversalButton = SideSheetTraversalButtonContainerModule
	}, TopBarModule.store)
end

local v1 = nil

if InExperienceSideSheetModule.Flags.FIntSideSheetLoadBehavior == InExperienceSideSheetModule.Constants.SideSheetLoadBehavior.Startup then
	v1 = createSideSheet()
	
	return v1
else
	InExperienceSideSheetModule.scheduleSideSheetCreation(createSideSheet)
	
	return v1
end