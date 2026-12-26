-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.7ms ]]

local MessagingService = game:GetService("MessagingService")
local DataStoreService = game:GetService("DataStoreService")
local JsonModule = require(script.Parent.json)
local IsStudio = game:GetService("RunService"):IsStudio()

local function dlog(...)
	print("[http]", ...)
end

local Config = { settings = {}, max_size = math.huge, data = {} }

function Config.update_settings(p1, p2)
	-- upvalues: Config (copy)
	local List = type(p1) == "table" and p1 or { p1 }
	local Index = 0
	while Index < #List do
		Index += 1
		local Item = List[Index]
		
		if Item:sub(1, 7) == "http://" then
			List[Index] = Item:sub(8)
			Item = List[Index]
		elseif Item:sub(1, 8) == "https://" then
			List[Index] = Item:sub(9)
			Item = List[Index]
		end
		if Item:sub(1, 2) == "*." then
			table.insert(List, Item:sub(3))
		end
		if Item:find("/") then continue end
		table.insert(List, Item .. "/")
		table.insert(List, Item .. "/*")
	end
	for _, Value in ipairs(List) do
		Config.settings[Value] = p2
		
		if p2.cache_locally == false and not p2.cache_globally then
			Config.settings[Value] = nil
		end
	end
end

function Config.cache_locally(p3, p4)
	-- upvalues: Config (copy)
	local p5 = p4 or {}
	p5.cache_globally = false
	Config.update_settings(p3, p5)
end

function Config.cache_globally(p3, p4)
	-- upvalues: Config (copy)
	local p5 = p4 or {}
	p5.cache_globally = true
	Config.update_settings(p3, p5)
end

function Config.should_cache(Text: string)
	-- upvalues: Config (copy)
	local v1 = Text:split("?")[1]
	
	for Text1, _ in pairs(Config.settings) do
		if v1:match(".*://" .. Text1:gsub("%*", ".*")) then
			return Text1
		end
	end
	return false
end

function Config.is_cached(p3, p4): boolean
	-- upvalues: Config (copy)
	local Should_cacheResult = Config.should_cache(p3)
	local Setting = Config.settings[Should_cacheResult]
	
	return if Should_cacheResult then if Config.data[p4] == nil then if Config.settings[Should_cacheResult].cache_globally and Config.global_cache_index[p4] then true else false else not (Setting.expires and Setting.expires < tick() - Config.data[p4].timestamp) else false
end

Config.global_cache_index = {}
local T = {}
local Success, Result = pcall(function()
	-- upvalues: DataStoreService (copy)
	return DataStoreService:GetDataStore("HttpRequestsCache")
end)

if Success then
	local Success1, Result1 = pcall(function()
		-- upvalues: Result (copy)
		return Result:GetAsync("index") or {}
	end)
	
	if Success1 then
		Config.global_cache_index = Result1
		Config.global_cache_update_interval = 20
		coroutine.wrap(function()
			-- upvalues: Config (copy), T (ref), Result (copy), dlog (copy), IsStudio (copy), MessagingService (copy), JsonModule (copy)
			while wait(Config.global_cache_update_interval) do
				pcall(function()
					-- upvalues: T (upval), Result (upval), dlog (upval), Config (upval), IsStudio (upval), MessagingService (upval), JsonModule (upval)
					local Count = 0
					
					for Key, Data in pairs(T) do
						Result:SetAsync(Key, Data)
						Count += 1
					end
					if Count > 0 then
						dlog(("pushing %s requests to global cache index"):format(Count))
					end
					local List = {}
					Result:UpdateAsync("index", function(OldData)
						-- upvalues: T (upval), List (copy), Config (upval)
						local OldData1 = OldData or {}
						
						for i, _ in pairs(T) do
							table.insert(List, i)
							OldData1[i] = true
							Config.global_cache_index[i] = true
						end
						return OldData1
					end)
					
					if not IsStudio then
						MessagingService:PublishAsync("RequestsCacheIndex", JsonModule.enc(List))
					end
					T = {}
				end)
			end
		end)()
		
		if not IsStudio then
			MessagingService:SubscribeAsync("RequestsCacheIndex", function(p3)
				-- upvalues: JsonModule (copy), Config (copy)
				for _, Value in ipairs((JsonModule.dec(p3.Data))) do
					Config.global_cache_index[Value] = true
				end
			end)
		end
	end
end
function Config.get_expire(p3)
	-- upvalues: Config (copy)
	local Should_cacheResult = Config.should_cache(p3)
	
	return Config.settings[Should_cacheResult].expires or math.huge
end

function Config.get_cached(p3, p4)
	-- upvalues: Config (copy), Success (copy), dlog (copy), Result (copy)
	local Should_cacheResult = Config.should_cache(p3)
	local Entry = Config.data[p4]
	
	if Entry then
		return Entry, "local"
	elseif not Success or not Config.settings[Should_cacheResult].cache_globally then
		return
	end
	dlog("accessing datastore cache for", p4)
	
	return Result:GetAsync(p4), "global"
end

function Config.update_cache(p3, Key, p4)
	-- upvalues: Config (copy), Success (copy), dlog (copy), T (ref)
	print(("[http] %s added to cache"):format(p3))
	p4.timestamp = tick()
	Config.data[Key] = p4
	local Should_cacheResult = Config.should_cache(p3)
	
	if Success and Config.settings[Should_cacheResult].cache_globally then
		dlog("queued", Key)
		T[Key] = p4
	end
end

return Config