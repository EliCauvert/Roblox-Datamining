local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local _ = require(MomentsCreation.Types.CreationFlowTypes)
local StickerToolModule = require(MomentsCreation.Tools.stickerTool)
local VoiceToolModule = require(MomentsCreation.Tools.voiceTool)
local GetFFlagMomentsTTSAudioOverlayModule = require(MomentsCreation.Flags.GetFFlagMomentsTTSAudioOverlay)
local FFlagMomentsReframeToolModule = require(MomentsCreation.Flags.FFlagMomentsReframeTool)
local DefaultCreationToolsModule = {
	require(MomentsCreation.Tools.trimTool),
	require(MomentsCreation.Tools.musicTool),
	require(MomentsCreation.Tools.textTool),
	(require(MomentsCreation.Tools.generateTextTool))
}

if require(MomentsCreation.Parent.MomentsCommon).Flags.GetFFlagMomentsStickerButton() then
	table.insert(DefaultCreationToolsModule, StickerToolModule)
end
if GetFFlagMomentsTTSAudioOverlayModule and game:GetEngineFeature("TextToSpeechPlatformPreview") then
	table.insert(DefaultCreationToolsModule, VoiceToolModule)
end
if FFlagMomentsReframeToolModule then
	table.insert(DefaultCreationToolsModule, require(MomentsCreation.Tools.reframeTool))
end
return DefaultCreationToolsModule