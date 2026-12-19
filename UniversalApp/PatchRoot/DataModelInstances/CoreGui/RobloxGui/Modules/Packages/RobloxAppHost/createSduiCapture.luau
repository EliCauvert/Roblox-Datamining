local Parent = script:FindFirstAncestor("RobloxAppHost").Parent
local HttpService = game:GetService("HttpService")
local CaptureFixtureModule = require(script.Parent.captureFixture)
local SummarizeProtoResponseModule = require(script.Parent.summarizeProtoResponse)

local function _(Text: string): string
	return (string.gsub(string.gsub(Text, "^%a+://[^/]*", ""), "%?.*$", ""))
end

local _ = function(p1)
	-- upvalues: SummarizeProtoResponseModule (copy), Parent (copy)
	local ProtoOfResult = SummarizeProtoResponseModule.protoOf(p1)
	
	if ProtoOfResult == nil then
		return nil
	end
	local ServiceContractsProtoModule = require(Parent.ServiceContractsProto)
	
	for i in string.gmatch(ProtoOfResult.package, "[^.]+") do
		ServiceContractsProtoModule = ServiceContractsProtoModule[i]
	end
	return ServiceContractsProtoModule[ProtoOfResult.request]
end

local function readPageRequest(p2, p3)
	-- upvalues: SummarizeProtoResponseModule (copy), Parent (copy)
	local ProtoOfResult = SummarizeProtoResponseModule.protoOf(p2)
	local v1 = nil
	
	if ProtoOfResult == nil then
		v1 = nil
	else
		local ServiceContractsProtoModule = require(Parent.ServiceContractsProto)
		
		for i in string.gmatch(ProtoOfResult.package, "[^.]+") do
			ServiceContractsProtoModule = ServiceContractsProtoModule[i]
		end
		v1 = ServiceContractsProtoModule[ProtoOfResult.request]
	end
	if v1 == nil then
		return nil
	end
	local Success, Result = pcall(v1.decode, buffer.fromstring(p3))
	
	if not Success then
		return nil
	end
	local Capabilities = {}
	local ClientCapabilities = Result.client_capabilities
	
	if ClientCapabilities and ClientCapabilities.enabled_capabilities then
		for _, enabledCapability in ClientCapabilities.enabled_capabilities do
			table.insert(Capabilities, (tostring(enabledCapability)))
		end
	end
	Result.cached_roblox_component_to_template_id = {}
	
	return {
		platform = if ClientCapabilities then ClientCapabilities.platform else nil,
		capabilities = Capabilities,
		body = buffer.tostring(Result:encode())
	}
end

local function currentUser()
	local LocalPlayer = game:GetService("Players").LocalPlayer
	
	return if LocalPlayer == nil then nil else {
		userId = LocalPlayer.UserId,
		name = LocalPlayer.Name,
		displayName = LocalPlayer.DisplayName
	}
end

local function parseFrames(List)
	-- upvalues: HttpService (copy)
	local List1 = {}
	
	for _, value in List do
		local Success, Result = pcall(HttpService.JSONDecode, HttpService, value)
		
		if not Success or type(Result) ~= "table" then
			return nil
		end
		table.insert(List1, Result)
	end
	return List1
end

