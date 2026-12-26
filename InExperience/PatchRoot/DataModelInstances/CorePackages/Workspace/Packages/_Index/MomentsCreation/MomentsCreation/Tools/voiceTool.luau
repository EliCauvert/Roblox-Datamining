-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local BuilderIconsModule = require(Parent.BuilderIcons)
local MomentsCommonModule = require(Parent.MomentsCommon)
local ReactModule = require(Parent.React)
local EventNames = MomentsCommonModule.Analytics.EventNames
local CreationFlowStateModule = require(MomentsCreation.Enums.CreationFlowState)
local _ = require(MomentsCreation.Types.CreationFlowTypes)
local CreateEditSessionModule = require(MomentsCreation.Stores.createEditSession)
local VoiceEditorModule = require(MomentsCreation.Components.Voice.VoiceEditor)
local VoicePreviewLayerModule = require(MomentsCreation.Components.Voice.VoicePreviewLayer)

return {
	kind = "voice",
	presentation = "Step",
	zIndex = 4,
	step = CreationFlowStateModule.Voice,
	cta = {
		localizationKey = "Feature.Moments.Action.AddVoice",
		order = 4,
		commitRequiresEdit = true,
		icon = BuilderIconsModule.Icon.FiveVerticalLinesWave,
		analyticsEvent = EventNames.EditingFlowVoiceButtonPressed,
		commitAnalyticsEvent = EventNames.EditingFlowVoiceDoneButtonPressed,
		cancelAnalyticsEvent = EventNames.EditingFlowVoiceDeleteChangePressed
	},
	supportedCaptureTypes = { Enum.CaptureType.Video },
	createSession = function()
		-- upvalues: CreateEditSessionModule (copy)
		return CreateEditSessionModule()
	end,
	renderEditor = function(Controller)
		-- upvalues: ReactModule (copy), VoiceEditorModule (copy)
		return ReactModule.createElement(VoiceEditorModule, { layoutOrder = 2, controller = Controller })
	end,
	renderPreviewLayer = function(Controller, Ctx)
		-- upvalues: ReactModule (copy), VoicePreviewLayerModule (copy)
		return ReactModule.createElement(VoicePreviewLayerModule, { zIndex = 4, controller = Controller, ctx = Ctx })
	end,
	toEdits = function(Tts)
		return if Tts == nil or Tts.text == "" then {} else { tts = Tts }
	end
}