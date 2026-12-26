-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 8.8ms ]]

local HttpService = game:GetService("HttpService")
local LocalizationService = game:GetService("LocalizationService")
local Parent = script:FindFirstAncestor("DataHydration").Parent
local AcpProtocolModule = require(script.Parent.Acp.AcpProtocol)
local Localization = require(Parent.RobloxAppLocales).Localization
local ParseFrameModule = require(script.Parent.Acp.parseFrame)
local _ = require(script.Parent.types)
local Set = {
	studio_ask_user = true,
	ask_user = true,
	present_plan = true,
	propose_plan = true
}

local function extractRawFrame(p1)
	if typeof(p1) == "string" then
		return p1
	end
	if typeof(p1) ~= "table" then
		return nil
	end
	local v1 = nil
	for _, Value in {
		"frame",
		"payload",
		"message",
		"data",
		"body"
	} do
		v1 = p1[Value]
		
		if typeof(v1) == "string" and v1 ~= "" then
			return v1
		end
	end
	return nil
end

local function normalizeUniverseId(UniverseId) --[[ Line: 50 | Recovered 3 calls inlined by the compiler ]]
	if typeof(UniverseId) == "number" and UniverseId ~= 0 then
		return UniverseId
	elseif typeof(UniverseId) == "string" and UniverseId ~= "" then
		local Number: number? = tonumber(UniverseId)
		
		return if Number == nil or Number == 0 then nil else Number
	else
		return nil
	end
end

local function getUniverseId(p2)
	-- upvalues: normalizeUniverseId (copy)
	local UniverseId = p2.universeId
	local NormalizeUniverseIdResult = normalizeUniverseId(UniverseId)
	if NormalizeUniverseIdResult ~= nil then
		return NormalizeUniverseIdResult
	end
	local Roblox = p2._meta and p2._meta._roblox
	
	if typeof(Roblox) ~= "table" then
		return nil
	end
	local UniverseId1 = Roblox.universeId
	
	if typeof(UniverseId1) == "number" and UniverseId1 ~= 0 then
		return UniverseId1
	elseif typeof(UniverseId1) == "string" and UniverseId1 ~= "" then
		local Number: number? = tonumber(UniverseId1)
		
		return if Number == nil or Number == 0 then nil else Number
	else
		return nil
	end
end

local function valueLooksLikeLocalTool(Text: string): boolean --[[ Line: 74 | Recovered 6 calls inlined by the compiler ]]
	-- upvalues: Set (copy)
	return typeof(Text) == "string" and Set[string.lower(Text)] == true
end

local function updateLooksLikeLocalTool(p2): boolean
	-- upvalues: Set (copy), valueLooksLikeLocalTool (copy)
	local Kind: string = p2.kind
	
	if typeof(Kind) ~= "string" or Set[string.lower(Kind)] ~= true then
		local Title: string = p2.title
		
		if typeof(Title) ~= "string" or Set[string.lower(Title)] ~= true then
			local RawInput = p2.rawInput
			
			if typeof(RawInput) ~= "table" then
				return false
			end
			local Name: string = RawInput.name
			local ValueLooksLikeLocalToolResult: boolean = valueLooksLikeLocalTool(Name)
			
			if not ValueLooksLikeLocalToolResult then
				local ToolName: string = RawInput.toolName
				ValueLooksLikeLocalToolResult = valueLooksLikeLocalTool(ToolName)
			end
			return ValueLooksLikeLocalToolResult
		end
	end
	return true
end

