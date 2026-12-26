-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 15.0ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local HttpService = game:GetService("HttpService")
local _ = require(Parent.DataHydration.CreatorAgentChat)
local BuildAppStorageModule = require(BuildExperience.Storage.BuildAppStorage)
local _ = require(script.Parent.PromptQueueTypes)

local function entryKey(UserId, SessionId): string --[[ Line: 61 | Recovered 1 call inlined by the compiler ]]
	return `{UserId}:{SessionId}`
end

local function isFiniteNumber(A: number): boolean
	return type(A) == "number" and (A == A and A > -math.huge) and A < math.huge
end

local function isValidId(Text: string): boolean
	return type(Text) == "string" and (#Text >= 1 and #Text <= 64) and string.match(Text, "^[%w_%-]+$") ~= nil
end

local function validString(Text, A) --[[ Line: 76 | Recovered 9 calls inlined by the compiler ]]
	return if type(Text) == "string" and utf8.len(Text) ~= nil and utf8.len(Text) <= A then Text else nil
end

local function sanitizeImages(Images)
	-- upvalues: validString (copy)
	if type(Images) ~= "table" then
		return nil
	end
	local List = {}
	
	for _, Image in Images do
		local ValidStringResult = nil
		if type(Image) == "table" then
			local Uri = Image.uri
			ValidStringResult = validString(Uri, 20000)
		else
			ValidStringResult = nil
		end
		if ValidStringResult ~= nil and ValidStringResult ~= "" and #List < 8 then
			table.insert(List, { uri = ValidStringResult })
		end
	end
	return if #List > 0 then List else nil
end

local function sanitizeResources(Resources)
	-- upvalues: validString (copy)
	if type(Resources) ~= "table" then
		return nil
	end
	local List = {}
	
	for _, Resource in Resources do
		if type(Resource) == "table" and #List < 16 then
			local Type1 = Resource.type
			local ValidStringResult = validString(Type1, 100)
			
			if ValidStringResult == "resource_link" then
				local Uri = Resource.uri
				local ValidStringResult1 = validString(Uri, 20000)
				
				if ValidStringResult1 ~= nil then
					local Name = Resource.name
					local MimeType = Resource.mimeType
					table.insert(List, {
						type = ValidStringResult,
						uri = ValidStringResult1,
						name = validString(Name, 20000) or ValidStringResult1,
						mimeType = validString(MimeType, 200)
					})
				end
			elseif ValidStringResult == "resource" and type(Resource.resource) == "table" then
				local Resource1 = Resource.resource
				local Uri = Resource1.uri
				local ValidStringResult2 = validString(Uri, 20000)
				local Text = Resource1.text
				local ValidStringResult3 = validString(Text, 40000)
				
				if ValidStringResult2 ~= nil and ValidStringResult3 ~= nil then
					local MimeType = Resource1.mimeType
					table.insert(List, {
						type = ValidStringResult,
						resource = {
							uri = ValidStringResult2,
							text = ValidStringResult3,
							mimeType = validString(MimeType, 200)
						}
					})
				end
			end
		end
	end
	return if #List > 0 then List else nil
end

local function sanitizeOp(Op)
	-- upvalues: sanitizeImages (copy), sanitizeResources (copy), validString (copy)
	if type(Op) ~= "table" then
		return nil
	end
	local Op1 = Op.op
	
	if Op1 == "add" then
		local Item = Op.item
		
		if type(Item) == "table" then
			local Id: string = Item.id
			
			if type(Id) == "string" and (#Id >= 1 and (#Id <= 64 and string.match(Id, "^[%w_%-]+$") ~= nil)) then
				local ValidStringResult = nil
				if Item.text == nil then
					ValidStringResult = nil
				else
					local Text = Item.text
					ValidStringResult = validString(Text, 100000)
				end
				if Item.text ~= nil and ValidStringResult == nil then
					return nil
				end
				local SanitizeImagesResult = sanitizeImages(Item.images)
				local SanitizeResourcesResult = sanitizeResources(Item.resources)
				
				if (ValidStringResult == nil or ValidStringResult == "") and (SanitizeImagesResult == nil and SanitizeResourcesResult == nil) then
					return nil
				end
				local List = nil
				
				if SanitizeImagesResult ~= nil then
					List = {}
					
					for _, Value in SanitizeImagesResult do
						table.insert(List, { uri = Value.uri })
					end
				end
				return {
					op = "add",
					item = {
						id = Item.id,
						text = ValidStringResult,
						resources = SanitizeResourcesResult,
						images = List
					}
				}
			end
		end
		return nil
	else
		if Op1 == "remove" then
			local Id: string = Op.id
			
			if type(Id) == "string" and (#Id >= 1 and (#Id <= 64 and string.match(Id, "^[%w_%-]+$") ~= nil)) then
				return { op = "remove", id = Op.id }
			end
		elseif Op1 == "move" then
			local Id: string = Op.id
			
			if type(Id) == "string" and (#Id >= 1 and (#Id <= 64 and string.match(Id, "^[%w_%-]+$") ~= nil)) then
				local ToIndex: number = Op.toIndex
				
				if type(ToIndex) == "number" and (ToIndex == ToIndex and (ToIndex > -math.huge and ToIndex < math.huge)) and Op.toIndex >= 1 and Op.toIndex <= 1000 then
					return {
						op = "move",
						id = Op.id,
						toIndex = math.floor(Op.toIndex)
					}
				end
			end
		elseif Op1 == "pause" then
			if Op.reason == "failed" or Op.reason == "stopped" then
				return { op = "pause", reason = Op.reason }
			end
		elseif Op1 == "resume" then
			return { op = "resume" }
		end
		return nil
	end
end

local function sanitizeOutbox(Outbox, p1, ExpiryMs)
	-- upvalues: sanitizeOp (copy)
	local List = {}
	local A = 0
	
	if type(Outbox) ~= "table" then
		return List, 0
	end
	local Smallest = math.min(#Outbox, 200)
	local NewSmallest = A + (#Outbox - Smallest)
	local T = {}
	
	for i = 1, Smallest do
		local OutboxEntry = Outbox[i]
		local SanitizeOpResult = if type(OutboxEntry) == "table" then sanitizeOp(OutboxEntry.op) else nil
		
		if SanitizeOpResult ~= nil and type(OutboxEntry.key) == "string" and OutboxEntry.key ~= "" and #OutboxEntry.key <= 100 and not T[OutboxEntry.key] then
			local AddedAtMs: number = OutboxEntry.addedAtMs
			
			if type(AddedAtMs) == "number" and (AddedAtMs == AddedAtMs and (AddedAtMs > -math.huge and AddedAtMs < math.huge)) and not (ExpiryMs < p1 - OutboxEntry.addedAtMs) then
				T[OutboxEntry.key] = true
				table.insert(List, {
					key = OutboxEntry.key,
					op = SanitizeOpResult,
					optimistic = OutboxEntry.optimistic == true,
					addedAtMs = OutboxEntry.addedAtMs,
					attempted = OutboxEntry.attempted == true or nil
				})
				continue
			end
		end
		NewSmallest += 1
	end
	return List, NewSmallest
end

local function dropNewest(List): number
	local Op = nil
	for i = #List, 1, -1 do
		Op = List[i].op
		
		if Op.op ~= "add" then
			continue
		end
		local Id = Op.item.id
		local Count = 0
		
		for i1 = #List, 1, -1 do
			local Op1 = List[i1].op
			
			if Op1.op == "add" and Op1.item.id == Id or (if Op1.op == "remove" then Op1.id == Id else Op1.op == "move" and Op1.id == Id) then
				table.remove(List, i1)
				Count += 1
			end
		end
		return Count
	end
	table.remove(List)
	
	return 1
end

return function(p2)
	-- upvalues: HttpService (copy), BuildAppStorageModule (copy), sanitizeOutbox (copy), dropNewest (copy), entryKey (copy)
	local AppStorageService = p2.appStorageService or game:GetService("AppStorageService")
	local BuildAppStorageKeyEngineFeature = if p2.enabled == nil then game:GetEngineFeature("BuildAppStorageKey") else p2.enabled
	local NowMs = p2.nowMs or function()
		return DateTime.now().UnixTimestampMillis
	end
	local ExpiryMs = p2.expiryMs or 86400000
	local MaxEntries = p2.maxEntries or 8
	local MaxEntryBytes = p2.maxEntryBytes or 48000
	local Encode = p2.encode or function(Input)
		-- upvalues: HttpService (upval)
		return HttpService:JSONEncode(Input)
	end
	local Decode = p2.decode or function(Input)
		-- upvalues: HttpService (upval)
		return HttpService:JSONDecode(Input)
	end
	local Log = p2.log or function(_) end
	local EntryKeyResult: string = entryKey(p2.userId, p2.sessionId)
	
	local function readAll()
		-- upvalues: AppStorageService (copy), BuildAppStorageModule (upval), Decode (copy)
		local Success, Result = pcall(function()
			-- upvalues: AppStorageService (upval), BuildAppStorageModule (upval)
			return AppStorageService:GetItem(BuildAppStorageModule.STORAGE_KEY)
		end)
		
		if not Success then
			return nil, "read_error"
		elseif type(Result) ~= "string" or Result == "" then
			return {}, nil
		else
			local Success1, Result1 = pcall(Decode, Result)
			
			if Success1 and type(Result1) == "table" then
				return Result1, nil
			else
				return nil, "malformed"
			end
		end
	end
	
	local function readEntry() --[[ Line: 281 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: BuildAppStorageKeyEngineFeature (copy), readAll (copy), EntryKeyResult (copy)
		if not BuildAppStorageKeyEngineFeature then
			return nil
		end
		local All = readAll()
		
		if All == nil then
			return nil
		else
			local ServerPromptQueues = All.serverPromptQueues
			local ServerPromptQueue = if type(ServerPromptQueues) == "table" then ServerPromptQueues[EntryKeyResult] else nil
			
			return if type(ServerPromptQueue) == "table" then ServerPromptQueue else nil
		end
	end
	
	local function pruneEntries(ServerPromptQueues, SavedAtMs: number)
		-- upvalues: ExpiryMs (copy), MaxEntries (copy)
		local List = {}
		
		for Key, ServerPromptQueue in ServerPromptQueues do
			local SavedAtMs1 = if type(ServerPromptQueue) == "table" then ServerPromptQueue.savedAtMs else nil
			
			if type(SavedAtMs1) == "number" and (SavedAtMs1 == SavedAtMs1 and (SavedAtMs1 > -math.huge and SavedAtMs1 < math.huge)) and not (ExpiryMs < SavedAtMs - SavedAtMs1) then
				table.insert(List, { key = Key, savedAtMs = SavedAtMs1 })
			else
				ServerPromptQueues[Key] = nil
			end
		end
		table.sort(List, function(A, B): boolean
			return B.savedAtMs < A.savedAtMs
		end)
		
		for i = MaxEntries + 1, #List do
			ServerPromptQueues[List[i].key] = nil
		end
	end
	
	local function update(Callback): boolean
		-- upvalues: BuildAppStorageKeyEngineFeature (copy), readAll (copy), Log (copy), EntryKeyResult (copy), NowMs (copy), pruneEntries (copy), Encode (copy), AppStorageService (copy), BuildAppStorageModule (upval)
		if not BuildAppStorageKeyEngineFeature then
			return false
		end
		local All, All2 = readAll()
		
		if All == nil then
			Log(`[ServerQueue] save failed reason={All2 or "read_error"}`)
			
			return false
		end
		local ServerPromptQueues = if type(All.serverPromptQueues) == "table" then All.serverPromptQueues else {}
		local ServerPromptQueue = ServerPromptQueues[EntryKeyResult]
		local ServerPromptQueue1 = if type(ServerPromptQueue) == "table" then ServerPromptQueue else {}
		
		if not Callback(ServerPromptQueue1) then
			return true
		end
		local NowMsResult = NowMs()
		ServerPromptQueue1.savedAtMs = NowMsResult
		local Enabled: boolean = type(ServerPromptQueue1.outbox) == "table" and #ServerPromptQueue1.outbox > 0
		ServerPromptQueues[EntryKeyResult] = if Enabled then ServerPromptQueue1 else nil
		pruneEntries(ServerPromptQueues, NowMsResult)
		All.serverPromptQueues = if next(ServerPromptQueues) == nil then nil else ServerPromptQueues
		local Success, Result = pcall(Encode, All)
		
		if not Success or type(Result) ~= "string" then
			Log("[ServerQueue] save failed reason=encode")
			
			return false
		elseif pcall(function()
			-- upvalues: AppStorageService (upval), BuildAppStorageModule (upval), Result (copy)
			AppStorageService:SetItem(BuildAppStorageModule.STORAGE_KEY, Result)
			AppStorageService:Flush()
		end) then
			return true
		else
			Log("[ServerQueue] save failed reason=write_error")
			
			return false
		end
	end
	
	local function entrySize(p3): number
		-- upvalues: Encode (copy)
		local Success, Result = pcall(Encode, p3)
		
		return if Success and type(Result) == "string" then #Result else math.huge
	end
	
	local T = {}
	
	return {
		load = function()
			-- upvalues: BuildAppStorageKeyEngineFeature (copy), readAll (copy), EntryKeyResult (copy), sanitizeOutbox (upval), NowMs (copy), ExpiryMs (copy), Log (copy), T (copy), readEntry (copy)
			local Entry = readEntry()
			if Entry == nil then
				return {}
			end
			local SanitizeOutboxResult, SanitizeOutboxResult2 = sanitizeOutbox(Entry.outbox, NowMs(), ExpiryMs)
			
			if SanitizeOutboxResult2 > 0 then
				Log(`[ServerQueue] outbox restore dropped={SanitizeOutboxResult2}`)
			end
			for _, Value in SanitizeOutboxResult do
				T[Value.key] = true
			end
			return SanitizeOutboxResult
		end,
		save = function(Tbl)
			-- upvalues: update (copy), sanitizeOutbox (upval), NowMs (copy), ExpiryMs (copy), T (copy), Encode (copy), MaxEntryBytes (copy), dropNewest (upval), Log (copy)
			update(function(p3): boolean
				-- upvalues: Tbl (copy), sanitizeOutbox (upval), NowMs (upval), ExpiryMs (upval), T (upval), Encode (upval), MaxEntryBytes (upval), dropNewest (upval), Log (upval)
				local Copy = table.clone(Tbl)
				
				for _, Value in sanitizeOutbox(p3.outbox, NowMs(), ExpiryMs) do
					if not T[Value.key] then
						table.insert(Copy, Value)
					end
				end
				for _, Value in Tbl do
					T[Value.key] = true
				end
				local T1 = {}
				
				for i, Value1 in Copy do
					T1[Value1] = i
				end
				table.sort(Copy, function(A, B): boolean
					-- upvalues: T1 (copy)
					return if A.addedAtMs == B.addedAtMs then T1[A] < T1[B] else A.addedAtMs < B.addedAtMs
				end)
				local Outbox = {}
				
				for _, Value2 in Copy do
					table.insert(Outbox, {
						key = Value2.key,
						op = Value2.op,
						optimistic = Value2.optimistic,
						addedAtMs = Value2.addedAtMs,
						attempted = Value2.attempted
					})
				end
				p3.outbox = Outbox
				local Total = 0
				while #Outbox > 0 do
					local Success, Result = pcall(Encode, p3)
					
					if not (MaxEntryBytes < (if Success and type(Result) == "string" then #Result else math.huge)) then break end
					Total += dropNewest(Outbox)
				end
				if Total > 0 then
					Log(`[ServerQueue] outbox too large for storage, not saved={Total}`)
				end
				if #Outbox == 0 then
					p3.outbox = nil
				end
				return true
			end)
		end
	}
end