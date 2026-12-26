-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.2ms ]]

local SessionService = game:GetService("SessionService")
local CryoModule = require(game:GetService("CorePackages").Packages.Cryo)
local Module = {}
Module.__index = Module
Module.MenuContexts = {
	LegacyMenu = game:DefineFastString("ReportAnalyticsLegacyMenuContext", "ReportAbuseLegacyMenu"),
	LegacySentPage = game:DefineFastString("ReportAnalyticsLegacySentPageContext", "ReportAbuseLegacySentPage"),
	NewMenu = game:DefineFastString("ReportAnalyticsNewMenuContext", "ReportAbuseNewMenu")
}
Module.DiagCounters = {
	SuccessfulSubmissionTime = game:DefineFastString("ReportAnalyticsSuccessfulSubmissionTimeStat", "SuccessfulSubmissionTime"),
	AbandonedSubmissionTime = game:DefineFastString("ReportAnalyticsAbandonedSubmissionTimeStat", "AbandonedSubmissionTime"),
	SubmittedMethodOfAbuse = game:DefineFastString("ReportAnalyticsSubmittedMethodOfAbuseStat", "SubmittedMethodOfAbuse")
}
Module.ActionNames = {
	FieldChanged = game:DefineFastString("ReportAnalyticsFieldChanged", "FieldChanged"),
	FormSubmitted = game:DefineFastString("ReportAnalyticsFormSubmitted", "FormSubmitted"),
	FormAbandoned = game:DefineFastString("ReportAnalyticsFormAbandoned", "FormAbandoned"),
	ButtonActivated = game:DefineFastString("ReportAnalyticsButtonActivated", "ButtonActivated"),
	InGameAbuseReport = game:DefineFastString("ReportAnalyticsInGameAbuseReport", "InGameAbuseReport")
}
Module.SessionConstants = {
	StructuralIdentifier = { Level1 = "level1", AbuseReport = "AbuseReport" },
	Metadata = {
		EntryPoint = "entryPoint",
		DeleteOnGameLeave = "_deleteOnGameLeave"
	}
}

function Module.new(_eventStreamImpl, _diagImpl, _context)
	-- upvalues: Module (copy)
	assert(_context, "Base context needs to be provided to ReportAbuseAnalytics")
	local Data = {
		_eventStreamImpl = _eventStreamImpl,
		_diagImpl = _diagImpl,
		_context = _context
	}
	setmetatable(Data, Module)
	
	return Data
end

function Module:reportFormSubmitted(TimeToComplete, MethodOfAbuse, p1)
	-- upvalues: Module (copy), CryoModule (copy)
	local Text = self._context .. "_" .. Module.DiagCounters.SuccessfulSubmissionTime
	local Text1 = self._context .. "_" .. Module.DiagCounters.SubmittedMethodOfAbuse .. "_" .. MethodOfAbuse
	local JoinResult = CryoModule.Dictionary.join(p1 or {}, {
		timeToComplete = TimeToComplete,
		methodOfAbuse = MethodOfAbuse
	})
	self._diagImpl:reportStats(Text, TimeToComplete)
	self._diagImpl:reportCounter(Text1, 1)
	self._eventStreamImpl:sendEventDeferred(self._context, Module.ActionNames.FormSubmitted, JoinResult)
end

function Module:reportFormAbandoned(TimeToExit, p1)
	-- upvalues: Module (copy), CryoModule (copy)
	local Text = self._context .. "_" .. Module.DiagCounters.AbandonedSubmissionTime
	local JoinResult = CryoModule.Dictionary.join(p1 or {}, { timeToExit = TimeToExit })
	self._diagImpl:reportStats(Text, TimeToExit)
	self._eventStreamImpl:sendEventDeferred(self._context, Module.ActionNames.FormAbandoned, JoinResult)
end

function Module:reportAnalyticsFieldChanged(p1)
	-- upvalues: Module (copy)
	self._eventStreamImpl:sendEventDeferred(self._context, Module.ActionNames.FieldChanged, p1 or {})
end

function Module:reportButtonClick(p1)
	-- upvalues: Module (copy)
	self._eventStreamImpl:sendEventDeferred(self._context, Module.ActionNames.ButtonActivated, p1 or {})
end

function Module:reportInGameAbuseReportInteraction(p1)
	-- upvalues: Module (copy)
	local AbandonedSubmissionTime = Module.DiagCounters.AbandonedSubmissionTime
	
	if p1.interactionType == 1 then
		AbandonedSubmissionTime = Module.DiagCounters.SuccessfulSubmissionTime
		self._diagImpl:reportCounter(self._context .. "_" .. Module.DiagCounters.SubmittedMethodOfAbuse .. "_" .. p1.inferredTypeofabuseSelection, 1)
	end
	self._diagImpl:reportStats(self._context .. "_" .. AbandonedSubmissionTime, p1.timeSpentMs)
	self._eventStreamImpl:sendEventDeferred(self._context, Module.ActionNames.InGameAbuseReport, p1)
end

function Module:reportEventAndIncrement(Text, p1)
	self._diagImpl:reportCounter(self._context .. "_" .. Text, 1)
	self._eventStreamImpl:sendEventDeferred(self._context, Text, p1 or {})
end

function Module:startAbuseReportSession(Value)
	-- upvalues: SessionService (copy), Module (copy)
	if not SessionService:SessionExists(Module.SessionConstants.StructuralIdentifier.AbuseReport) then
		SessionService:SetSession(Module.SessionConstants.StructuralIdentifier.Level1, Module.SessionConstants.StructuralIdentifier.AbuseReport, Module.SessionConstants.StructuralIdentifier.AbuseReport)
	end
	if not SessionService:GetMetadata(Module.SessionConstants.StructuralIdentifier.AbuseReport, Module.SessionConstants.Metadata.EntryPoint) then
		SessionService:SetMetadata(Module.SessionConstants.StructuralIdentifier.AbuseReport, Module.SessionConstants.Metadata.EntryPoint, Value)
	end
	SessionService:SetMetadata(Module.SessionConstants.StructuralIdentifier.AbuseReport, Module.SessionConstants.Metadata.DeleteOnGameLeave, "True")
end

function Module:getAbuseReportSessionEntryPoint()
	-- upvalues: SessionService (copy), Module (copy)
	return if SessionService:SessionExists(Module.SessionConstants.StructuralIdentifier.AbuseReport) then SessionService:GetMetadata(Module.SessionConstants.StructuralIdentifier.AbuseReport, Module.SessionConstants.Metadata.EntryPoint) else ""
end

function Module:endAbuseReportSession()
	-- upvalues: SessionService (copy), Module (copy)
	if SessionService:SessionExists(Module.SessionConstants.StructuralIdentifier.AbuseReport) then
		SessionService:RemoveSession(Module.SessionConstants.StructuralIdentifier.AbuseReport)
	end
end

return Module