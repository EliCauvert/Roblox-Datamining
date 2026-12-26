-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local BuilderIconsModule = require(Parent.BuilderIcons)
local ReactModule = require(Parent.React)
local CreationFlowStateModule = require(MomentsCreation.Enums.CreationFlowState)
local ReframePanelModule = require(MomentsCreation.Components.Reframe.ReframePanel)
local _ = require(MomentsCreation.Types.CreationFlowTypes)
local CreateReframeSessionModule = require(MomentsCreation.Reframe.createReframeSession)
local IsDmrReadyModule = require(MomentsCreation.Capture.isDmrReady)

return {
	kind = "reframe",
	presentation = "Step",
	zIndex = 1,
	layout = "SidePanel",
	step = CreationFlowStateModule.Reframe,
	cta = {
		localizationKey = "Feature.Moments.Reframe.Tool.Cta",
		order = 0,
		icon = BuilderIconsModule.Icon.FrameCamera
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