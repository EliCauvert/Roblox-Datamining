local SocialCards = script:FindFirstAncestor("SocialCards")
local Parent = SocialCards.Parent
local FoundationModule = require(Parent.Foundation)
local FFlagFriendsCallingDebugTraceLuaModule = require(Parent.FriendsCalling.FFlagFriendsCallingDebugTraceLua)
local GetFriendsCallingStoreModule = require(Parent.FriendsCalling.GetFriendsCallingStore)
local LogFriendsCallingTelemetryModule = require(Parent.FriendsCalling.logFriendsCallingTelemetry)
local FriendsCallingTelemetryEventModule = require(Parent.FriendsCalling.FriendsCallingTelemetryEvent)
local FriendsCallingTelemetryEventTypeModule = require(Parent.FriendsCalling.FriendsCallingTelemetryEventType)
local FriendsCallingTelemetrySurfaceModule = require(Parent.FriendsCalling.FriendsCallingTelemetrySurface)
local ReactModule = require(Parent.React)
local NewResult = require(Parent.Loggers).Logger:new(script.Name)
local Icon = FoundationModule.Icon
local IconSize = FoundationModule.Enums.IconSize
local Text = FoundationModule.Text
local View = FoundationModule.View
local UseTokensFunction = FoundationModule.Hooks.useTokens
local CallCardStatusModule = require(SocialCards.Components.CallCard.CallCardStatus)
local CallDetailsDialogModule = require(SocialCards.Components.CallCard.CallDetailsDialog)
local MapCallCardModule = require(SocialCards.Components.CallCard.mapCallCard)
local ParseCallCardModule = require(SocialCards.Components.CallCard.parseCallCard)
local RingingIndicatorModule = require(SocialCards.Components.CallCard.RingingIndicator)
local UseCallCardModule = require(SocialCards.Components.CallCard.useCallCard)
local FriendsCallingService = game:GetService("FriendsCallingService")
local _UDim = UDim.new(0, 20)