return function(p4)
	-- upvalues: currentUser (copy), readPageRequest (copy), SummarizeProtoResponseModule (copy), CaptureFixtureModule (copy), parseFrames (copy), HttpService (copy)
	local SinkUrl = p4.sinkUrl or "http://localhost:8765/fixture"
	local GetUser = p4.getUser or currentUser
	local ReadRequest = p4.readRequest or readPageRequest
	local DecodeResponse = p4.decodeResponse or SummarizeProtoResponseModule.decodedJson
	local DecodeFrames = p4.decodeFrames or SummarizeProtoResponseModule.decodedFrames
	local Today = p4.today or function(): string
		return (os.date("!%Y-%m-%d"))
	end
	local Clock = p4.clock or function(): string
		return (os.date("%H:%M:%S"))
	end
	local List = {}
	local Id = 1
	local t = {}
	
	local function _()
		-- upvalues: t (copy)
		for i in t do
			i()
		end
	end
	
	local _ = function(Id)
		-- upvalues: List (copy)
		for _, value in List do
			if value.id == Id then
				return value
			end
		end
		return nil
	end
	
	return {
		prepare = function(Tbl)
			-- upvalues: ReadRequest (copy), Id (ref), Clock (copy), CaptureFixtureModule (upval), List (copy), t (copy)
			local Body = Tbl.body
			
			if Tbl.method ~= "POST" or Body == nil then
				return Tbl, nil
			end
			local Replaced = string.gsub(string.gsub(Tbl.url, "^%a+://[^/]*", ""), "%?.*$", "")
			local Request = ReadRequest(Replaced, Body)
			
			if Request == nil then
				return Tbl, nil
			end
			local config = {
				status = nil,
				body = nil,
				id = Id,
				path = Replaced,
				method = Tbl.method,
				time = Clock(),
				refused = CaptureFixtureModule.refusalForRequest(Request.platform),
				platform = Request.platform,
				capabilities = Request.capabilities,
				templateIds = {},
				webTemplateIds = {}
			}
			Id += 1
			table.insert(List, config)
			
			if #List > 12 then
				table.remove(List, 1)
			end
			for i in t do
				i()
			end
			local Copy = table.clone(Tbl)
			Copy.body = Request.body
			
			return Copy, config.id
		end,
		complete = function(Id, p5)
			-- upvalues: List (copy), DecodeFrames (copy), parseFrames (upval), CaptureFixtureModule (upval), t (copy), DecodeResponse (copy), HttpService (upval)
			local v2 = nil
			
			for _, value in List do
				if value.id == Id then
					v2 = value
					break
				end
			end
			if v2 == nil then return end
			v2.status = p5.status
			
			if p5.ok then
				v2.body = p5.body
				local DecodeFramesResult = DecodeFrames(v2.path, p5.body)
				
				if DecodeFramesResult == nil then
					local DecodeResponseResult = DecodeResponse(v2.path, p5.body)
					
					if DecodeResponseResult ~= nil then
						local Success, Result = pcall(HttpService.JSONDecode, HttpService, DecodeResponseResult)
						
						if Success and type(Result) == "table" then
							v2.templateIds = CaptureFixtureModule.templateIds(Result)
							v2.webTemplateIds = CaptureFixtureModule.webTemplateIds(v2.templateIds)
						end
					end
				else
					local ParseFramesResult = parseFrames(DecodeFramesResult)
					
					if ParseFramesResult ~= nil then
						v2.frames = #ParseFramesResult
						v2.templateIds = CaptureFixtureModule.templateIdsOfFrames(ParseFramesResult)
						v2.webTemplateIds = CaptureFixtureModule.webTemplateIds(v2.templateIds)
					end
					for i in t do
						i()
					end
					return
				end
			end
			for i1 in t do
				i1()
			end
		end,
		entries = function()
			-- upvalues: List (copy)
			return List
		end,
		save = function(Id, Text: string, Callback)
			-- upvalues: List (copy), DecodeFrames (copy), parseFrames (upval), DecodeResponse (copy), HttpService (upval), GetUser (copy), CaptureFixtureModule (upval), Today (copy), p4 (copy), SinkUrl (copy)
			local v3 = nil
			
			for _, value in List do
				if value.id == Id then
					v3 = value
					break
				end
			end
			if v3 == nil then
				return Callback("refused: that response is no longer listed")
			end
			if v3.refused then
				return Callback(`refused: {v3.refused}`)
			end
			if string.match(Text, "^[%w_%-%.]+%.json$") == nil or string.find(Text, "..", 1, true) then
				return Callback(`refused: {Text} is not a plain .json file name`)
			end
			local Body = v3.body
			
			if Body == nil then
				return Callback(`refused: no successful response yet (status {v3.status or "pending"})`)
			end
			local DecodeFramesResult = DecodeFrames(v3.path, Body)
			local ParseFramesResult = if DecodeFramesResult then parseFrames(DecodeFramesResult) else nil
			
			if DecodeFramesResult and ParseFramesResult == nil then
				return Callback("refused: a streamed frame has no JSON form")
			end
			local DecodeResponseResult = if ParseFramesResult then "{}" else DecodeResponse(v3.path, Body)
			
			if DecodeResponseResult == nil then
				return Callback("refused: the response did not decode with the page's response message")
			end
			local Success, Result = pcall(function()
				-- upvalues: HttpService (upval), DecodeResponseResult (copy)
				return (HttpService:JSONDecode(DecodeResponseResult))
			end)
			
			if not Success then
				return Callback("refused: the decoded response has no JSON form")
			end
			local User = GetUser()
			local StripFramesResult = if ParseFramesResult then CaptureFixtureModule.stripFrames(ParseFramesResult) else CaptureFixtureModule.stripUserData(Result)
			
			if ParseFramesResult then
				Result = { frames = ParseFramesResult }
			end
			local User1 = if User then CaptureFixtureModule.findUser(Result, User) else nil
			
			if User1 then
				return Callback(`refused: {User1} still appears in the response after stripping`)
			else
				Result.provenance = CaptureFixtureModule.provenanceFor({
					cachedTemplateMapSent = false,
					endpoint = `{v3.method} {v3.path}`,
					capabilities = v3.capabilities,
					signedIn = User ~= nil and (User.userId ~= nil and User.userId > 0),
					date = Today(),
					templateIds = if ParseFramesResult then CaptureFixtureModule.templateIdsOfFrames(ParseFramesResult) else CaptureFixtureModule.templateIds(Result),
					strippedKeys = StripFramesResult,
					frameCount = if ParseFramesResult then #ParseFramesResult else nil
				})
				p4.transport.request({
					method = "POST",
					url = SinkUrl,
					headers = { ["Content-Type"] = "application/json" },
					body = HttpService:JSONEncode({
						requestPath = v3.path,
						fileName = Text,
						fixture = Result
					})
				}, function(p6)
					-- upvalues: Callback (copy)
					if p6.ok then
						Callback(`saved: {p6.body}`)
						
						return
					else
						Callback(`sink answered {p6.status}: {p6.body} (is dev/capture-sink.sh running?)`)
					end
				end)
			end
		end,
		subscribe = function(Key)
			-- upvalues: t (copy)
			t[Key] = true
			
			return function()
				-- upvalues: t (upval), Key (copy)
				t[Key] = nil
			end
		end
	}
end