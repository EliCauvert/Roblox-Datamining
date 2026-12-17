local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local SharedFlagsModule = require(MomentsCreation.Parent.SharedFlags)
local _ = require(MomentsCreation.Types.CreationFlowTypes)
local StickerToolModule = require(MomentsCreation.Tools.stickerTool)
local VoiceToolModule = require(MomentsCreation.Tools.voiceTool)
local FFlagMomentsReframeTool = SharedFlagsModule.FFlagMomentsReframeTool
local DefaultCreationToolsModule = {
	require(MomentsCreation.Tools.trimTool),
	require(MomentsCreation.Tools.musicTool),
	require(MomentsCreation.Tools.textTool),
	(require(MomentsCreation.Tools.generateTextTool))
}

if SharedFlagsModule.FFlagMomentsStickerButton then
	table.insert(DefaultCreationToolsModule, StickerToolModule)
end
if SharedFlagsModule.FFlagMomentsTTSAudioOverlay and game:GetEngineFeature("TextToSpeechPlatformPreview") then
	table.insert(DefaultCreationToolsModule, VoiceToolModule)
end
if FFlagMomentsReframeTool then
	table.insert(DefaultCreationToolsModule, require(MomentsCreation.Tools.reframeTool))
end
return DefaultCreationToolsModule