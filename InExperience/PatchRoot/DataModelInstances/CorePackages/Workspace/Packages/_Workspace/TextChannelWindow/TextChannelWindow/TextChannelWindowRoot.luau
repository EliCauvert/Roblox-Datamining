-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 9.0ms ]]

local Parent = script.Parent.Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local TextChannelWindowAnalyticsModule = require(script.Parent.TextChannelWindowAnalytics)
local TextChannelWindowPerfTracker = require(Parent.ChatUIPrimitives).Telemetry.TextChannelWindowPerfTracker
local FFlagExpChatMessageListInlineMetrics = require(Parent.ChatUIPrimitives).Flags.FFlagExpChatMessageListInlineMetrics
local ChatAppModule = require(script.Parent.ChatApp)
local _ = require(script.Parent.Message)
local MountToTargetInstanceModule = require(script.Parent.mountToTargetInstance)
local UseTextChannelWindowPropsModule = require(script.Parent.useTextChannelWindowProps)
local UseLocalUserInTextChannelModule = require(script.Parent.useLocalUserInTextChannel)
local UseAvailabilitySystemMessageModule = require(script.Parent.useAvailabilitySystemMessage)
local ChatAvailabilityContextModule = require(script.Parent.ChatAvailabilityContext)
local MessageWriterContextModule = require(script.Parent.MessageWriterContext)
local CreateChannelMessagesStoreModule = require(script.Parent.createChannelMessagesStore)
local TextChatServiceBridgeModule = require(script.Parent.TextChatServiceBridge)
local UseWelcomeSystemMessageModule = require(script.Parent.useWelcomeSystemMessage)
local UseSummarySystemMessageModule = require(script.Parent.useSummarySystemMessage)
local ThirdPartySummaryEligibilityModule = require(script.Parent.thirdPartySummaryEligibility)
local ExpChatMessageHistoryExperimentation = require(Parent.SocialExperiments).ExpChatMessageHistoryExperimentation
local FFlagExpChatTextChannelWindowHistoryReplayModule = require(script.Parent.Flags.FFlagExpChatTextChannelWindowHistoryReplay)
local TextChatService = game:GetService("TextChatService")
local UseLocalUserChatAvailabilityFunction = ChatAvailabilityContextModule.useLocalUserChatAvailability
local Signal = SignalsModule.createSignal({})

local function getWindowName(p1)
	return p1.Name
end

local function getTargetName(Mouse) --[[ Line: 36 | Recovered 2 calls inlined by the compiler ]]
	local Target = Mouse.Target
	
	return if Target and Target:IsA("TextChannel") then Target.Name else nil
end

