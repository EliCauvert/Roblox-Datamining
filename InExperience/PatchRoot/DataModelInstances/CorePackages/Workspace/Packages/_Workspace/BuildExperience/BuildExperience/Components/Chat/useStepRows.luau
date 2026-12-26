-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.2ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local ReactModule = require(Parent.React)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local LocalizationRoactContext = require(Parent.Localization).LocalizationRoactContext
local _ = require(BuildExperience.Chat.chatTypes)
local LocalToolStepsModule = require(BuildExperience.Chat.localToolSteps)
local StepSentencesModule = require(BuildExperience.Chat.stepSentences)
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local ActivityLabelHelpersModule = require(script.Parent.activityLabelHelpers)
local DevProductSummaryModule = require(BuildExperience.Components.AgentCard.devProductSummary)
local StepListToolLabelsModule = require(script.Parent.stepListToolLabels)
local LocalizeActivityLabelFunction = ActivityLabelHelpersModule.localizeActivityLabel
local UseReactiveValueFunction = ActivityLabelHelpersModule.useReactiveValue
local T = {}
local T1 = {}

local function localizeFailedActivityLabel(Title, DisplaySummary, p1, p2)
	-- upvalues: StepListToolLabelsModule (copy), LocalizationStringsModule (copy)
	local DisplaySummary1 = if DisplaySummary == nil or DisplaySummary == "" then nil else DisplaySummary
	
	if DisplaySummary1 == nil then
		local RunningKey = StepListToolLabelsModule.getRunningKey(Title)
		
		if RunningKey ~= nil then
			local Success, Result = pcall(p2.Format, p2, RunningKey)
			
			if Success then
				DisplaySummary1 = Result
			end
		end
	end
	return p2:Format(LocalizationStringsModule.CHAT_TOOL_FAILED_WITH_TITLE, {
		TITLE = DisplaySummary1 or (if typeof(Title) == "string" and Title ~= "" then Title else p1)
	})
end

local function localizeStepLabel(ChatTool, p1, p2, Tool, p3)
	-- upvalues: localizeFailedActivityLabel (copy), LocalizeActivityLabelFunction (copy), StepListToolLabelsModule (copy)
	if p2[ChatTool] == nil and p1 ~= nil and p1.kind == "tool_call" and p1.status == "failed" then
		return localizeFailedActivityLabel(p1.title, p1.displaySummary, Tool, p3)
	else
		return LocalizeActivityLabelFunction(ChatTool, p1, p2, Tool, p3, StepListToolLabelsModule.getRunningKey)
	end
end

local Data = {
	tool = LocalizationStringsModule.CHAT_TOOL,
	defaultName = LocalizationStringsModule.AGENT_DEV_PRODUCT_DEFAULT_NAME,
	unavailablePrice = LocalizationStringsModule.AGENT_DEV_PRODUCT_PRICE_UNAVAILABLE
}

local function buildStepRows(p1, p2, IsCompleted, Current, p3, UseContextResult)
	-- upvalues: StepSentencesModule (copy), localizeStepLabel (copy), LocalizationStringsModule (copy), T1 (copy), LocalToolStepsModule (copy), DevProductSummaryModule (copy)
	return StepSentencesModule.buildStepRows(p1, function(p4)
		-- upvalues: localizeStepLabel (upval), LocalizationStringsModule (upval), T1 (upval), p3 (copy), UseContextResult (copy)
		return localizeStepLabel(LocalizationStringsModule.CHAT_TOOL, p4, T1, p3.tool, UseContextResult)
	end, p2, IsCompleted, Current, function(p4)
		-- upvalues: LocalToolStepsModule (upval), DevProductSummaryModule (upval), UseContextResult (copy), p3 (copy)
		if p4.plan == nil then
			return if p4.devProduct == nil then nil else {
				text = DevProductSummaryModule.cardText(p4.devProduct, UseContextResult, p3.defaultName, p3.unavailablePrice)
			}
		else
			return LocalToolStepsModule.getPlanBody(p4.plan)
		end
	end)
