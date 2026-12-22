local HttpService = game:GetService("HttpService")
local AcpProtocolModule = require(script.Parent.Acp.AcpProtocol)
local _ = require(script.Parent.types)
local FFlagDataHydrationAccountReset = require(script:FindFirstAncestor("DataHydration").Parent.SharedFlags).FFlagDataHydrationAccountReset
local CreateCreatorAgentChatStoreModule = require(script.Parent.createCreatorAgentChatStore)
local FFlagBuildExperiencePromptQueueModule = require(script.Parent.FFlagBuildExperiencePromptQueue)
local _ = require(script.Parent.Queue.mockQueueServerTypes)

local function _()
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
	local P8 = p1 or {}
	local ChunkDelay = P8.chunkDelay or 0.04
	local t = {}
	local Count = 0
	local t1 = {}
	local Copy = table.clone(P8.initialUnreadGames or {})
	local Copy1 = table.clone(P8.initialUnreadPlaytests or {})
	
	if P8.initialSessions then
		for _, initialSession in P8.initialSessions do
			Count += 1
			local SessionId = initialSession.sessionId or ("mock_seed_%08d"):format(Count)
			local IsoDate = DateTime.now():ToIsoDate()
			t[SessionId] = {
				closedUtc = nil,
				sessionId = SessionId,
				title = initialSession.title,
				createdUtc = IsoDate,
				updatedUtc = IsoDate
			}
		end
	end
	local function _(): string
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
	
	local function emitResponse(Id, p2)
		-- upvalues: v1 (ref)
		v1.ingestFrame({
			kind = "response",
			response = {
				jsonrpc = "2.0",
				id = Id,
				result = p2.result,
				error = p2.error
			}
		})
	end
	
	local function defaultResponder(p2)
		-- upvalues: streamWords (upval), ChunkDelay (copy)
		for _, value in streamWords((("Sure! I'll work on \"%s\" for you."):format(p2.promptText:sub(1, 60)))) do
			p2.emitText(value)
			p2.sleep(ChunkDelay)
		end
		p2.finish("end_turn")
	end
	
	local _ = function(p3)
		-- upvalues: streamWords (upval), ChunkDelay (copy)
		return function(p4)
			-- upvalues: streamWords (upval), p3 (copy), ChunkDelay (upval)
			for _, value in streamWords(p3) do
				p4.emitText(value)
				p4.sleep(ChunkDelay)
			end
			p4.finish("end_turn")
		end
	end
	
	local _ = function()
		-- upvalues: P8 (copy), defaultResponder (copy), streamWords (upval), ChunkDelay (copy)
		local Respond = P8.respond
		
		return if Respond == nil then defaultResponder elseif typeof(Respond) == "string" then function(p4)
			-- upvalues: streamWords (upval), Respond (copy), ChunkDelay (upval)
			for _, value in streamWords(Respond) do
				p4.emitText(value)
				p4.sleep(ChunkDelay)
			end
			p4.finish("end_turn")
		end else Respond
	end
	
	local Count1 = 0
	local Queue = if FFlagBuildExperiencePromptQueueModule then P8.queue else nil
	
	local function runResponder(Id, SessionId, Content)
		-- upvalues: Count1 (ref), t1 (copy), P8 (copy), emitNotification (copy), Queue (copy), emitResponse (copy), t (copy), defaultResponder (copy), streamWords (upval), ChunkDelay (copy), AcpProtocolModule (upval)
		Count1 += 1
		local Text = tostring(Id)
		local UserName: string = `{Text}:user`
		local AssistantName: string = `{Text}:assistant`
		local Text1 = ""
		
		for _, value in Content do
			if value.type == "text" and typeof(value.text) == "string" then
				if Text1 == "" then
					Text1 = value.text
				else
					Text1 ..= "\n" .. value.text
				end
			end
		end
		local function _(Update)
			-- upvalues: t1 (upval), SessionId (copy), P8 (upval), emitNotification (upval)
			local Entry = t1[SessionId] or 0
			t1[SessionId] = Entry + 1
			
			if P8.onSessionUpdate then
				P8.onSessionUpdate(Update, Entry)
			end
			emitNotification(SessionId, Update, Entry)
		end
		
		local Flag = false
		
		local _ = function(p4)
			-- upvalues: Count1 (upval), Queue (upval), SessionId (copy)
			Count1 -= 1
			
			if Queue == nil then return end
			if p4 then
				Queue.serverPause("failed")
				
				return
			else
				Queue.dispatchNext(SessionId)
			end
		end
		
		local _ = function(p4)
			-- upvalues: Flag (ref), t1 (upval), SessionId (copy), P8 (upval), emitNotification (upval), Count1 (upval), Queue (upval)
			if Flag then return end
			Flag = true
			local config = {
				sessionUpdate = "state_change",
				state = "idle",
				stop_reason = p4 or "end_turn"
			}
			local Entry = t1[SessionId] or 0
			t1[SessionId] = Entry + 1
			
			if P8.onSessionUpdate then
				P8.onSessionUpdate(config, Entry)
			end
			emitNotification(SessionId, config, Entry)
			local IsError = p4 == "error"
			Count1 -= 1
			
			if Queue == nil then return end
			if IsError then
				Queue.serverPause("failed")
				
				return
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
				
				return
			end
		end
		
		local config = { sessionUpdate = "state_change", state = "running" }
		local Entry = t1[SessionId] or 0
		t1[SessionId] = Entry + 1
		
		if P8.onSessionUpdate then
			P8.onSessionUpdate(config, Entry)
		end
		emitNotification(SessionId, config, Entry)
		local config1 = {
			sessionUpdate = "user_message",
			messageId = UserName,
			content = Content
		}
		local Entry1 = t1[SessionId] or 0
		t1[SessionId] = Entry1 + 1
		
		if P8.onSessionUpdate then
			P8.onSessionUpdate(config1, Entry1)
		end
		emitNotification(SessionId, config1, Entry1)
		local config2 = {
			sessionId = SessionId,
			promptText = Text1,
			promptBlocks = Content,
			sleep = task.wait,
			emitText = function(Text)
				-- upvalues: AssistantName (copy), t1 (upval), SessionId (copy), P8 (upval), emitNotification (upval)
				local config = {
					sessionUpdate = "agent_message_chunk",
					messageId = AssistantName,
					content = { type = "text", text = Text }
				}
				local Entry = t1[SessionId] or 0
				t1[SessionId] = Entry + 1
				
				if P8.onSessionUpdate then
					P8.onSessionUpdate(config, Entry)
				end
				emitNotification(SessionId, config, Entry)
			end,
			emitToolCall = function(Update)
				-- upvalues: t1 (upval), SessionId (copy), P8 (upval), emitNotification (upval)
				local config = {
					sessionUpdate = "tool_call_update",
					toolCallId = Update.toolCallId,
					title = Update.title,
					kind = Update.kind,
					status = Update.status,
					rawInput = Update.rawInput
				}
				local Entry = t1[SessionId] or 0
				t1[SessionId] = Entry + 1
				
				if P8.onSessionUpdate then
					P8.onSessionUpdate(config, Entry)
				end
				emitNotification(SessionId, config, Entry)
			end,
			updateToolCall = function(ToolCallId, Update)
				-- upvalues: t1 (upval), SessionId (copy), P8 (upval), emitNotification (upval)
				local config = {
					sessionUpdate = "tool_call_update",
					toolCallId = ToolCallId,
					status = Update.status,
					rawOutput = Update.rawOutput,
					content = Update.content
				}
				local Entry = t1[SessionId] or 0
				t1[SessionId] = Entry + 1
				
				if P8.onSessionUpdate then
					P8.onSessionUpdate(config, Entry)
				end
				emitNotification(SessionId, config, Entry)
			end,
			setTitle = function(Title)
				-- upvalues: t (upval), SessionId (copy), t1 (upval), P8 (upval), emitNotification (upval)
				local Entry = t[SessionId]
				
				if Entry then
					Entry.title = Title
					Entry.updatedUtc = DateTime.now():ToIsoDate()
				end
				local config = { sessionUpdate = "session_info_update", title = Title }
				local Entry1 = t1[SessionId] or 0
				t1[SessionId] = Entry1 + 1
				
				if P8.onSessionUpdate then
					P8.onSessionUpdate(config, Entry1)
				end
				emitNotification(SessionId, config, Entry1)
			end,
			finish = function(p4)
				-- upvalues: Flag (ref), t1 (upval), SessionId (copy), P8 (upval), emitNotification (upval), Count1 (upval), Queue (upval)
				if Flag then return end
				Flag = true
				local config = {
					sessionUpdate = "state_change",
					state = "idle",
					stop_reason = p4 or "end_turn"
				}
				local Entry = t1[SessionId] or 0
				t1[SessionId] = Entry + 1
				
				if P8.onSessionUpdate then
					P8.onSessionUpdate(config, Entry)
				end
				emitNotification(SessionId, config, Entry)
				local IsError = p4 == "error"
				Count1 -= 1
				
				if Queue == nil then return end
				if IsError then
					Queue.serverPause("failed")
					
					return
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
			-- upvalues: P8 (upval), defaultResponder (upval), streamWords (upval), ChunkDelay (upval), config2 (copy), failTurn (copy), AcpProtocolModule (upval), Flag (ref), t1 (upval), SessionId (copy), emitNotification (upval), Count1 (upval), Queue (upval)
			local Success, Result = pcall(function()
				-- upvalues: P8 (upval), defaultResponder (upval), streamWords (upval), ChunkDelay (upval), config2 (upval)
				local Respond = P8.respond;
				(if Respond == nil then defaultResponder elseif typeof(Respond) == "string" then function(p4)
					-- upvalues: streamWords (upval), Respond (copy), ChunkDelay (upval)
					for _, value in streamWords(Respond) do
						p4.emitText(value)
						p4.sleep(ChunkDelay)
					end
					p4.finish("end_turn")
				end else Respond)(config2)
				
				return nil
			end)
			
			if not Success then
				failTurn(AcpProtocolModule.ErrorCodes.InternalError, "Mock responder errored: " .. tostring(Result))
				
				return
			end
			if not Flag then
				if Flag then return end
				Flag = true
				local config1 = {
					sessionUpdate = "state_change",
					state = "idle",
					stop_reason = "end_turn"
				}
				local Entry = t1[SessionId] or 0
				t1[SessionId] = Entry + 1
				
				if P8.onSessionUpdate then
					P8.onSessionUpdate(config1, Entry)
				end
				emitNotification(SessionId, config1, Entry)
				Count1 -= 1
				
				if Queue == nil then return end
				Queue.dispatchNext(SessionId)
			end
		end)
	end
	
	local function startServerSentTurn(SessionId, p4, p5)
		-- upvalues: t (copy), runResponder (copy)
		local List = {}
		
		if p4.text ~= nil and p4.text ~= "" then
			table.insert(List, { type = "text", text = p4.text })
		end
		if p4.resources ~= nil then
			for _, resource in p4.resources do
				table.insert(List, resource)
			end
		end
		if p4.images ~= nil then
			for _, image in p4.images do
				table.insert(List, { type = "image", uri = image.uri })
			end
		end
		local Entry = t[SessionId]
		
		if Entry ~= nil then
			Entry.updatedUtc = DateTime.now():ToIsoDate()
		end
		runResponder(p5, SessionId, List)
	end
	
	if Queue ~= nil then
		Queue.setServerDispatch({
			isIdle = function(_): boolean
				-- upvalues: Count1 (ref)
				return Count1 == 0
			end,
			start = function(p6, p7, p8)
				-- upvalues: startServerSentTurn (copy)
				startServerSentTurn(p6, p7, p8)
			end
		})
	end
	local _ = function(p6)
		-- upvalues: t (copy), AcpProtocolModule (upval)
		local Entry = t[p6]
		
		if Entry == nil or Entry.closedUtc ~= nil then
			return nil, {
				message = "session not found",
				code = AcpProtocolModule.ErrorCodes.NotFound
			}
		else
			return Entry, nil
		end
	end
	
	local function sessionListEntry(p6)
		local config = {
			sessionId = p6.sessionId,
			title = p6.title,
			updatedAt = p6.updatedUtc
		}
		
		if p6.project ~= nil then
			config._meta = { _roblox = { universeId = p6.project.universeId } }
		end
		return config
	end
	
	local function unreadPage(p6, Cursor, ClampedValue: number)
		local Number: number = Cursor and tonumber(Cursor) or 0
		local List = {}
		
		for i = Number + 1, math.min(Number + ClampedValue, #p6) do
			table.insert(List, p6[i])
		end
		local NewNumber = Number + #List
		
		if NewNumber < #p6 then
			return List, (tostring(NewNumber))
		else
			return List, nil
		end
	end
	
	local config = {
		[AcpProtocolModule.Methods.UnreadSummary] = function()
			-- upvalues: Copy (copy), Copy1 (copy), P8 (copy)
			return {
				hasUnreadGames = #Copy > 0,
				hasUnreadPlaytests = #Copy1 > 0,
				reasonsVersion = if P8.supportsUnreadReasons then 1 else nil
			}, nil
		end,
		[AcpProtocolModule.Methods.UnreadList] = function(p7)
			-- upvalues: unreadPage (copy), Copy (copy), Copy1 (copy)
			local UnreadPageResult, UnreadPageResult2 = unreadPage(if p7.kind == "game" then Copy else Copy1, p7.cursor, (math.clamp(p7.limit or 20, 1, 100)))
			
			return {
				entries = UnreadPageResult,
				nextCursor = UnreadPageResult2
			}, nil
		end,
		[AcpProtocolModule.Methods.UnreadAck] = function(p7)
			-- upvalues: Copy (copy), Copy1 (copy), P8 (copy)
			local Copy2 = if p7.kind == "game" then Copy else Copy1
			for i, value in Copy2 do
				if value.universeId == p7.universeId then
					if P8.supportsUnreadReasons and p7.kind == "game" and p7.event ~= nil then
						local Reasons = value.reasons or { "activity" }
						local Reasons1 = {}
						
						for _, reason in Reasons do
							if reason == "content_rating" then
								table.insert(Reasons1, reason)
							end
						end
						if #Reasons1 > 0 then
							Copy2[i] = { universeId = value.universeId, reasons = Reasons1 }
							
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
		[AcpProtocolModule.Methods.SessionNew] = function(p8)
			-- upvalues: AcpProtocolModule (upval), Count (ref), t (copy), FFlagBuildExperiencePromptQueueModule (upval), P8 (copy), FFlagDataHydrationAccountReset (upval)
			local ExtractSessionNewProjectResult = AcpProtocolModule.extractSessionNewProject(p8)
			
			if ExtractSessionNewProjectResult == nil then
				return nil, {
					message = "_meta._roblox universeId/placeId is required on session/new",
					code = AcpProtocolModule.ErrorCodes.InvalidParams
				}
			end
			Count += 1
			local MockName: string = ("mock_%08d"):format(Count)
			local IsoDate = DateTime.now():ToIsoDate()
			t[MockName] = {
				title = nil,
				closedUtc = nil,
				sessionId = MockName,
				createdUtc = IsoDate,
				updatedUtc = IsoDate,
				project = ExtractSessionNewProjectResult
			}
			local QueueCapability = if FFlagBuildExperiencePromptQueueModule and P8.queue ~= nil then P8.queueCapability or { v = 1, dispatch = "server" } else nil
			
			if FFlagDataHydrationAccountReset and P8.models ~= nil then
				return {
					sessionId = MockName,
					_meta = {
						_roblox = { models = P8.models, queue = QueueCapability }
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
			-- upvalues: t (copy), sessionListEntry (copy)
			local List = {}
			
			for _, value in t do
				if value.closedUtc == nil then
					table.insert(List, (sessionListEntry(value)))
				end
			end
			table.sort(List, function(A, B): boolean
				return (B.updatedAt or "") < (A.updatedAt or "")
			end)
			
			return { sessions = List }, nil
		end,
		[AcpProtocolModule.Methods.SessionFindByUniverse] = function(p8)
			-- upvalues: AcpProtocolModule (upval), t (copy), sessionListEntry (copy)
			if typeof(p8.universeId) ~= "number" or p8.universeId == 0 then
				return nil, {
					message = "universeId is required",
					code = AcpProtocolModule.ErrorCodes.InvalidParams
				}
			end
			local List = {}
			
			for _, value in t do
				if value.closedUtc == nil and value.project ~= nil and value.project.universeId == p8.universeId then
					table.insert(List, (sessionListEntry(value)))
				end
			end
			table.sort(List, function(A, B): boolean
				return (B.updatedAt or "") < (A.updatedAt or "")
			end)
			
			return { sessions = List }, nil
		end,
		[AcpProtocolModule.Methods.SessionLoad] = function(p9)
			-- upvalues: t (copy), AcpProtocolModule (upval), FFlagDataHydrationAccountReset (upval), P8 (copy), FFlagBuildExperiencePromptQueueModule (upval)
			local Entry = t[p9.sessionId]
			local v2 = nil
			local config = nil
			
			if Entry == nil or Entry.closedUtc ~= nil then
				v2 = nil
				config = {
					message = "session not found",
					code = AcpProtocolModule.ErrorCodes.NotFound
				}
			else
				v2 = Entry
				config = nil
			end
			if config then
				return nil, config
			else
				return {
					_meta = {
						_roblox = {
							models = if FFlagDataHydrationAccountReset then P8.models else nil,
							queue = if FFlagBuildExperiencePromptQueueModule and P8.queue ~= nil and p9.historyPageToken == nil then P8.queueCapability or { v = 1, dispatch = "server" } else nil,
							universeId = if v2.project == nil then nil else v2.project.universeId
						}
					}
				}, nil
			end
		end,
		[AcpProtocolModule.Methods.QueueGet] = function(p9)
			-- upvalues: FFlagBuildExperiencePromptQueueModule (upval), P8 (copy), AcpProtocolModule (upval), t (copy)
			local Queue = if FFlagBuildExperiencePromptQueueModule then P8.queue else nil
			
			if Queue == nil then
				return nil, {
					message = "Method not found",
					code = AcpProtocolModule.ErrorCodes.MethodNotFound
				}
			end
			local Entry = t[p9.sessionId]
			local Config = if Entry == nil or Entry.closedUtc ~= nil then {
				message = "session not found",
				code = AcpProtocolModule.ErrorCodes.NotFound
			} else nil
			
			if Config then
				return nil, Config
			else
				return Queue.get(p9)
			end
		end,
		[AcpProtocolModule.Methods.QueueApply] = function(p9)
			-- upvalues: FFlagBuildExperiencePromptQueueModule (upval), P8 (copy), AcpProtocolModule (upval), t (copy)
			local Queue = if FFlagBuildExperiencePromptQueueModule then P8.queue else nil
			
			if Queue == nil then
				return nil, {
					message = "Method not found",
					code = AcpProtocolModule.ErrorCodes.MethodNotFound
				}
			end
			local Entry = t[p9.sessionId]
			local Config = if Entry == nil or Entry.closedUtc ~= nil then {
				message = "session not found",
				code = AcpProtocolModule.ErrorCodes.NotFound
			} else nil
			
			if Config then
				return nil, Config
			else
				return Queue.apply(p9)
			end
		end,
		[AcpProtocolModule.Methods.SessionReadTasks] = function(p9)
			-- upvalues: t (copy), AcpProtocolModule (upval)
			local Entry = t[p9.sessionId]
			local Config = if Entry == nil or Entry.closedUtc ~= nil then {
				message = "session not found",
				code = AcpProtocolModule.ErrorCodes.NotFound
			} else nil
			
			if Config then
				return nil, Config
			else
				return { tasks = {} }, nil
			end
		end,
		[AcpProtocolModule.Methods.SessionCancel] = function(p9)
			-- upvalues: t (copy), AcpProtocolModule (upval), Queue (copy), Count1 (ref)
			local Entry = t[p9.sessionId]
			local Config = if Entry == nil or Entry.closedUtc ~= nil then {
				message = "session not found",
				code = AcpProtocolModule.ErrorCodes.NotFound
			} else nil
			
			if Config then
				return nil, Config
			end
			if Queue ~= nil and Count1 > 0 then
				Queue.serverPause("stopped")
			end
			return {}, nil
		end,
		[AcpProtocolModule.Methods.SessionDelete] = function(p9)
			-- upvalues: t (copy), AcpProtocolModule (upval)
			local Entry = t[p9.sessionId]
			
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
		[AcpProtocolModule.Methods.SessionUpdateInfo] = function(p9)
			-- upvalues: t (copy), AcpProtocolModule (upval)
			local Entry = t[p9.sessionId]
			local v2 = nil
			local config = nil
			
			if Entry == nil or Entry.closedUtc ~= nil then
				v2 = nil
				config = {
					message = "session not found",
					code = AcpProtocolModule.ErrorCodes.NotFound
				}
			else
				v2 = Entry
				config = nil
			end
			if config then
				return nil, config
			end
			if p9.title ~= nil then
				v2.title = p9.title
				v2.updatedUtc = DateTime.now():ToIsoDate()
			end
			return {}, nil
		end,
		[AcpProtocolModule.Methods.SessionSaveAndPublish] = function(_)
			return { status = "success", version = "1" }, nil
		end,
		[AcpProtocolModule.Methods.AdCampaignEligibility] = function(p9)
			-- upvalues: AcpProtocolModule (upval)
			if typeof(p9.universeId) == "number" and p9.universeId > 0 then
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
			else
				return nil, {
					message = "universeId is required",
					code = AcpProtocolModule.ErrorCodes.InvalidParams
				}
			end
		end,
		[AcpProtocolModule.Methods.AdCampaignCheckFunds] = function(p9)
			-- upvalues: AcpProtocolModule (upval)
			if p9.campaignOption == "feedback" or p9.campaignOption == "plays" then
				return { canFund = true, fundingSource = "robux" }, nil
			else
				return nil, {
					message = "campaignOption is required",
					code = AcpProtocolModule.ErrorCodes.InvalidParams
				}
			end
		end,
		[AcpProtocolModule.Methods.AdCampaignCreate] = function(p9)
			-- upvalues: AcpProtocolModule (upval)
			if typeof(p9.universeId) ~= "number" or p9.universeId <= 0 then
				return nil, {
					message = "universeId is required",
					code = AcpProtocolModule.ErrorCodes.InvalidParams
				}
			elseif typeof(p9.idempotencyKey) == "string" and p9.idempotencyKey ~= "" then
				return {
					campaignId = "mock_campaign_0001",
					status = "in_review",
					toolCallId = p9.toolCallId
				}, nil
			else
				return nil, {
					message = "idempotencyKey is required",
					code = AcpProtocolModule.ErrorCodes.InvalidParams
				}
			end
		end
	}
	
	local function dispatch(p9)
		-- upvalues: AcpProtocolModule (upval), t (copy), jsonError (upval), httpStatusForCode (upval), FFlagBuildExperiencePromptQueueModule (upval), P8 (copy), runResponder (copy), FFlagDataHydrationAccountReset (upval), jsonOk (upval), config (copy)
		if p9.method == AcpProtocolModule.Methods.SessionPrompt then
			local Entry = t[p9.params.sessionId]
			local v2 = nil
			local config1 = nil
			
			if Entry == nil or Entry.closedUtc ~= nil then
				v2 = nil
				config1 = {
					message = "session not found",
					code = AcpProtocolModule.ErrorCodes.NotFound
				}
			else
				v2 = Entry
				config1 = nil
			end
			if config1 then
				return (jsonError(p9.id, config1.code, config1.message, (httpStatusForCode(config1.code))))
			end
			local Queue = if FFlagBuildExperiencePromptQueueModule then P8.queue else nil
			local Roblox = if Queue == nil or typeof(p9.params._meta) ~= "table" then nil else p9.params._meta._roblox
			
			if Queue ~= nil and typeof(Roblox) == "table" and Roblox.queue == "v1" then
				local QueueClaim = Roblox.queueClaim
				local SubmitClaimResult = nil
				
				if typeof(QueueClaim) == "table" and typeof(QueueClaim.claimId) == "string" then
					SubmitClaimResult = Queue.submitClaim(QueueClaim.claimId)
				elseif Queue.hasPending() then
					SubmitClaimResult = "queue_nonempty"
				end
				if SubmitClaimResult ~= nil then
					return (jsonError(p9.id, AcpProtocolModule.ErrorCodes.Conflict, `queued prompt refused: {SubmitClaimResult}`, (httpStatusForCode(AcpProtocolModule.ErrorCodes.Conflict))))
				end
			end
			v2.updatedUtc = DateTime.now():ToIsoDate()
			runResponder(p9.id, p9.params.sessionId, p9.params.prompt or {})
			
			return if FFlagDataHydrationAccountReset then { statusCode = 202, responseBody = "" } else jsonOk(p9.id, {})
		else
			local Entry1 = config[p9.method]
			
			if Entry1 == nil then
				return (jsonError(p9.id, AcpProtocolModule.ErrorCodes.MethodNotFound, "Method not found: " .. p9.method, 404))
			else
				local Success, Result, Result3 = pcall(Entry1, p9.params or {})
				
				return if Success then if Result3 then jsonError(p9.id, Result3.code, Result3.message, (httpStatusForCode(Result3.code))) else jsonOk(p9.id, Result) else jsonError(p9.id, AcpProtocolModule.ErrorCodes.InternalError, tostring(Result), 500)
			end
		end
	end
	
	v1 = CreateCreatorAgentChatStoreModule({
		baseUrl = "mock://my-stats/v2",
		network = {
			request = function(p9, Callback: (any, any) -> ())
				-- upvalues: HttpService (upval), dispatch (copy)
				local Data = HttpService:JSONDecode(p9.body or "{}")
				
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