-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local MomentsCommonModule = require(MomentsCreation.Parent.MomentsCommon)
local _ = require(MomentsCreation.Types.CreationFlowTypes)
local TrimToolModule = require(MomentsCreation.Tools.trimTool)
local MusicToolModule = require(MomentsCreation.Tools.musicTool)
local TextToolModule = require(MomentsCreation.Tools.textTool)
local GenerateTextToolModule = require(MomentsCreation.Tools.generateTextTool)
local StickerToolModule = require(MomentsCreation.Tools.stickerTool)
local VoiceToolModule = require(MomentsCreation.Tools.voiceTool)
local GetFFlagMomentsStickerButtonFunction = MomentsCommonModule.Flags.GetFFlagMomentsStickerButton
local GetFFlagMomentsTTSAudioOverlayModule = require(MomentsCreation.Flags.GetFFlagMomentsTTSAudioOverlay)
local FFlagMomentsReframeToolModule = require(MomentsCreation.Flags.FFlagMomentsReframeTool)
local Module = {
	TrimToolModule,
	MusicToolModule,
	TextToolModule,
	GenerateTextToolModule
}

if GetFFlagMomentsStickerButtonFunction() then
	table.insert(Module, StickerToolModule)
end
if GetFFlagMomentsTTSAudioOverlayModule and game:GetEngineFeature("TextToSpeechPlatformPreview") then
	table.insert(Module, VoiceToolModule)
end
if FFlagMomentsReframeToolModule then
	table.insert(Module, require(MomentsCreation.Tools.reframeTool))
end
return Module