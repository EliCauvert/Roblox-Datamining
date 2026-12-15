local BuildExperience = script:FindFirstAncestor("BuildExperience")
local HttpService = game:GetService("HttpService")
local _ = require(BuildExperience.Parent.DataHydration.CreatorAgentChat)
local BuildAppStorageModule = require(BuildExperience.Storage.BuildAppStorage)
local _ = require(script.Parent.PromptQueueTypes)

local function _(p1, p2): string
	return `{p1}:{p2}`
end

local _ = function(p1: number): boolean
	return type(p1) == "number" and (p1 == p1 and p1 > -1e999) and p1 < 1e999
end

local _ = function(Text: string): boolean
	return type(Text) == "string" and (#Text >= 1 and #Text <= 64) and string.match(Text, "^[%w_%-]+$") ~= nil
end

local _ = function(Text, p1)
	return if type(Text) == "string" and utf8.len(Text) ~= nil and utf8.len(Text) <= p1 then Text else nil
end

local function sanitizeImages(Images)
	if type(Images) ~= "table" then
		return nil
	end
	local List = {}
	
	for _, image in Images do
		local Uri1 = nil
		if type(image) == "table" then
			local Uri = image.uri
			Uri1 = if type(Uri) == "string" and utf8.len(Uri) ~= nil and utf8.len(Uri) <= 20000 then Uri else nil
		else
			Uri1 = nil
		end
		if Uri1 ~= nil and Uri1 ~= "" and #List < 8 then
			table.insert(List, { uri = Uri1 })
		end
	end
	return if #List > 0 then List else nil
end

local function sanitizeResources(Resources)
	if type(Resources) ~= "table" then
		return nil
	end
	local List = {}
	
	for _, resource in Resources do
		if type(resource) == "table" and #List < 16 then
			local Type1 = resource.type
			local Type2 = if type(Type1) == "string" and utf8.len(Type1) ~= nil and utf8.len(Type1) <= 100 then Type1 else nil
			
			if Type2 == "resource_link" then
				local Uri = resource.uri
				local Uri1 = if type(Uri) == "string" and utf8.len(Uri) ~= nil and utf8.len(Uri) <= 20000 then Uri else nil
				
				if Uri1 ~= nil then
					local Name = resource.name
					local MimeType = resource.mimeType
					table.insert(List, {
						type = Type2,
						uri = Uri1,
						name = (if type(Name) == "string" and utf8.len(Name) ~= nil and utf8.len(Name) <= 20000 then Name else nil) or Uri1,
						mimeType = if type(MimeType) == "string" and utf8.len(MimeType) ~= nil and utf8.len(MimeType) <= 200 then MimeType else nil
					})
				end
			elseif Type2 == "resource" and type(resource.resource) == "table" then
				local Resource = resource.resource
				local Uri = Resource.uri
				local Uri2 = if type(Uri) == "string" and utf8.len(Uri) ~= nil and utf8.len(Uri) <= 20000 then Uri else nil
				local Text = Resource.text
				local Text1 = if type(Text) == "string" and utf8.len(Text) ~= nil and utf8.len(Text) <= 40000 then Text else nil
				
				if Uri2 ~= nil and Text1 ~= nil then
					local MimeType = Resource.mimeType
					table.insert(List, {
						type = Type2,
						resource = {
							uri = Uri2,
							text = Text1,
							mimeType = if type(MimeType) == "string" and utf8.len(MimeType) ~= nil and utf8.len(MimeType) <= 200 then MimeType else nil
						}
					})
				end
			end
		end
	end
	return if #List > 0 then List else nil
end

local function sanitizeOp(Op)
	-- upvalues: sanitizeImages (copy), sanitizeResources (copy)
	if type(Op) ~= "table" then
		return nil
	end
	local Op1 = Op.op
	
	if Op1 == "add" then
		local Item = Op.item
		
		if type(Item) == "table" then
			local Id: string = Item.id
			
			if type(Id) == "string" and (#Id >= 1 and (#Id <= 64 and string.match(Id, "^[%w_%-]+$") ~= nil)) then
				local Text1 = nil
				if Item.text == nil then
					Text1 = nil
				else
					local Text = Item.text
					Text1 = if type(Text) == "string" and utf8.len(Text) ~= nil and utf8.len(Text) <= 100000 then Text else nil
				end
				if Item.text ~= nil and Text1 == nil then
					return nil
				end
				local SanitizeImagesResult = sanitizeImages(Item.images)
				local SanitizeResourcesResult = sanitizeResources(Item.resources)
				
				if (Text1 == nil or Text1 == "") and (SanitizeImagesResult == nil and SanitizeResourcesResult == nil) then
					return nil
				end
				local List = nil
				
				if SanitizeImagesResult ~= nil then
					List = {}
					
					for _, value in SanitizeImagesResult do
						table.insert(List, { uri = value.uri })
					end
				end
				return {
					op = "add",
					item = {
						id = Item.id,
						text = Text1,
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
				
				if type(ToIndex) == "number" and (ToIndex == ToIndex and (ToIndex > -1e999 and ToIndex < 1e999)) and Op.toIndex >= 1 and Op.toIndex <= 1000 then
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
	local v1 = 0
	
	if type(Outbox) ~= "table" then
		return List, 0
	end
	local Smallest = math.min(#Outbox, 200)
	local NewSmallest = v1 + (#Outbox - Smallest)
	local t = {}
	
	for i = 1, Smallest do
		local OutboxEntry = Outbox[i]
		local SanitizeOpResult = if type(OutboxEntry) == "table" then sanitizeOp(OutboxEntry.op) else nil
		
		if SanitizeOpResult ~= nil and type(OutboxEntry.key) == "string" and OutboxEntry.key ~= "" and #OutboxEntry.key <= 100 and not t[OutboxEntry.key] then
			local AddedAtMs: number = OutboxEntry.addedAtMs
			
			if type(AddedAtMs) == "number" and (AddedAtMs == AddedAtMs and (AddedAtMs > -1e999 and AddedAtMs < 1e999)) and ExpiryMs >= p1 - OutboxEntry.addedAtMs then
				t[OutboxEntry.key] = true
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
	-- upvalues: HttpService (copy), BuildAppStorageModule (copy), sanitizeOutbox (copy), dropNewest (copy)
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
	local Text: string = `{p2.userId}:{p2.sessionId}`
	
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
	
	local function _()
		-- upvalues: BuildAppStorageKeyEngineFeature (copy), readAll (copy), Text (copy)
		if not BuildAppStorageKeyEngineFeature then
			return nil
		end
		local All = readAll()
		
		if All == nil then
			return nil
		else
			local ServerPromptQueues = All.serverPromptQueues
			local ServerPromptQueue = if type(ServerPromptQueues) == "table" then ServerPromptQueues[Text] else nil
			
			return if type(ServerPromptQueue) == "table" then ServerPromptQueue else nil
		end
	end
	
	local function pruneEntries(ServerPromptQueues, SavedAtMs: number)
		-- upvalues: ExpiryMs (copy), MaxEntries (copy)
		local List = {}
		
		for Key, serverPromptQueue in ServerPromptQueues do
			local SavedAtMs1 = if type(serverPromptQueue) == "table" then serverPromptQueue.savedAtMs else nil
			
			if type(SavedAtMs1) == "number" and (SavedAtMs1 == SavedAtMs1 and (SavedAtMs1 > -1e999 and SavedAtMs1 < 1e999)) and ExpiryMs >= SavedAtMs - SavedAtMs1 then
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
		-- upvalues: BuildAppStorageKeyEngineFeature (copy), readAll (copy), Log (copy), Text (copy), NowMs (copy), pruneEntries (copy), Encode (copy), AppStorageService (copy), BuildAppStorageModule (upval)
		if not BuildAppStorageKeyEngineFeature then
			return false
		end
		local All, All2 = readAll()
		
		if All == nil then
			Log(`[ServerQueue] save failed reason={All2 or "read_error"}`)
			
			return false
		end
		local ServerPromptQueues = if type(All.serverPromptQueues) == "table" then All.serverPromptQueues else {}
		local ServerPromptQueue = ServerPromptQueues[Text]
		local ServerPromptQueue1 = if type(ServerPromptQueue) == "table" then ServerPromptQueue else {}
		
		if not Callback(ServerPromptQueue1) then
			return true
		end
		local NowMsResult = NowMs()
		ServerPromptQueue1.savedAtMs = NowMsResult
		local v2: boolean = type(ServerPromptQueue1.outbox) == "table" and #ServerPromptQueue1.outbox > 0
		ServerPromptQueues[Text] = if v2 then ServerPromptQueue1 else nil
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
	
	local _ = function(p3): number
		-- upvalues: Encode (copy)
		local Success, Result = pcall(Encode, p3)
		
		return if Success and type(Result) == "string" then #Result else 1e999
	end
	
	local t = {}
	
	return {
		load = function()
			-- upvalues: BuildAppStorageKeyEngineFeature (copy), readAll (copy), Text (copy), sanitizeOutbox (upval), NowMs (copy), ExpiryMs (copy), Log (copy), t (copy)
			local v2 = nil
			if BuildAppStorageKeyEngineFeature then
				local All = readAll()
				
				if All == nil then
					v2 = nil
				else
					local ServerPromptQueues = All.serverPromptQueues
					local ServerPromptQueue = if type(ServerPromptQueues) == "table" then ServerPromptQueues[Text] else nil
					v2 = if type(ServerPromptQueue) == "table" then ServerPromptQueue else nil
				end
			else
				v2 = nil
			end
			if v2 == nil then
				return {}
			end
			local SanitizeOutboxResult, SanitizeOutboxResult2 = sanitizeOutbox(v2.outbox, NowMs(), ExpiryMs)
			
			if SanitizeOutboxResult2 > 0 then
				Log(`[ServerQueue] outbox restore dropped={SanitizeOutboxResult2}`)
			end
			for _, value in SanitizeOutboxResult do
				t[value.key] = true
			end
			return SanitizeOutboxResult
		end,
		save = function(Tbl)
			-- upvalues: update (copy), sanitizeOutbox (upval), NowMs (copy), ExpiryMs (copy), t (copy), Encode (copy), MaxEntryBytes (copy), dropNewest (upval), Log (copy)
			update(function(p3): boolean
				-- upvalues: Tbl (copy), sanitizeOutbox (upval), NowMs (upval), ExpiryMs (upval), t (upval), Encode (upval), MaxEntryBytes (upval), dropNewest (upval), Log (upval)
				local Copy = table.clone(Tbl)
				
				for _, value in sanitizeOutbox(p3.outbox, NowMs(), ExpiryMs) do
					if not t[value.key] then
						table.insert(Copy, value)
					end
				end
				for _, value1 in Tbl do
					t[value1.key] = true
				end
				local t1 = {}
				
				for i, value2 in Copy do
					t1[value2] = i
				end
				table.sort(Copy, function(A, B): boolean
					-- upvalues: t1 (copy)
					return if A.addedAtMs == B.addedAtMs then t1[A] < t1[B] else A.addedAtMs < B.addedAtMs
				end)
				local Outbox = {}
				
				for _, value3 in Copy do
					table.insert(Outbox, {
						key = value3.key,
						op = value3.op,
						optimistic = value3.optimistic,
						addedAtMs = value3.addedAtMs,
						attempted = value3.attempted
					})
				end
				p3.outbox = Outbox
				local Total = 0
				while #Outbox > 0 do
					local Success, Result = pcall(Encode, p3)
					
					if MaxEntryBytes >= (if Success and type(Result) == "string" then #Result else 1e999) then break end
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