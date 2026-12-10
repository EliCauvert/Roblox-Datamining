local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local ReactModule = require(Parent.React)
local ReframePanelModule = require(MomentsCreation.Components.Reframe.ReframePanel)
local _ = require(MomentsCreation.Types.CreationFlowTypes)
local CreateReframeSessionModule = require(MomentsCreation.Reframe.createReframeSession)
local IsDmrReadyModule = require(MomentsCreation.Capture.isDmrReady)

return {
	kind = "reframe",
	presentation = "Step",
	zIndex = 1,
	layout = "SidePanel",
	step = require(MomentsCreation.Enums.CreationFlowState).Reframe,
	cta = {
		localizationKey = "Feature.Moments.Reframe.Tool.Cta",
		order = 0,
		icon = require(Parent.BuilderIcons).Icon.FrameCamera
	},
	supportedCaptureTypes = { Enum.CaptureType.Video },
	isAvailable = function(p1)
		-- upvalues: IsDmrReadyModule (copy)
		return IsDmrReadyModule(p1.capture)
	end,
	createSession = function()
		-- upvalues: CreateReframeSessionModule (copy)
		return CreateReframeSessionModule()
	end,
	renderEditor = function(Controller, p1)
		-- upvalues: ReactModule (copy), ReframePanelModule (copy)
		return ReactModule.createElement(ReframePanelModule, {
			layoutOrder = 2,
			controller = Controller,
			placement = p1 or "Below"
		})
	end,
	toEdits = function(_)
		return {}
	end
}