local function TextChannelWindowRoot(p1)
	-- upvalues: UseTextChannelWindowPropsModule (copy), UseLocalUserInTextChannelModule (copy), UseLocalUserChatAvailabilityFunction (copy), ReactModule (copy), Signal (copy), UseAvailabilitySystemMessageModule (copy), UseWelcomeSystemMessageModule (copy), UseSummarySystemMessageModule (copy), TextChannelWindowPerfTracker (copy), TextChannelWindowAnalyticsModule (copy), TextChatService (copy), SignalsModule (copy), ChatAppModule (copy), FFlagExpChatMessageListInlineMetrics (copy)
	local UseTextChannelWindowPropsModuleResult = UseTextChannelWindowPropsModule(p1.textChannelWindow)
	local Target = UseTextChannelWindowPropsModuleResult.target
	local UseLocalUserInTextChannelModuleResult = UseLocalUserInTextChannelModule(Target, p1.localUserId)
	local NoChannel: string = if Target == nil then "no-channel" elseif UseLocalUserInTextChannelModuleResult then "member" else "not-member"
	local Target1 = if NoChannel == "member" then Target else nil
	local UseLocalUserChatAvailabilityResult = UseLocalUserChatAvailabilityFunction()
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: Target1 (copy), p1 (copy), Signal (upval)
		if Target1 then
			return p1.getChannelMessages(Target1)
		else
			return Signal
		end
	end, { Target1, p1.getChannelMessages, Signal })
	UseAvailabilitySystemMessageModule(UseLocalUserChatAvailabilityResult, Target)
	UseWelcomeSystemMessageModule(Target1, p1.localUserId)
	UseSummarySystemMessageModule(Target1, p1.getIsEligibleForSummary)
	local Name = p1.textChannelWindow.Name
	local UseRefResult = ReactModule.useRef(false)
	local LoadStartTime = p1.loadStartTime
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy), TextChannelWindowPerfTracker (upval), Name (copy), TextChannelWindowAnalyticsModule (upval), LoadStartTime (copy), TextChatService (upval)
		if not UseRefResult.current then
			UseRefResult.current = true
			TextChannelWindowPerfTracker.finishMountTTI(Name)
			
			if TextChannelWindowAnalyticsModule.getFFlagExpChatTelemetryEnabled() and LoadStartTime then
				TextChatService:SendExpChatLoadSuccess(os.clock() - LoadStartTime, nil, "text_channel_window", Name)
			end
		end
	end, { Name, LoadStartTime })
	local UseRefResult1 = ReactModule.useRef({})
	ReactModule.useEffect(function()
		-- upvalues: TextChannelWindowAnalyticsModule (upval), SignalsModule (upval), UseMemoResult (copy), UseRefResult1 (copy), TextChatService (upval), Name (copy)
		if not TextChannelWindowAnalyticsModule.getFFlagExpChatTelemetryEnabled() or not TextChannelWindowAnalyticsModule.getFFlagExpChatUseUpdatedMessageRendered() then return end
		return (SignalsModule.createEffect(function(p2)
			-- upvalues: UseMemoResult (upval), UseRefResult1 (upval), TextChannelWindowAnalyticsModule (upval), TextChatService (upval), Name (upval)
			for _, Value in UseMemoResult(p2) do
				local MessageId = Value.messageId
				
				if MessageId and not UseRefResult1.current[MessageId] then
					UseRefResult1.current[MessageId] = true
					
					if TextChannelWindowAnalyticsModule.shouldSendMessageRenderedTelemetry() then
						local TextChatMessageInstance = Value.textChatMessageInstance
						
						if TextChatMessageInstance then
							if game:GetEngineFeature("ExpChatGlobalChatEngineTelemetryEnabled") then
								TextChatService:SendExpChatMessageClientRendered(TextChatMessageInstance, "text_channel_window", -1, Name)
							else
								TextChatService:SendExpChatMessageClientRendered(TextChatMessageInstance, "text_channel_window")
							end
						end
					end
				end
			end
		end))
	end, { UseMemoResult, Name })
	
	return ReactModule.createElement(ChatAppModule, {
		messagesSignal = UseMemoResult,
		localUserId = p1.localUserId,
		targetChannel = Target1,
		channelState = NoChannel,
		canLocalUserChat = UseLocalUserChatAvailabilityResult.canChat,
		backgroundColor = UseTextChannelWindowPropsModuleResult.backgroundColor,
		fontFace = UseTextChannelWindowPropsModuleResult.fontOverride,
		windowName = Name,
		windowInstance = p1.textChannelWindow,
		showAvatars = if FFlagExpChatMessageListInlineMetrics then UseTextChannelWindowPropsModuleResult.showAvatars else nil
	})
end

local TextChannelWindowErrorBoundary = ReactModule.Component:extend("TextChannelWindowErrorBoundary")

function TextChannelWindowErrorBoundary.init(p2)
	p2.state = { hasError = false }
end

function TextChannelWindowErrorBoundary:getDerivedStateFromError()
	return { hasError = true }
end

function TextChannelWindowErrorBoundary:componentDidCatch(_, _) end

function TextChannelWindowErrorBoundary.render(p2)
	return if p2.state.hasError then nil else p2.props.children
end

local function onScriptError(_, _, _) end

local T = {}
local T1 = {}
local Flag = false