return function(p1)
	-- upvalues: UseTokensFunction (copy), ReactModule (copy), ParseCallCardModule (copy), UseCallCardModule (copy), FFlagFriendsCallingDebugTraceLuaModule (copy), LogFriendsCallingTelemetryModule (copy), FriendsCallingTelemetrySurfaceModule (copy), FriendsCallingTelemetryEventModule (copy), FriendsCallingTelemetryEventTypeModule (copy), GetFriendsCallingStoreModule (copy), FriendsCallingService (copy), NewResult (copy), MapCallCardModule (copy), CallCardStatusModule (copy), View (copy), _UDim (copy), Icon (copy), IconSize (copy), Text (copy), RingingIndicatorModule (copy), CallDetailsDialogModule (copy)
	local UseTokensResult = UseTokensFunction()
	local UseCallCardModuleResult, UseCallCardModuleResult2, UseCallCardModuleResult3, UseCallCardModuleResult4, UseCallCardModuleResult5 = UseCallCardModule((ReactModule.useMemo(function()
		-- upvalues: ParseCallCardModule (upval), p1 (copy)
		return ParseCallCardModule.parseMessageCard({
			call_id = p1.call_id,
			duration_seconds = p1.duration_seconds,
			enable_join = p1.enable_join,
			is_initiator = p1.is_initiator,
			status = p1.status
		})
	end, {
		p1.call_id,
		p1.duration_seconds,
		p1.enable_join,
		p1.is_initiator,
		p1.status
	})))
	local CallId = UseCallCardModuleResult.callId
	local ConversationId = p1.conversationId
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: FFlagFriendsCallingDebugTraceLuaModule (upval), LogFriendsCallingTelemetryModule (upval), FriendsCallingTelemetrySurfaceModule (upval), FriendsCallingTelemetryEventModule (upval), FriendsCallingTelemetryEventTypeModule (upval), CallId (copy), GetFriendsCallingStoreModule (upval)
		if FFlagFriendsCallingDebugTraceLuaModule then
			LogFriendsCallingTelemetryModule(FriendsCallingTelemetrySurfaceModule.CallCard, FriendsCallingTelemetryEventModule.UserExpandPip, FriendsCallingTelemetryEventTypeModule.UserAction, CallId)
		end
		GetFriendsCallingStoreModule(false).expand()
	end, if FFlagFriendsCallingDebugTraceLuaModule then { CallId } else {})
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy), FFlagFriendsCallingDebugTraceLuaModule (upval), LogFriendsCallingTelemetryModule (upval), FriendsCallingTelemetrySurfaceModule (upval), FriendsCallingTelemetryEventModule (upval), FriendsCallingTelemetryEventTypeModule (upval), CallId (copy), FriendsCallingService (upval)
		UseStateResult2(false)
		
		if FFlagFriendsCallingDebugTraceLuaModule then
			LogFriendsCallingTelemetryModule(FriendsCallingTelemetrySurfaceModule.CallCard, FriendsCallingTelemetryEventModule.UserAnswerCall, FriendsCallingTelemetryEventTypeModule.UserAction, CallId)
		end
		local Success, Result = pcall(function()
			-- upvalues: FriendsCallingService (upval), CallId (upval)
			FriendsCallingService:AnswerCall(CallId)
		end)
		
		if not Success and FFlagFriendsCallingDebugTraceLuaModule then
			LogFriendsCallingTelemetryModule(FriendsCallingTelemetrySurfaceModule.CallCard, FriendsCallingTelemetryEventModule.UserAnswerCallFailed, FriendsCallingTelemetryEventTypeModule.Error, CallId, { error = tostring(Result) })
		end
	end, { CallId })
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy), FriendsCallingService (upval), CallId (copy)
		UseStateResult2(false)
		pcall(function()
			-- upvalues: FriendsCallingService (upval), CallId (upval)
			FriendsCallingService:EndCall(CallId, "LuaEndAction")
		end)
	end, { CallId })
	local UseResult3 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy), FFlagFriendsCallingDebugTraceLuaModule (upval), LogFriendsCallingTelemetryModule (upval), FriendsCallingTelemetrySurfaceModule (upval), FriendsCallingTelemetryEventModule (upval), FriendsCallingTelemetryEventTypeModule (upval), ConversationId (copy), FriendsCallingService (upval), NewResult (upval)
		UseStateResult2(false)
		
		if FFlagFriendsCallingDebugTraceLuaModule then
			LogFriendsCallingTelemetryModule(FriendsCallingTelemetrySurfaceModule.CallCard, FriendsCallingTelemetryEventModule.UserStartCall, FriendsCallingTelemetryEventTypeModule.UserAction, nil, { conversationId = ConversationId })
		end
		local Success, Result = pcall(function()
			-- upvalues: FriendsCallingService (upval), ConversationId (upval)
			FriendsCallingService:StartCall({ conversationId = ConversationId })
		end)
		
		if not Success then
			if FFlagFriendsCallingDebugTraceLuaModule then
				LogFriendsCallingTelemetryModule(FriendsCallingTelemetrySurfaceModule.CallCard, FriendsCallingTelemetryEventModule.UserStartCallFailed, FriendsCallingTelemetryEventTypeModule.Error, nil, {
					conversationId = ConversationId,
					error = tostring(Result)
				})
			end
			NewResult:debug("FriendsCallingService:StartCall failed: {}", Result)
		end
	end, { ConversationId })
	local UseResult4 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(true)
	end, {})
	local UseResult5 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(false)
	end, {})
	
	if FFlagFriendsCallingDebugTraceLuaModule then
		ReactModule.useEffect(function()
			-- upvalues: LogFriendsCallingTelemetryModule (upval), FriendsCallingTelemetrySurfaceModule (upval), FriendsCallingTelemetryEventModule (upval), FriendsCallingTelemetryEventTypeModule (upval), CallId (copy), UseCallCardModuleResult5 (copy), UseCallCardModuleResult4 (copy), UseCallCardModuleResult (copy)
			LogFriendsCallingTelemetryModule(FriendsCallingTelemetrySurfaceModule.CallCard, FriendsCallingTelemetryEventModule.CallCardRendered, FriendsCallingTelemetryEventTypeModule.CheckPoint, CallId, {
				cardSource = UseCallCardModuleResult5,
				liveStatus = if UseCallCardModuleResult4 == nil then "none" else UseCallCardModuleResult4,
				status = UseCallCardModuleResult.status
			})
		end, {
			CallId,
			UseCallCardModuleResult.status,
			UseCallCardModuleResult5,
			UseCallCardModuleResult4
		})
	end
	local MapCallCardModuleResult = MapCallCardModule(UseCallCardModuleResult, if UseCallCardModuleResult3 and UseCallCardModuleResult2 == nil then UseResult1 else nil, if UseCallCardModuleResult2 == nil then UseResult3 else nil, if UseCallCardModuleResult3 then UseResult else nil)
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(false)
	end, {
		CallId,
		UseCallCardModuleResult.status,
		UseCallCardModuleResult2
	})
	local OnActivated: () -> () = if UseCallCardModuleResult.status == CallCardStatusModule.Ongoing then MapCallCardModuleResult.onActivated else UseResult4
	
	if FFlagFriendsCallingDebugTraceLuaModule and MapCallCardModuleResult.onActivated ~= nil and OnActivated ~= nil then
		OnActivated = function()
			-- upvalues: OnActivated (copy), UseResult4 (copy), UseResult1 (copy), UseResult (copy), LogFriendsCallingTelemetryModule (upval), FriendsCallingTelemetrySurfaceModule (upval), FriendsCallingTelemetryEventModule (upval), FriendsCallingTelemetryEventTypeModule (upval), CallId (copy), UseCallCardModuleResult5 (copy), ConversationId (copy), MapCallCardModuleResult (copy), UseCallCardModuleResult (copy), UseCallCardModuleResult3 (copy), UseCallCardModuleResult2 (copy), UseCallCardModuleResult4 (copy)
			LogFriendsCallingTelemetryModule(FriendsCallingTelemetrySurfaceModule.CallCard, FriendsCallingTelemetryEventModule.UserCallCardClicked, FriendsCallingTelemetryEventTypeModule.UserAction, CallId, {
				branch = if OnActivated == UseResult4 then "openDialog" elseif OnActivated == UseResult1 then "answer" elseif OnActivated == UseResult then "expand" else "startCall",
				cardSource = UseCallCardModuleResult5,
				conversationId = ConversationId,
				description = MapCallCardModuleResult.description,
				durationSeconds = UseCallCardModuleResult.durationSeconds,
				enableJoin = UseCallCardModuleResult.enableJoin,
				hasLocalCall = UseCallCardModuleResult3,
				hasOtherCall = UseCallCardModuleResult2 ~= nil,
				isInitiator = UseCallCardModuleResult.isInitiator,
				isRinging = MapCallCardModuleResult.isRinging,
				liveStatus = if UseCallCardModuleResult4 == nil then "none" else UseCallCardModuleResult4,
				status = UseCallCardModuleResult.status,
				title = MapCallCardModuleResult.title
			})
			OnActivated()
		end
	end
	return ReactModule.createElement(View, {
		tag = "row align-y-center gap-small auto-y padding-x-medium padding-y-small bg-shift-400",
		Size = UDim2.fromOffset(200, 0),
		cornerRadius = _UDim,
		onActivated = if MapCallCardModuleResult.onActivated == nil then nil else OnActivated,
		testId = p1.testId
	}, {
		Icon = ReactModule.createElement(Icon, {
			LayoutOrder = 1,
			name = MapCallCardModuleResult.icon,
			size = IconSize.Large,
			style = UseTokensResult.Color.Content.Muted
		}),
		Content = ReactModule.createElement(View, { LayoutOrder = 2, tag = "col fill auto-y" }, {
			Title = ReactModule.createElement(Text, {
				LayoutOrder = 1,
				tag = "size-full-0 auto-y text-title-medium text-no-wrap text-align-x-left text-truncate-end content-emphasis",
				Text = MapCallCardModuleResult.title
			}),
			Status = if MapCallCardModuleResult.description == nil then nil else ReactModule.createElement(View, {
				LayoutOrder = 2,
				tag = "row align-y-center gap-xsmall size-full-0 auto-y"
			}, {
				Description = ReactModule.createElement(Text, {
					LayoutOrder = 1,
					tag = "shrink auto-xy text-body-medium text-no-wrap text-align-x-left text-truncate-end content-default",
					Text = MapCallCardModuleResult.description
				}),
				Ringing = if MapCallCardModuleResult.isRinging then ReactModule.createElement(RingingIndicatorModule, { LayoutOrder = 2 }) else nil
			})
		}),
		Dialog = if UseStateResult then ReactModule.createElement(CallDetailsDialogModule, {
			participantIds = p1.otherParticipantIds,
			isIncoming = MapCallCardModuleResult.isRinging,
			onAccept = UseResult1,
			onDecline = UseResult2,
			onCall = UseResult3,
			onClose = UseResult5
		}) else nil
	})
end