-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local EventIngestService = game:GetService("EventIngestService")
local CorePackages = game:GetService("CorePackages")
local CryoModule = require(CorePackages.Packages.Cryo)
local _ = require(CorePackages.Workspace.Packages.TnSAvatarIdentification)
local EventIngest = require(CorePackages.Workspace.Packages.Analytics).AnalyticsReporters.EventIngest
local Config = {
	EventType = { AvatarsIdentified = "ReportAnythingAvatarsIdentified" },
	Context = { LegacyMenu = "ReportAbuseLegacyMenu" }
}

local function _()
	return {
		previewBackCount = 0,
		previewAttachCount = 0,
		retakeCount = 0,
		retakeAbandon = false,
		highlightSceneCount = 0,
		annotationBackCount = 0,
		annotationPlaceCount = 0,
		annotationUndoCount = 0,
		annotationRedoCount = 0,
		annotationNext = false
	}
end

local Config1 = {
	previewBackCount = 0,
	previewAttachCount = 0,
	retakeCount = 0,
	retakeAbandon = false,
	highlightSceneCount = 0,
	annotationBackCount = 0,
	annotationPlaceCount = 0,
	annotationUndoCount = 0,
	annotationRedoCount = 0,
	annotationNext = false
}
local NewResult = nil

local function v9() --[[ Line: 51 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: NewResult (ref), EventIngest (copy), EventIngestService (copy)
	if not NewResult then
		NewResult = EventIngest.new(EventIngestService)
	end
	return NewResult
end

return {
	incrementPreviewBack = function()
		-- upvalues: Config1 (ref)
		local Config = Config1
		Config.previewBackCount += 1
	end,
	incrementPreviewAttach = function()
		-- upvalues: Config1 (ref)
		local Config = Config1
		Config.previewAttachCount += 1
	end,
	incrementRetake = function()
		-- upvalues: Config1 (ref)
		local Config = Config1
		Config.retakeCount += 1
	end,
	setRetakeAbandon = function()
		-- upvalues: Config1 (ref)
		Config1.retakeAbandon = true
	end,
	incrementHighlightScene = function()
		-- upvalues: Config1 (ref)
		local Config = Config1
		Config.highlightSceneCount += 1
	end,
	incrementAnnotationBack = function()
		-- upvalues: Config1 (ref)
		local Config = Config1
		Config.annotationBackCount += 1
	end,
	incrementAnnotationPlace = function()
		-- upvalues: Config1 (ref)
		local Config = Config1
		Config.annotationPlaceCount += 1
	end,
	incrementAnnotationUndo = function()
		-- upvalues: Config1 (ref)
		local Config = Config1
		Config.annotationUndoCount += 1
	end,
	incrementAnnotationRedo = function()
		-- upvalues: Config1 (ref)
		local Config = Config1
		Config.annotationRedoCount += 1
	end,
	setAnnotationNext = function()
		-- upvalues: Config1 (ref)
		Config1.annotationNext = true
	end,
	getAccumulatedParameters = function()
		-- upvalues: Config1 (ref)
		return Config1
	end,
	emitAvatarsIdentifiedStats = function(p1)
		-- upvalues: CryoModule (copy), NewResult (ref), EventIngest (copy), EventIngestService (copy), Config (copy), v9 (copy)
		local JoinResult = CryoModule.Dictionary.join(p1, { duration = p1.duration * 1000000 })
		v9():sendEventDeferred(Config.Context.LegacyMenu, Config.EventType.AvatarsIdentified, JoinResult)
	end,
	clear = function()
		-- upvalues: Config1 (ref)
		Config1 = {
			previewBackCount = 0,
			previewAttachCount = 0,
			retakeCount = 0,
			retakeAbandon = false,
			highlightSceneCount = 0,
			annotationBackCount = 0,
			annotationPlaceCount = 0,
			annotationUndoCount = 0,
			annotationRedoCount = 0,
			annotationNext = false
		}
	end
}