return {
	start = function()
		-- upvalues: ChatAvailabilityContextModule (copy), FFlagExpChatTextChannelWindowHistoryReplayModule (copy), CreateChannelMessagesStoreModule (copy), ExpChatMessageHistoryExperimentation (copy), ThirdPartySummaryEligibilityModule (copy), TextChannelWindowAnalyticsModule (copy), T1 (copy), TextChatService (copy), T (copy), TextChannelWindowPerfTracker (copy), ReactModule (copy), TextChannelWindowErrorBoundary (copy), MessageWriterContextModule (copy), TextChannelWindowRoot (copy), MountToTargetInstanceModule (copy), Flag (ref), onScriptError (copy), TextChatServiceBridgeModule (copy), getTargetName (copy)
		local Players = game:GetService("Players")
		local LocalPlayer = Players.LocalPlayer
		
		if not LocalPlayer then return end
		local Text = tostring(LocalPlayer.UserId)
		
		local function canLocalUserChat() --[[ Line: 189 | Recovered 4 calls inlined by the compiler ]]
			-- upvalues: ChatAvailabilityContextModule (upval), LocalPlayer (copy)
			return ChatAvailabilityContextModule.resolve(LocalPlayer.ChatAvailabilityStatus).canChat
		end
		
		local ChannelMessagesStoreModule = nil
		ChannelMessagesStoreModule = if FFlagExpChatTextChannelWindowHistoryReplayModule then CreateChannelMessagesStoreModule({
			getHistoryArm = function()
				-- upvalues: ExpChatMessageHistoryExperimentation (upval), ChatAvailabilityContextModule (upval), LocalPlayer (copy), canLocalUserChat (copy)
				return ExpChatMessageHistoryExperimentation.getHistoryArm(canLocalUserChat())
			end,
			logHistoryExposure = function()
				-- upvalues: ExpChatMessageHistoryExperimentation (upval), ChatAvailabilityContextModule (upval), LocalPlayer (copy), canLocalUserChat (copy)
				ExpChatMessageHistoryExperimentation.logExposure(canLocalUserChat())
			end
		}) else CreateChannelMessagesStoreModule()
		local NewThirdPartySummaryEligibility = ThirdPartySummaryEligibilityModule.create(Text)
		
		local function flushWindowStatus(Mouse)
			-- upvalues: TextChannelWindowAnalyticsModule (upval), T1 (upval), TextChatService (upval)
			if not TextChannelWindowAnalyticsModule.getFFlagExpChatTelemetryEnabled() then return end
			local Entry = T1[Mouse]
			
			if Entry then
				local Elapsed = os.clock() - Entry.lastChangeTime
				TextChatService:SendExpChatWindowStatusChange(Entry.closedDuration + (if Entry.isOpen then 0 else Elapsed), Entry.openDuration + (if Entry.isOpen then Elapsed else 0), 0, 0, "text_channel_window", Mouse.Name)
				T1[Mouse] = nil
			end
		end
		
		local function onRemoved(TextChannelWindow) --[[ Line: 229 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: T (upval), TextChannelWindowPerfTracker (upval), flushWindowStatus (copy)
			local Entry: () -> () = T[TextChannelWindow]
			
			if Entry then
				local Target = TextChannelWindow.Target
				local Name = if Target and Target:IsA("TextChannel") then Target.Name else nil
				
				if Name then
					TextChannelWindowPerfTracker.cancelForChannel(Name)
				end
				flushWindowStatus(TextChannelWindow)
				Entry()
				T[TextChannelWindow] = nil
			end
		end
		
		local function onAdded(TextChannelWindow)
			-- upvalues: ChannelMessagesStoreModule (ref), TextChannelWindowAnalyticsModule (upval), ReactModule (upval), TextChannelWindowErrorBoundary (upval), MessageWriterContextModule (upval), ChatAvailabilityContextModule (upval), LocalPlayer (copy), TextChannelWindowRoot (upval), Text (copy), NewThirdPartySummaryEligibility (copy), TextChannelWindowPerfTracker (upval), MountToTargetInstanceModule (upval), T (upval), T1 (upval), flushWindowStatus (copy), onRemoved (copy), getTargetName (upval)
			local ClockTime = if TextChannelWindowAnalyticsModule.getFFlagExpChatTelemetryEnabled() then os.clock() else nil
			local Element = ReactModule.createElement(TextChannelWindowErrorBoundary, nil, {
				inner = ReactModule.createElement(MessageWriterContextModule.Provider, {
					upsertMessage = function(Target)
						-- upvalues: TextChannelWindow (copy), ChannelMessagesStoreModule (upval)
						local Target1 = TextChannelWindow.Target
						
						if Target1 and Target1:IsA("TextChannel") then
							ChannelMessagesStoreModule.upsertMessage(Target1, Target)
						end
					end,
					removeMessage = function(Target)
						-- upvalues: TextChannelWindow (copy), ChannelMessagesStoreModule (upval)
						local Target1 = TextChannelWindow.Target
						
						if Target1 and Target1:IsA("TextChannel") then
							ChannelMessagesStoreModule.removeMessage(Target1, Target)
						end
					end
				}, {
					availability = ReactModule.createElement(ChatAvailabilityContextModule.Provider, { subjectPlayer = LocalPlayer }, {
						root = ReactModule.createElement(TextChannelWindowRoot, {
							localUserId = Text,
							textChannelWindow = TextChannelWindow,
							getChannelMessages = ChannelMessagesStoreModule.getMessagesForChannel,
							getIsEligibleForSummary = NewThirdPartySummaryEligibility.getIsEligible,
							loadStartTime = ClockTime
						})
					})
				})
			})
			TextChannelWindowPerfTracker.startMountTTI(TextChannelWindow.Name)
			local MountToTargetInstanceModuleResult = MountToTargetInstanceModule(TextChannelWindow, Element)
			
			if MountToTargetInstanceModuleResult then
				T[TextChannelWindow] = MountToTargetInstanceModuleResult
				local TargetName = getTargetName(TextChannelWindow)
				TextChannelWindowAnalyticsModule.emit(TextChannelWindowAnalyticsModule.Counters.Mount, {
					result = "success",
					has_target = TargetName ~= nil,
					target_text_channel_category = TextChannelWindowAnalyticsModule.getChannelCategory(TargetName)
				})
			else
				local TargetName = getTargetName(TextChannelWindow)
				TextChannelWindowAnalyticsModule.emit(TextChannelWindowAnalyticsModule.Counters.Mount, {
					result = "failed",
					has_target = TargetName ~= nil,
					target_text_channel_category = TextChannelWindowAnalyticsModule.getChannelCategory(TargetName)
				})
			end
			if TextChannelWindowAnalyticsModule.getFFlagExpChatTelemetryEnabled() then
				T1[TextChannelWindow] = {
					openDuration = 0,
					closedDuration = 0,
					isOpen = TextChannelWindow.IsRendering == true,
					lastChangeTime = os.clock()
				}
				TextChannelWindow:GetPropertyChangedSignal("IsRendering"):Connect(function()
					-- upvalues: T1 (upval), TextChannelWindow (copy)
					local Entry = T1[TextChannelWindow]
					
					if Entry then
						local ClockTime = os.clock()
						local ClockTimeDelta = ClockTime - Entry.lastChangeTime
						T1[TextChannelWindow] = {
							isOpen = TextChannelWindow.IsRendering == true,
							lastChangeTime = ClockTime,
							openDuration = Entry.openDuration + (if Entry.isOpen then ClockTimeDelta else 0),
							closedDuration = Entry.closedDuration + (if Entry.isOpen then 0 else ClockTimeDelta)
						}
					end
				end)
			end
			TextChannelWindow.AncestryChanged:Connect(function()
				-- upvalues: TextChannelWindow (copy), T (upval), TextChannelWindowPerfTracker (upval), flushWindowStatus (upval), onRemoved (upval)
				if not TextChannelWindow:IsDescendantOf(game) then
					onRemoved(TextChannelWindow)
				end
			end)
		end
		
		if not Flag then
			Flag = true
			game:GetService("ScriptContext").Error:Connect(onScriptError)
		end
		local TextChatService1 = game:GetService("TextChatService")
		
		if FFlagExpChatTextChannelWindowHistoryReplayModule then
			TextChatServiceBridgeModule(TextChatService1, Text, ChannelMessagesStoreModule, {
				whenCanChat = function(Callback: () -> ())
					-- upvalues: ChatAvailabilityContextModule (upval), LocalPlayer (copy), canLocalUserChat (copy)
					if canLocalUserChat() then
						Callback()
					else
						local Connection = nil
						Connection = LocalPlayer:GetPropertyChangedSignal("ChatAvailabilityStatus"):Connect(function()
							-- upvalues: ChatAvailabilityContextModule (upval), LocalPlayer (upval), Connection (ref), Callback (copy), canLocalUserChat (upval)
							if canLocalUserChat() then
								Connection:Disconnect()
								Callback()
							end
						end)
					end
				end
			})
		else
			TextChatServiceBridgeModule(TextChatService1, Text, ChannelMessagesStoreModule)
		end
		for _, TextChannelWindow in TextChatService1:GetTextChannelWindows() do
			onAdded(TextChannelWindow)
		end
		TextChatService1.TextChannelWindowAdded:Connect(onAdded)
		TextChatService1.TextChannelWindowRemoved:Connect(onRemoved)
		
		if TextChannelWindowAnalyticsModule.getFFlagExpChatTelemetryEnabled() then
			Players.PlayerRemoving:Connect(function(Player)
				-- upvalues: LocalPlayer (copy), T1 (upval), flushWindowStatus (copy)
				if Player == LocalPlayer then
					for i in T1 do
						flushWindowStatus(i)
					end
				end
			end)
		end
	end,
	_onScriptError = onScriptError,
	_TextChannelWindowErrorBoundary = TextChannelWindowErrorBoundary
}