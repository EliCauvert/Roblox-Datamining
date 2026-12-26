-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.0ms ]]

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local DashModule = require(Parent.Dash)
local ReactModule = require(Parent.React)
local AbuseReportAnalyticsContextModule = require(GenericAbuseReporting.BeduiV2.Analytics.AbuseReportAnalyticsContext)
local AnalyticsServiceModule = require(GenericAbuseReporting.BeduiV2.Analytics.analyticsService)
local _ = require(script.Parent.AbuseSheetFlowTypes)
local CommentNodeModule = require(GenericAbuseReporting.BeduiV2.Components.Nodes.CommentNode)
local ConfirmationNodeModule = require(GenericAbuseReporting.BeduiV2.Components.Nodes.ConfirmationNode)
local ListNodeV2Module = require(GenericAbuseReporting.BeduiV2.Components.Nodes.ListNodeV2)
local ParagraphNodeModule = require(GenericAbuseReporting.BeduiV2.Components.Nodes.ParagraphNode)
local ReviewNodeModule = require(GenericAbuseReporting.BeduiV2.Components.Nodes.ReviewNode)
local TabListNodeModule = require(GenericAbuseReporting.BeduiV2.Components.Nodes.TabListNode)
local TelemetryEventType = AnalyticsServiceModule.TelemetryEventType
local UseAbuseReportAnalyticsFunction = AbuseReportAnalyticsContextModule.useAbuseReportAnalytics
local FFlagSupportSubmissionOnAllReportNodes = require(Parent.SharedFlags).FFlagSupportSubmissionOnAllReportNodes
local FFlagAbuseReportInExpPlayerListV3 = require(Parent.SharedFlags).FFlagAbuseReportInExpPlayerListV3
local FFlagAbuseReportImproveErrorEventsModule = require(GenericAbuseReporting.Flags.FFlagAbuseReportImproveErrorEvents)
local FFlagAbuseReportListTabsV6Module = require(GenericAbuseReporting.Flags.FFlagAbuseReportListTabsV6)

