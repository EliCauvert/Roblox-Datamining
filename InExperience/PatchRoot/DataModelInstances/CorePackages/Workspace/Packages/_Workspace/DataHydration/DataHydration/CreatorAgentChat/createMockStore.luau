-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 20.5ms ]]

local HttpService = game:GetService("HttpService")
local AcpProtocolModule = require(script.Parent.Acp.AcpProtocol)
local _ = require(script.Parent.types)
local FFlagDataHydrationAccountReset = require(script:FindFirstAncestor("DataHydration").Parent.SharedFlags).FFlagDataHydrationAccountReset
local CreateCreatorAgentChatStoreModule = require(script.Parent.createCreatorAgentChatStore)
local FFlagBuildExperiencePromptQueueModule = require(script.Parent.FFlagBuildExperiencePromptQueue)
local _ = require(script.Parent.Queue.mockQueueServerTypes)

local function isoNow()
	return DateTime.now():ToIsoDate()
end

local function jsonError(Id, Code, Message, StatusCode)
	-- upvalues: HttpService (copy)
	return {
		statusCode = StatusCode,
		responseBody = HttpService:JSONEncode({
			jsonrpc = "2.0",
			id = Id,
			error = { code = Code, message = Message }
		})
	}
end

local function jsonOk(Id, Result)
	-- upvalues: HttpService (copy)
	return {
		statusCode = 200,
		responseBody = HttpService:JSONEncode({ jsonrpc = "2.0", id = Id, result = Result })
	}
end

local function streamWords(Text: string)
	local List = {}
	local Flag = true
	
	for i in Text:gmatch("%S+") do
		if Flag then
			table.insert(List, i)
			Flag = false
		else
			table.insert(List, " " .. i)
		end
	end
	return List
end

local function httpStatusForCode(Code): number
	-- upvalues: AcpProtocolModule (copy)
	return if Code == AcpProtocolModule.ErrorCodes.NotFound then 404 elseif Code == AcpProtocolModule.ErrorCodes.Gone then 410 elseif Code == AcpProtocolModule.ErrorCodes.Conflict then 409 elseif Code == AcpProtocolModule.ErrorCodes.UpstreamUnavailable then 502 elseif Code == AcpProtocolModule.ErrorCodes.Unauthorized then 401 elseif Code == AcpProtocolModule.ErrorCodes.Forbidden then 403 elseif Code == AcpProtocolModule.ErrorCodes.InternalError then 500 else 400
end

