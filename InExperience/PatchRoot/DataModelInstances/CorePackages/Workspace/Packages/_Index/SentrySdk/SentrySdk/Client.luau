-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.7ms ]]

local RobloxTransportModule = require(script.Parent.RobloxTransport)
local VersionModule = require(script.Parent.Version)
local IsStudio = game:GetService("RunService"):IsStudio()

local function isBundled(): boolean --[[ Line: 8 | Recovered 1 call inlined by the compiler ]]
	return type(_G.LUAUWEAVE_BUNDLED_FILE_PATH) == "string"
end

local function isTableEmpty(Extra): boolean --[[ Line: 13 | Recovered 2 calls inlined by the compiler ]]
	return next(Extra) == nil
end

local function parseJSON(p1, p2)
	if type(p2) ~= "string" then
		return nil, "Input is not a string"
	end
	local Success, Result = pcall(function()
		-- upvalues: p1 (copy), p2 (copy)
		return p1:JSONDecode(p2)
	end)
	
	if Success then
		return Result, nil
	else
		return nil, (tostring(Result))
	end
end

local function createCallbackWithEventId(HttpService, p1)
	return if p1 then function(p2, p3)
		-- upvalues: HttpService (copy), p1 (copy)
		local Id = nil
		local v1 = nil
		
		if p2 and p3 and p3.body then
			if type(p3.body) == "table" and p3.body.Body then
				local Body = p3.body.Body
				local v2 = nil
				
				if type(Body) == "string" then
					local Success, Result = pcall(function()
						-- upvalues: HttpService (copy), Body (copy)
						return HttpService:JSONDecode(Body)
					end)
					
					if Success then
						v2 = Result
					else
						v2 = nil
						local _ = tostring(Result)
					end
				else
					v2 = nil
				end
				if v2 and v2.id then
					Id = v2.id
				end
			end
			v1 = p3
		elseif p3 then
			v1 = p3
		end
		p1(p2, v1, Id)
	end else nil
end

local Module = {}
Module.__index = Module

function Module:new(Config, HttpService)
	-- upvalues: RobloxTransportModule (copy), Module (copy)
	if not Config.dsn then
		error("DSN is required")
	end
	return (setmetatable({
		user = nil,
		transport = RobloxTransportModule:new(Config.dsn, HttpService),
		httpService = HttpService,
		tags = {},
		extra = {},
		breadcrumbs = {},
		config = Config
	}, Module))
end

function Module:_buildDebugMeta()
	local LuauweaveSentryDebugIds = _G.LUAUWEAVE_SENTRY_DEBUG_IDS
	
	if type(LuauweaveSentryDebugIds) ~= "table" then
		return nil
	end
	local Images = {}
	
	for Code_file, LuauweaveSentryDebugId in LuauweaveSentryDebugIds do
		table.insert(Images, {
			type = "sourcemap",
			code_file = Code_file,
			debug_id = LuauweaveSentryDebugId
		})
	end
	return if #Images == 0 then nil else { images = Images }
end

function Module:capture_message(Message, p1, p2, p3)
	-- upvalues: VersionModule (copy), isTableEmpty (copy)
	local IsTableEmpty: boolean = isTableEmpty(self.extra)
	local HttpService = self.httpService
	self.transport:send({
		platform = "roblox",
		server_name = "roblox-server",
		message = { message = Message },
		level = p1 or "info",
		timestamp = os.time(),
		environment = self.config.environment or "production",
		release = self.config.release or "unknown",
		sdk = { name = "sentry.lua", version = VersionModule.SDK_VERSION },
		user = self.user,
		tags = self.tags,
		extra = if IsTableEmpty then nil else self.extra,
		breadcrumbs = p3 or self.breadcrumbs,
		contexts = {
			roblox = {
				version = VersionModule.SDK_VERSION,
				place_id = tostring(game.PlaceId),
				job_id = game.JobId or "unknown"
			}
		}
	}, if p2 then function(p4, p5)
		-- upvalues: HttpService (copy), p2 (copy)
		local Id = nil
		local v1 = nil
		
		if p4 and p5 and p5.body then
			if type(p5.body) == "table" and p5.body.Body then
				local Body = p5.body.Body
				local v2 = nil
				
				if type(Body) == "string" then
					local Success, Result = pcall(function()
						-- upvalues: HttpService (copy), Body (copy)
						return HttpService:JSONDecode(Body)
					end)
					
					if Success then
						v2 = Result
					else
						v2 = nil
						local _ = tostring(Result)
					end
				else
					v2 = nil
				end
				if v2 and v2.id then
					Id = v2.id
				end
			end
			v1 = p5
		elseif p5 then
			v1 = p5
		end
		p2(p4, v1, Id)
	end else nil)