local function getSessionUpdate(p2)
	-- upvalues: AcpProtocolModule (copy), normalizeUniverseId (copy)
	if p2.kind ~= "notification" then
		return nil, nil, nil, nil
	end
	local Notification = p2.notification
	
	if Notification.method ~= AcpProtocolModule.Notifications.SessionUpdate then
		return nil, nil, nil, nil
	end
	local Params = Notification.params
	local SessionId = Params.sessionId
	local Update = Params.update
	
	if typeof(SessionId) ~= "string" or SessionId == "" or typeof(Update) ~= "table" then
		return nil, nil, nil, nil
	end
	local UniverseId = Params.universeId
	local NormalizeUniverseIdResult = normalizeUniverseId(UniverseId)
	local NormalizeUniverseIdResult1 = nil
	if NormalizeUniverseIdResult == nil then
		local Roblox = Params._meta and Params._meta._roblox
		
		if typeof(Roblox) == "table" then
			local UniverseId1 = Roblox.universeId
			NormalizeUniverseIdResult1 = normalizeUniverseId(UniverseId1)
		else
			NormalizeUniverseIdResult1 = nil
		end
	else
		NormalizeUniverseIdResult1 = NormalizeUniverseIdResult
	end
	return Update, SessionId, NormalizeUniverseIdResult1, Params.pinForBuild == true
end

local function classifyFrame(p2)
	-- upvalues: getSessionUpdate (copy), Set (copy), valueLooksLikeLocalTool (copy)
	local SessionUpdate, SessionUpdate2, SessionUpdate3, SessionUpdate4 = getSessionUpdate(p2)
	
	if SessionUpdate == nil or SessionUpdate2 == nil then
		return nil
	end
	if SessionUpdate4 ~= true then
		return nil
	end
	if SessionUpdate.sessionUpdate == "state_change" and SessionUpdate.state == "idle" then
		return {
			kind = "turn_end",
			sessionId = SessionUpdate2,
			universeId = SessionUpdate3
		}
	end
	if SessionUpdate.sessionUpdate == "tool_call_update" then
		local Status = SessionUpdate.status
		
		if Status ~= "completed" and (Status ~= "failed" and Status ~= "cancelled") then
			local Kind: string = SessionUpdate.kind
			local Flag = false
			local Flag1 = nil
			
			if valueLooksLikeLocalTool(Kind) then
				Flag = true
			else
				local Title: string = SessionUpdate.title
				
				if valueLooksLikeLocalTool(Title) then
					Flag = true
				else
					local RawInput = SessionUpdate.rawInput
					
					if typeof(RawInput) == "table" then
						local Name: string = RawInput.name
						Flag1 = valueLooksLikeLocalTool(Name)
						
						if not Flag1 then
							local ToolName: string = RawInput.toolName
							Flag1 = valueLooksLikeLocalTool(ToolName)
						end
					else
						Flag1 = false
					end
				end
			end
			if Flag then
				Flag1 = true
			end
			if Flag1 then
				local ToolCallId = SessionUpdate.toolCallId
				
				return {
					kind = "local_tool_call",
					sessionId = SessionUpdate2,
					universeId = SessionUpdate3,
					toolCallId = if typeof(ToolCallId) == "string" and ToolCallId ~= "" then ToolCallId else nil
				}
			end
		end
	end
	return nil
end

local function getResumeDeepLink(p2): string
	-- upvalues: HttpService (copy)
	local List = {}
	
	if p2.universeId ~= nil then
		table.insert(List, `universeid={HttpService:UrlEncode((tostring(p2.universeId)))}`)
	end
	table.insert(List, `sessionid={HttpService:UrlEncode(p2.sessionId)}`)
	
	return `roblox://navigation/build?{table.concat(List, "&")}`
end

local function getToastCopy(p2)
	-- upvalues: Localization (copy), LocalizationService (copy)
	local IsLocalToolCall = p2.kind == "local_tool_call"
	local NewLocalization = Localization.new(LocalizationService.RobloxLocaleId)
	
	return {
		title = NewLocalization:Format(if IsLocalToolCall then "Feature.Build.Notification.Title.NeedInput" else "Feature.Build.Notification.Title.Finished"),
		label = NewLocalization:Format(if IsLocalToolCall then "Feature.Build.Notification.Message.Continue" else "Feature.Build.Notification.Message.Review"),
		dismiss = NewLocalization:Format("Feature.Build.Action.Dismiss"),
		resume = NewLocalization:Format("Feature.Build.Action.Resume")
	}
end