return function(p1)
	-- upvalues: AcpProtocolModule (copy), streamWords (copy), FFlagBuildExperiencePromptQueueModule (copy), FFlagDataHydrationAccountReset (copy), jsonError (copy), httpStatusForCode (copy), jsonOk (copy), HttpService (copy), CreateCreatorAgentChatStoreModule (copy)
	local p2 = p1 or {}
	local ChunkDelay = p2.chunkDelay or 0.04
	local T = {}
	local Count = 0
	local T1 = {}
	local Copy = table.clone(p2.initialUnreadGames or {})
	local Copy1 = table.clone(p2.initialUnreadPlaytests or {})
	
	if p2.initialSessions then
		for _, InitialSession in p2.initialSessions do
			Count += 1
			local SessionId = InitialSession.sessionId or ("mock_seed_%08d"):format(Count)
			local IsoDate = DateTime.now():ToIsoDate()
			T[SessionId] = {
				closedUtc = nil,
				sessionId = SessionId,
				title = InitialSession.title,
				createdUtc = IsoDate,
				updatedUtc = IsoDate
			}
		end
	end
	local function newSessionId(): string
		-- upvalues: Count (ref)
		Count += 1
		
		return ("mock_%08d"):format(Count)
	end
	
	local v1 = nil
	
	local function emitNotification(SessionId, Update, SequenceNumber)
		-- upvalues: v1 (ref), AcpProtocolModule (upval)
		v1.ingestFrame({
			kind = "notification",
			notification = {
				method = AcpProtocolModule.Notifications.SessionUpdate,
				params = { sessionId = SessionId, update = Update }
			}
		}, { sequenceNumber = SequenceNumber })
	end
	
	local function emitResponse(Id, p3)
		-- upvalues: v1 (ref)
		v1.ingestFrame({
			kind = "response",
			response = {
				jsonrpc = "2.0",
				id = Id,
				result = p3.result,
				error = p3.error
			}
		})
	end
	
	local function defaultResponder(p3)
		-- upvalues: streamWords (upval), ChunkDelay (copy)
		for _, Value in streamWords((("Sure! I'll work on \"%s\" for you."):format(p3.promptText:sub(1, 60)))) do
			p3.emitText(Value)
			p3.sleep(ChunkDelay)
		end
		p3.finish("end_turn")
	end
	
	local function stringResponder(p4)
		-- upvalues: streamWords (upval), ChunkDelay (copy)
		return function(p5)
			-- upvalues: streamWords (upval), p4 (copy), ChunkDelay (upval)
			for _, Value in streamWords(p4) do
				p5.emitText(Value)
				p5.sleep(ChunkDelay)
			end
			p5.finish("end_turn")
		end
	end
	
	local function pickResponder()
		-- upvalues: p2 (copy), defaultResponder (copy), streamWords (upval), ChunkDelay (copy)
		local Respond = p2.respond
		
		return if Respond == nil then defaultResponder elseif typeof(Respond) == "string" then function(p5)
			-- upvalues: streamWords (upval), Respond (copy), ChunkDelay (upval)
			for _, Value in streamWords(Respond) do
				p5.emitText(Value)
				p5.sleep(ChunkDelay)
			end
			p5.finish("end_turn")
		end else Respond
	end
	
	local Count1 = 0
	local Queue = if FFlagBuildExperiencePromptQueueModule then p2.queue else nil
	
	local function runResponder(Id, SessionId, Content)
		-- upvalues: Count1 (ref), T1 (copy), p2 (copy), emitNotification (copy), Queue (copy), emitResponse (copy), T (copy), defaultResponder (copy), streamWords (upval), ChunkDelay (copy), AcpProtocolModule (upval)
		Count1 += 1
		local Text = tostring(Id)
		local UserName: string = `{Text}:user`
		local AssistantName: string = `{Text}:assistant`
		local Text1 = ""
		
		for _, Value in Content do
			if Value.type == "text" and typeof(Value.text) == "string" then
				if Text1 == "" then
					Text1 = Value.text
				else
					Text1 ..= "\n" .. Value.text
				end
			end
		end
		local function emitSessionUpdate(Update) --[[ Line: 252 | Recovered 9 calls inlined by the compiler ]]
			-- upvalues: T1 (upval), SessionId (copy), p2 (upval), emitNotification (upval)
			local Entry = T1[SessionId] or 0
			T1[SessionId] = Entry + 1
			
			if p2.onSessionUpdate then
				p2.onSessionUpdate(Update, Entry)
			end
			emitNotification(SessionId, Update, Entry)
		end
		
		local Flag = false
		
		local function onTurnEnded(p5)
			-- upvalues: Count1 (upval), Queue (upval), SessionId (copy)
			Count1 -= 1
			
			if Queue == nil then return end
			if p5 then
				Queue.serverPause("failed")
			else
				Queue.dispatchNext(SessionId)
			end
		end
		
		local function finishTurn(p5)
			-- upvalues: Flag (ref), T1 (upval), SessionId (copy), p2 (upval), emitNotification (upval), Count1 (upval), Queue (upval), emitSessionUpdate (copy)
			if Flag then return end
			Flag = true
			local Data = {
				sessionUpdate = "state_change",
				state = "idle",
				stop_reason = p5 or "end_turn"
			}
			emitSessionUpdate(Data)
			local IsError = p5 == "error"
			Count1 -= 1
			
			if Queue == nil then return end
			if IsError then
				Queue.serverPause("failed")
			else
				Queue.dispatchNext(SessionId)
			end
		end
		
		local function failTurn(Code, Message)
			-- upvalues: Flag (ref), emitResponse (upval), Id (copy), Count1 (upval), Queue (upval)
			if Flag then return end
			Flag = true
			emitResponse(Id, { error = { code = Code, message = Message } })
			Count1 -= 1
			
			if Queue ~= nil then
				Queue.serverPause("failed")
			end
		end
		
		local Config = { sessionUpdate = "state_change", state = "running" }
		emitSessionUpdate(Config)
		local Data = {
			sessionUpdate = "user_message",
			messageId = UserName,
			content = Content
		}
		emitSessionUpdate(Data)
		local Data1 = {
			sessionId = SessionId,
			promptText = Text1,
			promptBlocks = Content,
			sleep = task.wait,
			emitText = function(Text)
				-- upvalues: AssistantName (copy), T1 (upval), SessionId (copy), p2 (upval), emitNotification (upval), emitSessionUpdate (copy)
				local Data = {
					sessionUpdate = "agent_message_chunk",
					messageId = AssistantName,
					content = { type = "text", text = Text }
				}
				emitSessionUpdate(Data)
			end,
			emitToolCall = function(p5)
				-- upvalues: T1 (upval), SessionId (copy), p2 (upval), emitNotification (upval), emitSessionUpdate (copy)
				local Data = {
					sessionUpdate = "tool_call_update",
					toolCallId = p5.toolCallId,
					title = p5.title,
					kind = p5.kind,
					status = p5.status,
					rawInput = p5.rawInput
				}
				emitSessionUpdate(Data)
			end,
			updateToolCall = function(ToolCallId, p5)
				-- upvalues: T1 (upval), SessionId (copy), p2 (upval), emitNotification (upval), emitSessionUpdate (copy)
				local Data = {
					sessionUpdate = "tool_call_update",
					toolCallId = ToolCallId,
					status = p5.status,
					rawOutput = p5.rawOutput,
					content = p5.content
				}
				emitSessionUpdate(Data)
			end,
			setTitle = function(Title)
				-- upvalues: T (upval), SessionId (copy), T1 (upval), p2 (upval), emitNotification (upval), emitSessionUpdate (copy)
				local Entry = T[SessionId]
				
				if Entry then
					Entry.title = Title
					Entry.updatedUtc = DateTime.now():ToIsoDate()
				end
				local Data = { sessionUpdate = "session_info_update", title = Title }
				emitSessionUpdate(Data)
			end,
			finish = function(p5)
				-- upvalues: Flag (ref), T1 (upval), SessionId (copy), p2 (upval), emitNotification (upval), Count1 (upval), Queue (upval), emitSessionUpdate (copy)
				if Flag then return end
				Flag = true
				local Data = {
					sessionUpdate = "state_change",
					state = "idle",
					stop_reason = p5 or "end_turn"
				}
				emitSessionUpdate(Data)
				local IsError = p5 == "error"
				Count1 -= 1
				
				if Queue == nil then return end
				if IsError then
					Queue.serverPause("failed")
				else
					Queue.dispatchNext(SessionId)
				end
			end,
			fail = function(Code, Message)
				-- upvalues: failTurn (copy)
				failTurn(Code, Message)
			end
		}
		task.spawn(function()
			-- upvalues: p2 (upval), defaultResponder (upval), streamWords (upval), ChunkDelay (upval), Data1 (copy), failTurn (copy), AcpProtocolModule (upval), Flag (ref), T1 (upval), SessionId (copy), emitNotification (upval), Count1 (upval), Queue (upval), emitSessionUpdate (copy)
			local Success, Result = pcall(function()
				-- upvalues: p2 (upval), defaultResponder (upval), streamWords (upval), ChunkDelay (upval), Data1 (upval)
				local Respond = p2.respond;
				(if Respond == nil then defaultResponder elseif typeof(Respond) == "string" then function(p5)
					-- upvalues: streamWords (upval), Respond (copy), ChunkDelay (upval)
					for _, Value in streamWords(Respond) do
						p5.emitText(Value)
						p5.sleep(ChunkDelay)
					end
					p5.finish("end_turn")
				end else Respond)(Data1)
				
				return nil
			end)
			
			if not Success then
				failTurn(AcpProtocolModule.ErrorCodes.InternalError, "Mock responder errored: " .. tostring(Result))
				
				return
			end
			if not Flag then
				if Flag then return end
				Flag = true
				local Config = {
					sessionUpdate = "state_change",
					state = "idle",
					stop_reason = "end_turn"
				}
				emitSessionUpdate(Config)
				Count1 -= 1
				
				if Queue == nil then return end
				Queue.dispatchNext(SessionId)
			end
		end)
	end
	
	local function startServerSentTurn(SessionId, p5, p6)
		-- upvalues: T (copy), runResponder (copy)
		local List = {}
		
		if p5.text ~= nil and p5.text ~= "" then
			table.insert(List, { type = "text", text = p5.text })
		end
		if p5.resources ~= nil then
			for _, Resource in p5.resources do
				table.insert(List, Resource)
			end
		end
		if p5.images ~= nil then
			for _, Image in p5.images do
				table.insert(List, { type = "image", uri = Image.uri })
			end
		end
		local Entry = T[SessionId]
		
		if Entry ~= nil then
			Entry.updatedUtc = DateTime.now():ToIsoDate()
		end
		runResponder(p6, SessionId, List)
	end
	
	if Queue ~= nil then
		Queue.setServerDispatch({
			isIdle = function(_): boolean
				-- upvalues: Count1 (ref)
				return Count1 == 0
			end,
			start = function(p7, p8, p9)
				-- upvalues: startServerSentTurn (copy)
				startServerSentTurn(p7, p8, p9)
			end
		})
	end
	local function findSession(p7)
		-- upvalues: T (copy), AcpProtocolModule (upval)
		local Entry = T[p7]
		
		if Entry == nil or Entry.closedUtc ~= nil then
			return nil, {
				message = "session not found",
				code = AcpProtocolModule.ErrorCodes.NotFound
			}
		else
			return Entry, nil
		end
	end
	
	local function sessionListEntry(p7)
		local Data = {
			sessionId = p7.sessionId,
			title = p7.title,
			updatedAt = p7.updatedUtc
		}
		
		if p7.project ~= nil then
			Data._meta = { _roblox = { universeId = p7.project.universeId } }
		end
		return Data
	end
	
	local function unreadPage(p7, Cursor, ClampedLimit: number)
		local Number: number = Cursor and tonumber(Cursor) or 0
		local List = {}
		
		for i = Number + 1, math.min(Number + ClampedLimit, #p7) do
			table.insert(List, p7[i])
		end
		local NewNumber = Number + #List
		
		if NewNumber < #p7 then
			return List, (tostring(NewNumber))
		else
			return List, nil
		end
	end
	
	local Methods = {
		[AcpProtocolModule.Methods.UnreadSummary] = function()
			-- upvalues: Copy (copy), Copy1 (copy), p2 (copy)
			return {
				hasUnreadGames = #Copy > 0,
				hasUnreadPlaytests = #Copy1 > 0,
				reasonsVersion = if p2.supportsUnreadReasons then 1 else nil
			}, nil
		end,
		[AcpProtocolModule.Methods.UnreadList] = function(p8)
			-- upvalues: unreadPage (copy), Copy (copy), Copy1 (copy)
			local UnreadPageResult, UnreadPageResult2 = unreadPage(if p8.kind == "game" then Copy else Copy1, p8.cursor, (math.clamp(p8.limit or 20, 1, 100)))
			
			return {
				entries = UnreadPageResult,
				nextCursor = UnreadPageResult2
			}, nil
		end,
		[AcpProtocolModule.Methods.UnreadAck] = function(p8)
			-- upvalues: Copy (copy), Copy1 (copy), p2 (copy)
			local Copy2 = if p8.kind == "game" then Copy else Copy1
			
			for i, Value in Copy2 do
				if Value.universeId == p8.universeId then
					if p2.supportsUnreadReasons and p8.kind == "game" and p8.event ~= nil then
						local Reasons = Value.reasons or { "activity" }
						local Reasons1 = {}
						
						for _, Reason in Reasons do
							if Reason == "content_rating" then
								table.insert(Reasons1, Reason)
							end
						end
						if #Reasons1 > 0 then
							Copy2[i] = { universeId = Value.universeId, reasons = Reasons1 }
							
							return {
								stillUnread = true,
								cleared = #Reasons1 < #Reasons,
								reasons = Reasons1
							}, nil
						end
					end
					table.remove(Copy2, i)
					
					return { cleared = true }, nil
				end
			end
			return { cleared = false }, nil
		end,
		[AcpProtocolModule.Methods.Initialize] = function()
			-- upvalues: AcpProtocolModule (upval)
			return {
				protocolVersion = AcpProtocolModule.ProtocolVersion,
				capabilities = {
					session = {
						load = {},
						prompt = { image = true, audio = false, embeddedContext = true },
						mcp = { http = {} }
					},
					_meta = { _roblox = { localToolExecution = true } }
				},
				agentInfo = { name = "mock-my-stats-service", version = "0.0.1-mock" }
			}, nil
		end,
		[AcpProtocolModule.Methods.SessionNew] = function(p9)
			-- upvalues: AcpProtocolModule (upval), Count (ref), T (copy), FFlagBuildExperiencePromptQueueModule (upval), p2 (copy), FFlagDataHydrationAccountReset (upval)
			local ExtractSessionNewProjectResult = AcpProtocolModule.extractSessionNewProject(p9)
			
			if ExtractSessionNewProjectResult == nil then
				return nil, {
					message = "_meta._roblox universeId/placeId is required on session/new",
					code = AcpProtocolModule.ErrorCodes.InvalidParams
				}
			end
			Count += 1
			local MockName: string = ("mock_%08d"):format(Count)
			local IsoDate = DateTime.now():ToIsoDate()
			T[MockName] = {
				title = nil,
				closedUtc = nil,
				sessionId = MockName,
				createdUtc = IsoDate,
				updatedUtc = IsoDate,
				project = ExtractSessionNewProjectResult
			}
			local QueueCapability = if FFlagBuildExperiencePromptQueueModule and p2.queue ~= nil then p2.queueCapability or { v = 1, dispatch = "server" } else nil
			
			if FFlagDataHydrationAccountReset and p2.models ~= nil then
				return {
					sessionId = MockName,
					_meta = {
						_roblox = { models = p2.models, queue = QueueCapability }
					}
				}, nil
			elseif QueueCapability == nil then
				return { sessionId = MockName }, nil
			else
				return {
					sessionId = MockName,
					_meta = { _roblox = { queue = QueueCapability } }
				}, nil
			end
		end,
		[AcpProtocolModule.Methods.SessionList] = function(_)
			-- upvalues: T (copy), sessionListEntry (copy)
			local List = {}
			
			for _, Value in T do
				if Value.closedUtc == nil then
					table.insert(List, (sessionListEntry(Value)))
				end
			end
			table.sort(List, function(A, B): boolean
				return (B.updatedAt or "") < (A.updatedAt or "")
			end)
			
			return { sessions = List }, nil
		end,
		[AcpProtocolModule.Methods.SessionFindByUniverse] = function(p9)
			-- upvalues: AcpProtocolModule (upval), T (copy), sessionListEntry (copy)
			if typeof(p9.universeId) ~= "number" or p9.universeId == 0 then
				return nil, {
					message = "universeId is required",
					code = AcpProtocolModule.ErrorCodes.InvalidParams
				}
			end
			local List = {}
			
			for _, Value in T do
				if Value.closedUtc == nil and Value.project ~= nil and Value.project.universeId == p9.universeId then
					table.insert(List, (sessionListEntry(Value)))
				end
			end
			table.sort(List, function(A, B): boolean
				return (B.updatedAt or "") < (A.updatedAt or "")
			end)
			
			return { sessions = List }, nil
		end,
		[AcpProtocolModule.Methods.SessionLoad] = function(p10)
			-- upvalues: T (copy), AcpProtocolModule (upval), FFlagDataHydrationAccountReset (upval), p2 (copy), FFlagBuildExperiencePromptQueueModule (upval)
			local Entry = T[p10.sessionId]
			local v2 = nil
			local Data = nil
			
			if Entry == nil or Entry.closedUtc ~= nil then
				v2 = nil
				Data = {
					message = "session not found",
					code = AcpProtocolModule.ErrorCodes.NotFound
				}
			else
				v2 = Entry
				Data = nil
			end
			if Data then
				return nil, Data
			else
				return {
					_meta = {
						_roblox = {
							models = if FFlagDataHydrationAccountReset then p2.models else nil,
							queue = if FFlagBuildExperiencePromptQueueModule and p2.queue ~= nil and p10.historyPageToken == nil then p2.queueCapability or { v = 1, dispatch = "server" } else nil,
							universeId = if v2.project == nil then nil else v2.project.universeId
						}
					}
				}, nil
			end
		end,
		[AcpProtocolModule.Methods.QueueGet] = function(p10)
			-- upvalues: FFlagBuildExperiencePromptQueueModule (upval), p2 (copy), AcpProtocolModule (upval), T (copy)
			local Queue = if FFlagBuildExperiencePromptQueueModule then p2.queue else nil
			
			if Queue == nil then
				return nil, {
					message = "Method not found",
					code = AcpProtocolModule.ErrorCodes.MethodNotFound
				}
			end
			local Entry = T[p10.sessionId]
			local Data = if Entry == nil or Entry.closedUtc ~= nil then {
				message = "session not found",
				code = AcpProtocolModule.ErrorCodes.NotFound
			} else nil
			
			if Data then
				return nil, Data
			else
				return Queue.get(p10)
			end
		end,
		[AcpProtocolModule.Methods.QueueApply] = function(p10)
			-- upvalues: FFlagBuildExperiencePromptQueueModule (upval), p2 (copy), AcpProtocolModule (upval), T (copy)
			local Queue = if FFlagBuildExperiencePromptQueueModule then p2.queue else nil
			
			if Queue == nil then
				return nil, {
					message = "Method not found",
					code = AcpProtocolModule.ErrorCodes.MethodNotFound
				}
			end
			local Entry = T[p10.sessionId]
			local Data = if Entry == nil or Entry.closedUtc ~= nil then {
				message = "session not found",
				code = AcpProtocolModule.ErrorCodes.NotFound
			} else nil
			
			if Data then
				return nil, Data
			else
				return Queue.apply(p10)
			end
		end,
		[AcpProtocolModule.Methods.SessionReadTasks] = function(p10)
			-- upvalues: T (copy), AcpProtocolModule (upval)
			local Entry = T[p10.sessionId]
			local Data = if Entry == nil or Entry.closedUtc ~= nil then {
				message = "session not found",
				code = AcpProtocolModule.ErrorCodes.NotFound
			} else nil
			
			if Data then
				return nil, Data
			else
				return { tasks = {} }, nil
			end
		end,
		[AcpProtocolModule.Methods.SessionCancel] = function(p10)
			-- upvalues: T (copy), AcpProtocolModule (upval), Queue (copy), Count1 (ref)
			local Entry = T[p10.sessionId]
			local Data = if Entry == nil or Entry.closedUtc ~= nil then {
				message = "session not found",
				code = AcpProtocolModule.ErrorCodes.NotFound
			} else nil
			
			if Data then
				return nil, Data
			end
			if Queue ~= nil and Count1 > 0 then
				Queue.serverPause("stopped")
			end
			return {}, nil
		end,
		[AcpProtocolModule.Methods.SessionDelete] = function(p10)
			-- upvalues: T (copy), AcpProtocolModule (upval)
			local Entry = T[p10.sessionId]
			
			if Entry == nil then
				return nil, {
					message = "session not found",
					code = AcpProtocolModule.ErrorCodes.NotFound
				}
			else
				Entry.closedUtc = DateTime.now():ToIsoDate()
				
				return {}, nil
			end
		end,
		[AcpProtocolModule.Methods.SessionUpdateInfo] = function(p10)
			-- upvalues: T (copy), AcpProtocolModule (upval)
			local Entry = T[p10.sessionId]
			local v2 = nil
			local Data = nil
			
			if Entry == nil or Entry.closedUtc ~= nil then
				v2 = nil
				Data = {
					message = "session not found",
					code = AcpProtocolModule.ErrorCodes.NotFound
				}
			else
				v2 = Entry
				Data = nil
			end
			if Data then
				return nil, Data
			end
			if p10.title ~= nil then
				v2.title = p10.title
				v2.updatedUtc = DateTime.now():ToIsoDate()
			end
			return {}, nil
		end,
		[AcpProtocolModule.Methods.SessionSaveAndPublish] = function(_)
			return { status = "success", version = "1" }, nil
		end,
		[AcpProtocolModule.Methods.AdCampaignEligibility] = function(p10)
			-- upvalues: AcpProtocolModule (upval)
			if typeof(p10.universeId) ~= "number" or p10.universeId <= 0 then
				return nil, {
					message = "universeId is required",
					code = AcpProtocolModule.ErrorCodes.InvalidParams
				}
			else
				return {
					schemaVersion = 2,
					userEligible = true,
					universeEligible = true,
					freeCreditsRemaining = 1,
					cardType = "promote_free",
					ineligibleReasons = {},
					offer = { displayAmountRobux = 0, durationDays = 3 },
					offers = {
						{
							campaignOption = "feedback",
							fundingType = "free",
							durationDays = 3,
							priceRobux = 500
						},
						{
							campaignOption = "plays",
							fundingType = "paid",
							durationDays = 7,
							priceRobux = 2000
						}
					}
				}, nil
			end
		end,
		[AcpProtocolModule.Methods.AdCampaignCheckFunds] = function(p10)
			-- upvalues: AcpProtocolModule (upval)
			if p10.campaignOption == "feedback" or p10.campaignOption == "plays" then
				return { canFund = true, fundingSource = "robux" }, nil
			else
				return nil, {
					message = "campaignOption is required",
					code = AcpProtocolModule.ErrorCodes.InvalidParams
				}
			end
		end,
		[AcpProtocolModule.Methods.AdCampaignCreate] = function(p10)
			-- upvalues: AcpProtocolModule (upval)
			if typeof(p10.universeId) ~= "number" or p10.universeId <= 0 then
				return nil, {
					message = "universeId is required",
					code = AcpProtocolModule.ErrorCodes.InvalidParams
				}
			elseif typeof(p10.idempotencyKey) == "string" and p10.idempotencyKey ~= "" then
				return {
					campaignId = "mock_campaign_0001",
					status = "in_review",
					toolCallId = p10.toolCallId
				}, nil
			else
				return nil, {
					message = "idempotencyKey is required",
					code = AcpProtocolModule.ErrorCodes.InvalidParams
				}
			end
		end
	}
	
	local function dispatch(p10)
		-- upvalues: AcpProtocolModule (upval), T (copy), jsonError (upval), httpStatusForCode (upval), FFlagBuildExperiencePromptQueueModule (upval), p2 (copy), runResponder (copy), FFlagDataHydrationAccountReset (upval), jsonOk (upval), Methods (copy)
		if p10.method == AcpProtocolModule.Methods.SessionPrompt then
			local Entry = T[p10.params.sessionId]
			local v2 = nil
			local Data = nil
			
			if Entry == nil or Entry.closedUtc ~= nil then
				v2 = nil
				Data = {
					message = "session not found",
					code = AcpProtocolModule.ErrorCodes.NotFound
				}
			else
				v2 = Entry
				Data = nil
			end
			if Data then
				return (jsonError(p10.id, Data.code, Data.message, (httpStatusForCode(Data.code))))
			end
			local Queue = if FFlagBuildExperiencePromptQueueModule then p2.queue else nil
			local Roblox = if Queue == nil or typeof(p10.params._meta) ~= "table" then nil else p10.params._meta._roblox
			
			if Queue ~= nil and typeof(Roblox) == "table" and Roblox.queue == "v1" then
				local QueueClaim = Roblox.queueClaim
				local SubmitClaimResult = nil
				
				if typeof(QueueClaim) == "table" and typeof(QueueClaim.claimId) == "string" then
					SubmitClaimResult = Queue.submitClaim(QueueClaim.claimId)
				elseif Queue.hasPending() then
					SubmitClaimResult = "queue_nonempty"
				end
				if SubmitClaimResult ~= nil then
					return (jsonError(p10.id, AcpProtocolModule.ErrorCodes.Conflict, `queued prompt refused: {SubmitClaimResult}`, (httpStatusForCode(AcpProtocolModule.ErrorCodes.Conflict))))
				end
			end
			v2.updatedUtc = DateTime.now():ToIsoDate()
			runResponder(p10.id, p10.params.sessionId, p10.params.prompt or {})
			
			return if FFlagDataHydrationAccountReset then { statusCode = 202, responseBody = "" } else jsonOk(p10.id, {})
		else
			local Method = Methods[p10.method]
			
			if Method == nil then
				return (jsonError(p10.id, AcpProtocolModule.ErrorCodes.MethodNotFound, "Method not found: " .. p10.method, 404))
			else
				local Success, Result, Result3 = pcall(Method, p10.params or {})
				
				return if Success then if Result3 then jsonError(p10.id, Result3.code, Result3.message, (httpStatusForCode(Result3.code))) else jsonOk(p10.id, Result) else jsonError(p10.id, AcpProtocolModule.ErrorCodes.InternalError, tostring(Result), 500)
			end
		end
	end
	
	v1 = CreateCreatorAgentChatStoreModule({
		baseUrl = "mock://my-stats/v2",
		network = {
			request = function(p10, Callback: (any, any) -> ())
				-- upvalues: HttpService (upval), dispatch (copy)
				local Data = HttpService:JSONDecode(p10.body or "{}")
				
				if typeof(Data) == "table" and typeof(Data.result) == "table" and Data.result.tool_name == "ask_tool" then
					Callback(true, {
						statusCode = 200,
						responseBody = "{\"jsonrpc\":\"2.0\",\"id\":1,\"result\":{}}"
					})
					
					return function() end
				else
					Callback(true, (dispatch(Data)))
					
					return function() end
				end
			end
		}
	})
	
	return v1
end