end

function Module:capture_exception(p1, p2, List, Threads, p3, p4, p5, List1)
	-- upvalues: VersionModule (copy), IsStudio (copy), isBundled (copy), isTableEmpty (copy)
	local p6 = p2 or "error"
	local Contexts = {
		roblox = {
			version = VersionModule.SDK_VERSION,
			place_id = tostring(game.PlaceId),
			job_id = game.JobId or "unknown"
		}
	}
	
	if List then
		for i, Value in pairs(List) do
			Contexts[i] = Value
		end
	end
	local Data = {
		type = p1.type or "RobloxError",
		value = p1.message or tostring(p1)
	}
	
	if p1.stacktrace and p1.stacktrace.frames and #p1.stacktrace.frames > 0 then
		Data.stacktrace = p1.stacktrace
		
		if isBundled() then
			for _, Frame in p1.stacktrace.frames do
				Frame.platform = "javascript"
			end
		end
	end
	local Exception = { values = { Data } }
	
	if IsStudio then
		print("🔍 Exception structure:", Exception)
	end
	local IsTableEmpty: boolean = isTableEmpty(self.extra)
	local Data1 = {
		platform = "roblox",
		server_name = "roblox-server",
		exception = Exception,
		level = p6,
		timestamp = p5 or os.time(),
		environment = self.config.environment or "production",
		release = self.config.release or "unknown",
		sdk = { name = "sentry.lua", version = VersionModule.SDK_VERSION },
		user = self.user,
		tags = self.tags,
		extra = if IsTableEmpty then nil else self.extra,
		breadcrumbs = p4 or self.breadcrumbs,
		contexts = Contexts
	}
	
	if List1 then
		Data1.tags = table.clone(self.tags)
		
		for i1, Value1 in List1 do
			Data1.tags[i1] = Value1
		end
	end
	if Threads then
		Data1.threads = Threads
	end
	Data1.debug_meta = self:_buildDebugMeta()
	local HttpService = self.httpService
	self.transport:send(Data1, if p3 then function(p7, p8)
		-- upvalues: HttpService (copy), p3 (copy)
		local Id = nil
		local v1 = nil
		
		if p7 and p8 and p8.body then
			if type(p8.body) == "table" and p8.body.Body then
				local Body = p8.body.Body
				local v2 = nil
				
				if type(Body) == "string" then
					local Success, Result = pcall(function()
						-- upvalues: HttpService (copy), Body (copy)
						return HttpService:JSONDecode(Body)
					end)
					
					if Success then
						v2 = Result
					else
						v2 = nil
						local _ = tostring(Result)
					end
				else
					v2 = nil
				end
				if v2 and v2.id then
					Id = v2.id
				end
			end
			v1 = p8
		elseif p8 then
			v1 = p8
		end
		p3(p7, v1, Id)
	end else nil)
end

function Module:send_event_with_attachments(p7, p8, Callback: (any, any, any) -> ())
	if p7 and #p8 ~= 0 then
		local HttpService = self.httpService
		self.transport:send_attachments(p7, p8, if Callback then function(p9, p10)
			-- upvalues: HttpService (copy), Callback (copy)
			local Id = nil
			local v1 = nil
			
			if p9 and p10 and p10.body then
				if type(p10.body) == "table" and p10.body.Body then
					local Body = p10.body.Body
					local v2 = nil
					
					if type(Body) == "string" then
						local Success, Result = pcall(function()
							-- upvalues: HttpService (copy), Body (copy)
							return HttpService:JSONDecode(Body)
						end)
						
						if Success then
							v2 = Result
						else
							v2 = nil
							local _ = tostring(Result)
						end
					else
						v2 = nil
					end
					if v2 and v2.id then
						Id = v2.id
					end
				end
				v1 = p10
			elseif p10 then
				v1 = p10
			end
			Callback(p9, v1, Id)
		end else nil)
		
		return
	end
	if Callback then
		Callback(false, { error = "eventId and attachments are required" }, nil)
	end
end

function Module:set_user(User)
	self.user = User
end

function Module:set_tag(p7, p8)
	self.tags[p7] = tostring(p8)
end

function Module:set_extra(p7, p8)
	self.extra[p7] = p8
end

function Module:add_breadcrumb(p7)
	p7.timestamp = os.time()
	table.insert(self.breadcrumbs, p7)
	
	if #self.breadcrumbs > 50 then
		table.remove(self.breadcrumbs, 1)
	end
end

return Module