local function getActionEventParams(p2)
	-- upvalues: HttpService (copy), getResumeDeepLink (copy)
	return HttpService:JSONEncode({
		sessionId = p2.sessionId,
		universeId = p2.universeId,
		kind = p2.kind,
		deepLink = getResumeDeepLink(p2)
	})
end

local function getToastVisualItems(p2, ToastCopy, ActionEventParams)
	local List = {}
	
	if p2.universeId ~= nil then
		table.insert(List, {
			thumbnail = {
				idType = "gameThumbnail",
				visualItemType = "thumbnail",
				id = tostring(p2.universeId)
			}
		})
	end
	table.insert(List, {
		textBody = {
			eventName = "CreatorAgentResume",
			visualItemType = "textBody",
			title = { text = ToastCopy.title },
			label = { text = ToastCopy.label },
			actions = {},
			actionEventParams = ActionEventParams
		}
	})
	table.insert(List, {
		button = {
			buttonStyle = "Secondary",
			eventName = "CreatorAgentResumeDismiss",
			visualItemType = "button",
			label = { text = ToastCopy.dismiss },
			actions = { { actionType = "dismiss" } }
		}
	})
	table.insert(List, {
		button = {
			buttonStyle = "Primary",
			eventName = "CreatorAgentResume",
			visualItemType = "button",
			label = { text = ToastCopy.resume },
			actions = {},
			actionEventParams = ActionEventParams
		}
	})
	
	return List
end

return {
	NotificationType = "CreatorAgentResume",
	ResumeEventName = "CreatorAgentResume",
	CapRtnNamespace = AcpProtocolModule.CapRtnNamespace,
	classifyFrame = classifyFrame,
	classifyRtnDetail = function(p2)
		-- upvalues: extractRawFrame (copy), ParseFrameModule (copy), classifyFrame (copy)
		local ExtractRawFrameResult = extractRawFrame(p2)
		
		if ExtractRawFrameResult == nil then
			return nil
		else
			local ParseFrameModuleResult = ParseFrameModule(ExtractRawFrameResult)
			
			return if ParseFrameModuleResult == nil then nil else classifyFrame(ParseFrameModuleResult)
		end
	end,
	targetMatchesNotification = function(p2, p3): boolean
		return p2 ~= nil and (p2.sessionId ~= nil and p2.sessionId ~= "" and p2.sessionId == p3.sessionId or p2.universeId ~= nil and (p3.universeId ~= nil and p2.universeId == p3.universeId))
	end,
	getNotificationId = function(p2): string
		return if p2.kind == "local_tool_call" and p2.toolCallId ~= nil then `CreatorAgentResume-{p2.sessionId}-{p2.toolCallId}` else `CreatorAgentResume-{p2.sessionId}-{p2.kind}`
	end,
	getResumeDeepLink = getResumeDeepLink,
	buildToastNotification = function(p2)
		-- upvalues: getToastCopy (copy), HttpService (copy), getResumeDeepLink (copy), getToastVisualItems (copy)
		local UnixTimestampMillis = DateTime.now().UnixTimestampMillis
		
		return {
			notificationType = "CreatorAgentResume",
			deliverTimestamp = UnixTimestampMillis,
			notificationReceivedTimestampMs = UnixTimestampMillis,
			content = {
				currentState = "Default",
				notificationType = "CreatorAgentResume",
				minVersion = 0,
				priority = 1,
				id = if p2.kind == "local_tool_call" and p2.toolCallId ~= nil then `CreatorAgentResume-{p2.sessionId}-{p2.toolCallId}` else `CreatorAgentResume-{p2.sessionId}-{p2.kind}`,
				clientEventsPayload = {},
				states = {
					Default = {
						layoutKey = "CreatorAgentResume",
						name = "Default",
						timeOnScreenMs = 12000,
						visualItems = getToastVisualItems(p2, getToastCopy(p2), (HttpService:JSONEncode({
							sessionId = p2.sessionId,
							universeId = p2.universeId,
							kind = p2.kind,
							deepLink = getResumeDeepLink(p2)
						})))
					}
				}
			}
		}
	end
}