end

return {
	getHeaderStep = function(p1, p2, p3, p4)
		if p2 and p1.isWaitingForLocalTool ~= true and p1.hasLabelOverride ~= true then
			local v1 = if p1.ignoresEarlierSteps == true then nil else p4
			local p5 = if p3 == nil or not p3.isRunning then (v1 == nil or not v1.isRunning) and p3 or v1 else p3
			
			return if p5 == nil or p5.isFailed ~= true then p5 else nil
		else
			return nil
		end
	end,
	getHeaderStretch = function(List, p1)
		local HeaderSegment = nil
		local Count = 0
		local AgentMessagesBeforeHeader = 0
		local OtherStep = nil
		local v1 = nil
		
		for _, Value in List do
			if Value.kind == "agent_message" then
				Count += 1
			elseif Value.kind == "activity_summary" then
				HeaderSegment = Value
				AgentMessagesBeforeHeader = Count
				OtherStep = v1
				local v2 = p1[Value.key]
				
				if v2 ~= nil and (v2.isRunning or v1 == nil or not v1.isRunning) then
					v1 = v2
				end
			end
		end
		return {
			headerSegment = HeaderSegment,
			agentMessagesBeforeHeader = AgentMessagesBeforeHeader,
			otherStep = OtherStep
		}
	end,
	buildStepRows = buildStepRows,
	STEP_ROW_STRINGS = Data,
	getNamedStep = function(SegmentKey, p2)
		local v3 = p2[#p2]
		
		for i = #p2, 1, -1 do
			if p2[i].isRunning ~= true then
				continue
			end
			v3 = p2[i]
			break
		end
		return if v3 == nil then nil else {
			segmentKey = SegmentKey,
			key = v3.key,
			title = v3.title,
			isRunning = v3.isRunning == true,
			isFailed = v3.isFailed == true
		}
	end,
	localizeStepLabel = localizeStepLabel,
	useStepRows = function(p3)
		-- upvalues: UseLocalizationFunction (copy), Data (copy), ReactModule (copy), LocalizationRoactContext (copy), UseReactiveValueFunction (copy), T (copy), LocalToolStepsModule (copy), buildStepRows (copy)
		local UseLocalizationResult = UseLocalizationFunction(Data)
		local UseContextResult = ReactModule.useContext(LocalizationRoactContext)
		local UseReactiveValueResult = UseReactiveValueFunction(p3.activityItems or T)
		local UseReactiveValueResult1 = UseReactiveValueFunction(p3.isLoading or false)
		local UseRefResult = ReactModule.useRef(p3.localToolSteps)
		
		if not LocalToolStepsModule.areStepsEqual(UseRefResult.current, p3.localToolSteps) then
			UseRefResult.current = p3.localToolSteps
		end
		local Current = UseRefResult.current
		local IsCompleted = p3.summaryKind == "completed"
		local Tool = UseLocalizationResult.tool
		local DefaultName = UseLocalizationResult.defaultName
		local UnavailablePrice = UseLocalizationResult.unavailablePrice
		
		return ReactModule.useMemo(function()
			-- upvalues: buildStepRows (upval), UseReactiveValueResult (copy), UseReactiveValueResult1 (copy), IsCompleted (copy), Current (copy), Tool (copy), DefaultName (copy), UnavailablePrice (copy), UseContextResult (copy)
			return buildStepRows(UseReactiveValueResult, UseReactiveValueResult1, IsCompleted, Current, {
				tool = Tool,
				defaultName = DefaultName,
				unavailablePrice = UnavailablePrice
			}, UseContextResult)
		end, {
			UseReactiveValueResult, UseReactiveValueResult1, IsCompleted, Current, Tool,
			DefaultName, UnavailablePrice, UseContextResult
		})
	end
}