return ReactModule.memo(function(p1)
	-- upvalues: UseAbuseReportAnalyticsFunction (copy), ReactModule (copy), ListNodeV2Module (copy), DashModule (copy), FFlagAbuseReportListTabsV6Module (copy), TabListNodeModule (copy), CommentNodeModule (copy), ConfirmationNodeModule (copy), FFlagSupportSubmissionOnAllReportNodes (copy), ParagraphNodeModule (copy), ReviewNodeModule (copy), GenericAbuseReporting (copy), FFlagAbuseReportInExpPlayerListV3 (copy), TelemetryEventType (copy), FFlagAbuseReportImproveErrorEventsModule (copy)
	local SendEventFunction: (any) -> () = UseAbuseReportAnalyticsFunction().sendEvent
	
	if p1.node.type == "list" then
		local StoreEntry = if p1.store then p1.store[p1.node.storeAs] else nil
		
		return ReactModule.createElement(ListNodeV2Module, DashModule.join(p1.node, {
			initialValue = if type(StoreEntry) == "table" then StoreEntry.id else nil,
			isSubmitting = p1.isSubmitting,
			onNext = function(_, p2)
				-- upvalues: p1 (copy)
				if p1.onNext then
					p1.onNext({
						store = if p1.node.storeAs then { [p1.node.storeAs] = p2 } else {}
					})
				end
			end
		}))
	elseif FFlagAbuseReportListTabsV6Module and p1.node.type == "tabList" then
		local StoreEntry = if p1.store then p1.store[p1.node.storeAs] else nil
		
		return ReactModule.createElement(TabListNodeModule, DashModule.join(p1.node, {
			initialValue = if type(StoreEntry) == "table" then StoreEntry.id else nil,
			isSubmitting = p1.isSubmitting,
			onNext = function(_, p2)
				-- upvalues: p1 (copy)
				if p1.onNext then
					p1.onNext({
						store = if p1.node.storeAs then { [p1.node.storeAs] = p2 } else {}
					})
				end
			end
		}))
	elseif p1.node.type == "comment" then
		return ReactModule.createElement(CommentNodeModule, DashModule.join(p1.node, {
			initialValue = if p1.store then p1.store[p1.node.storeAs] else nil,
			isSubmitting = p1.isSubmitting,
			onNext = function(p2)
				-- upvalues: p1 (copy)
				if p1.onNext then
					p1.onNext({
						store = if p1.node.storeAs then { [p1.node.storeAs] = p2 } else {}
					})
				end
			end
		}))
	elseif p1.node.type == "confirmation" then
		return ReactModule.createElement(ConfirmationNodeModule, DashModule.join(p1.node, {
			isSubmitting = if FFlagSupportSubmissionOnAllReportNodes then p1.isSubmitting else nil,
			onNext = p1.onNext and function()
				-- upvalues: p1 (copy)
				p1.onNext({})
			end or nil
		}))
	elseif p1.node.type == "paragraph" then
		return ReactModule.createElement(ParagraphNodeModule, DashModule.join(p1.node, {
			isSubmitting = if FFlagSupportSubmissionOnAllReportNodes then p1.isSubmitting else nil,
			onNext = p1.onNext and function()
				-- upvalues: p1 (copy)
				p1.onNext({})
			end or nil
		}))
	elseif p1.node.type == "review" then
		return ReactModule.createElement(ReviewNodeModule, DashModule.join(p1.node, {
			isSubmitting = if FFlagSupportSubmissionOnAllReportNodes then p1.isSubmitting else nil,
			onNext = p1.onNext and function()
				-- upvalues: p1 (copy)
				p1.onNext({})
			end or nil
		}))
	elseif p1.node.type == "inExpChatSelection" then
		local StoreEntry = if p1.store then p1.store[p1.node.storeAs] else nil
		
		return ReactModule.createElement(require(GenericAbuseReporting.BeduiV2.Components.Nodes.InExpChatSelectionNode), DashModule.join(p1.node, {
			initialValue = if type(StoreEntry) == "table" then StoreEntry.id else nil,
			isSubmitting = p1.isSubmitting,
			goBack = p1.goBack,
			onNext = function(_, p2)
				-- upvalues: p1 (copy)
				if p1.onNext then
					p1.onNext({
						store = if p1.node.storeAs then { [p1.node.storeAs] = p2 } else {}
					})
				end
			end
		}))
	elseif p1.node.type == "inExpConfirmation" then
		return ReactModule.createElement(require(GenericAbuseReporting.BeduiV2.Components.Nodes.InExpConfirmationNode), DashModule.join(p1.node, {
			isSubmitting = p1.isSubmitting,
			onNext = p1.onNext and function(p2)
				-- upvalues: p1 (copy)
				p1.onNext({
					store = if p1.node.storeAs then {
						[p1.node.storeAs.didBlockUser] = p2.didBlockUser,
						[p1.node.storeAs.didMuteUser] = p2.didMuteUser
					} else {}
				})
			end or nil
		}))
	elseif p1.node.type == "inExpSceneSelection" then
		return ReactModule.createElement(require(GenericAbuseReporting.BeduiV2.Components.Nodes.InExpSceneSelectionNode), DashModule.join(p1.node, {
			onNext = if p1.onNext then function()
				-- upvalues: p1 (copy)
				p1.onNext({})
			end else nil,
			onFailure = p1.onFailure,
			goBack = p1.goBack,
			onExternalSubmit = p1.onExternalSubmit
		}))
	elseif FFlagAbuseReportInExpPlayerListV3 and p1.node.type == "inExpUserSelection" then
		local StoreEntry = if p1.store then p1.store[p1.node.storeAs] else nil
		
		return ReactModule.createElement(require(GenericAbuseReporting.BeduiV2.Components.Nodes.InExpUserSelectionNode), DashModule.join(p1.node, {
			initialValue = if type(StoreEntry) == "table" then StoreEntry.id else nil,
			isSubmitting = p1.isSubmitting,
			onNext = if p1.onNext then function(_, p2)
				-- upvalues: p1 (copy)
				if p1.onNext then
					p1.onNext({
						store = if p1.node.storeAs then { [p1.node.storeAs] = p2 } else {}
					})
				end
			end else nil,
			goBack = p1.goBack
		}))
	else
		SendEventFunction({
			sub_event_type = TelemetryEventType.Error,
			error_detail = if FFlagAbuseReportImproveErrorEventsModule then {
				error_message = "Unknown node type",
				error_metadata = { node_type = tostring(p1.node.type) }
			} else { error_message = `Unknown node type: {p1.node.type}` }
		})
		
		return ReactModule.createElement(ReactModule.Fragment)
	end
end)