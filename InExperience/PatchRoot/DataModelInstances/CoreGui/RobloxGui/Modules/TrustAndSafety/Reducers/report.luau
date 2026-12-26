-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.4ms ]]

local CorePackages = game:GetService("CorePackages")
local CryoModule = require(CorePackages.Packages.Cryo)
local RoduxModule = require(CorePackages.Packages.Rodux)
local Parent = script.Parent.Parent
local OpenReportMenuModule = require(Parent.Actions.OpenReportMenu)
local CloseReportMenuModule = require(Parent.Actions.CloseReportMenu)
local _ = require(Parent.Actions.OpenReportDialog)
local _ = require(Parent.Actions.OpenCategoryMenu)
local SelectReportCategoryModule = require(Parent.Actions.SelectReportCategory)
local OpenReportSentDialogModule = require(Parent.Actions.OpenReportSentDialog)
local _ = require(Parent.Actions.CloseReportSentDialog)
local SelectReportListingModule = require(Parent.Actions.SelectReportListing)
local SetVoiceReportingFlowModule = require(Parent.Actions.SetVoiceReportingFlow)
local BeginReportFlowModule = require(Parent.Actions.BeginReportFlow)
local EndReportFlowModule = require(Parent.Actions.EndReportFlow)
local NavigateBackModule = require(Parent.Actions.NavigateBack)
local ConstantsModule = require(Parent.Resources.Constants)

return RoduxModule.createReducer({
	voiceReportingFlowEnabled = true,
	targetPlayer = nil,
	beginningTimestamp = 0,
	currentPage = ConstantsModule.Page.None,
	history = {},
	reportType = ConstantsModule.ReportType.Any,
	beginningReportType = ConstantsModule.ReportType.Any,
	reportCategory = ConstantsModule.Category.None,
	sortedUserIds = {}
}, {
	[EndReportFlowModule.name] = function(p1, _)
		-- upvalues: CryoModule (copy), ConstantsModule (copy)
		return CryoModule.Dictionary.join(p1, {
			history = {},
			currentPage = ConstantsModule.Page.None,
			targetPlayer = CryoModule.None,
			reportType = ConstantsModule.ReportType.Any
		})
	end,
	[BeginReportFlowModule.name] = function(p1, p2)
		-- upvalues: ConstantsModule (copy), CryoModule (copy)
		local Data = {
			reportCategory = ConstantsModule.Category.None,
			beginningTimestamp = workspace:GetServerTimeNow(),
			sortedUserIds = {},
			history = { ConstantsModule.Page.None }
		}
		
		if p2.reportType == ConstantsModule.ReportType.Place then
			return CryoModule.Dictionary.join(p1, Data, {
				reportType = p2.reportType,
				beginningReportType = p2.reportType,
				currentPage = ConstantsModule.Page.ReportForm,
				targetPlayer = CryoModule.None
			})
		elseif p2.reportType == ConstantsModule.ReportType.Player then
			return CryoModule.Dictionary.join(p1, Data, {
				reportType = p2.reportType,
				beginningReportType = p2.reportType,
				targetPlayer = p2.targetPlayer,
				currentPage = if p1.voiceReportingFlowEnabled then ConstantsModule.Page.Category else ConstantsModule.Page.ReportForm
			})
		else
			return CryoModule.Dictionary.join(p1, Data, {
				reportType = ConstantsModule.ReportType.Any,
				beginningReportType = ConstantsModule.ReportType.Any,
				targetPlayer = CryoModule.None,
				currentPage = if p1.voiceReportingFlowEnabled then ConstantsModule.Page.Category else ConstantsModule.Page.Listing
			})
		end
	end,
	[NavigateBackModule.name] = function(p1, _)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p1, {
			history = CryoModule.List.removeIndex(p1.history, #p1.history),
			currentPage = p1.history[#p1.history] or p1.currentPage
		})
	end,
	[SelectReportCategoryModule.name] = function(p1, p2)
		-- upvalues: ConstantsModule (copy), CryoModule (copy)
		local IsReportCategoryMatch = p2.reportCategory == ConstantsModule.Category.Experience
		local IsBeginningReportTypeMatch = p1.beginningReportType == ConstantsModule.ReportType.Player
		local Listing = ConstantsModule.Page.Listing
		local ReportType = p1.reportType
		
		if IsReportCategoryMatch or IsBeginningReportTypeMatch then
			Listing = ConstantsModule.Page.ReportForm
			
			if IsReportCategoryMatch then
				ReportType = ConstantsModule.ReportType.Place
			end
		end
		return CryoModule.Dictionary.join(p1, {
			history = CryoModule.List.join(p1.history, { p1.currentPage }),
			currentPage = Listing,
			reportType = ReportType,
			reportCategory = p2.reportCategory
		})
	end,
	[SelectReportListingModule.name] = function(p1, p2)
		-- upvalues: CryoModule (copy), ConstantsModule (copy)
		return CryoModule.Dictionary.join(p1, {
			sortedUserIds = CryoModule.List.join(p2.sortedUserIds or {}, {}),
			history = CryoModule.List.join(p1.history, { p1.currentPage }),
			currentPage = ConstantsModule.Page.ReportForm,
			reportType = p2.reportType,
			targetPlayer = p2.targetPlayer or CryoModule.None
		})
	end,
	[OpenReportMenuModule.name] = function(p1, _)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p1, { isReportMenuOpen = true })
	end,
	[CloseReportMenuModule.name] = function(p1, _)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p1, { isReportMenuOpen = false })
	end,
	[OpenReportSentDialogModule.name] = function(p1, p2)
		-- upvalues: CryoModule (copy), ConstantsModule (copy)
		return CryoModule.Dictionary.join(p1, {
			currentPage = ConstantsModule.Page.ReportSent,
			reportType = p2.reportType,
			targetPlayer = p2.targetPlayer or CryoModule.None
		})
	end,
	[SetVoiceReportingFlowModule.name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p1, { voiceReportingFlowEnabled = p2.enable })
	end
})