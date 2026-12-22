local Parent = script:FindFirstAncestor("Data").Parent
local EncodeJsonModule = require(Parent.HttpClient.encodeJson)
local TryJsonDecodeFunction = require(Parent.HttpClient.codecs).tryJsonDecode
local ObserveIdentityModule = require(script.Parent.observeIdentity)
local PersistedValueTelemetryModule = require(script.Parent.Generated.PersistedValueTelemetry)

local function checkOptions(p1, Backend, Scope, Format)
	local Key = p1.key
	local Message: string? = nil
	
	if p1.memory and (p1.backend ~= nil or Scope ~= "device") then
		Message = "memory values have no backend and are device-scoped"
	elseif Backend == "clientStorage" and Scope == "device" then
		Message = "a device-scoped value cannot use clientStorage (the engine ignores it while signed out)"
	elseif Backend == "clientStorage" and #Key > 128 then
		Message = `a clientStorage key is at most {128} characters`
	elseif Format == "envelope" and p1.version == nil then
		Message = "an envelope needs a version"
	elseif Format == "envelope" or p1.version == nil and p1.timeToLiveSec == nil then
		if Format == "codec" ~= (p1.codec ~= nil) then
			Message = "a codec is required for format codec and only for it"
		end
	else
		Message = "only an envelope has a version and a time to live"
	end
	if Message ~= nil then
		error(`Persisted value {Key}: {Message}`)
	end
end

return function(p1, p2)
	-- upvalues: checkOptions (copy), TryJsonDecodeFunction (copy), EncodeJsonModule (copy), ObserveIdentityModule (copy), PersistedValueTelemetryModule (copy)
	local Key = p2.key
	local IsMemory = p2.memory == true
	local Format = p2.format or "envelope"
	local Backend = if IsMemory then nil else p2.backend or "appStorage"
	local Scope = p2.scope or (if IsMemory or Backend == "appStorage" then "device" else "user")
	local IsReadOnly = p2.readOnly == true
	local IsUser = Scope == "user"
	local IsAppStorage: boolean = IsUser and Backend == "appStorage"
	local IsClientStorage: boolean = Backend == "clientStorage" or Backend ~= nil and p2.backend == nil
	local Codec = p2.codec
	checkOptions(p2, Backend, Scope, Format)
	local Count = 0
	
	local function _(p3, p4)
		-- upvalues: p2 (copy)
		if p2.onError then
			p2.onError(p3, p4)
		end
	end
	
	local _ = function(): boolean
		-- upvalues: p1 (copy)
		return p1.identity.userId(false) ~= nil
	end
	
	local _ = function()
		-- upvalues: IsMemory (copy), p1 (copy), Key (copy), p2 (copy)
		local Success = nil
		local Result = nil
		if IsMemory then
			Success, Result = pcall(p1.storage.memoryGet, Key)
		else
			Success, Result = pcall(p1.storage.get, Key)
		end
		if Success then
			return Result
		end
		local Text = tostring(Result)
		
		if p2.onError then
			p2.onError("read", Text)
		end
		return nil
	end
	
	local _ = function(p3)
		-- upvalues: IsMemory (copy), p1 (copy), Key (copy)
		if IsMemory then
			p1.storage.memorySet(Key, p3)
			
			return
		else
			p1.storage.set(Key, p3)
		end
	end
	
	local _ = function()
		-- upvalues: IsMemory (copy), p1 (copy), Key (copy)
		if IsMemory then
			p1.storage.memorySet(Key, "")
			
			return
		else
			p1.storage.remove(Key)
		end
	end
	
	local function readLookup()
		-- upvalues: IsMemory (copy), p1 (copy), Key (copy), p2 (copy), TryJsonDecodeFunction (upval)
		local Success = nil
		local Result = nil
		if IsMemory then
			Success, Result = pcall(p1.storage.memoryGet, Key)
		else
			Success, Result = pcall(p1.storage.get, Key)
		end
		local Result1 = nil
		if Success then
			Result1 = Result
		else
			local Text = tostring(Result)
			
			if p2.onError then
				p2.onError("read", Text)
			end
			Result1 = nil
		end
		if Result1 == nil or Result1 == "" then
			return {}
		end
		local TryJsonDecodeResult = TryJsonDecodeFunction(Result1)
		
		if type(TryJsonDecodeResult) == "table" then
			return TryJsonDecodeResult
		end
		local Message: string = `Failed to decode user entries for key: {Key}`
		
		if p2.onError then
			p2.onError("read", Message)
		end
		return nil
	end
	
	local function writeLookupEntry(UserIdResult, p3)
		-- upvalues: readLookup (copy), IsMemory (copy), p1 (copy), Key (copy), EncodeJsonModule (upval)
		local Lookup = readLookup()
		local T = if Lookup == nil then {} else table.clone(Lookup)
		T[tostring(UserIdResult)] = p3
		
		if next(T) ~= nil then
			local EncodeJsonModuleResult = EncodeJsonModule(T)
			
			if IsMemory then
				p1.storage.memorySet(Key, EncodeJsonModuleResult)
				
				return
			else
				p1.storage.set(Key, EncodeJsonModuleResult)
				
				return
			end
		elseif IsMemory then
			p1.storage.memorySet(Key, "")
			
			return
		else
			p1.storage.remove(Key)
		end
	end
	
	local function clearFor(p3)
		-- upvalues: IsAppStorage (copy), writeLookupEntry (copy), IsMemory (copy), p1 (copy), Key (copy)
		if IsAppStorage then
			if p3 ~= nil then
				writeLookupEntry(p3, nil)
				
				return
			end
		elseif IsMemory then
			p1.storage.memorySet(Key, "")
			
			return
		else
			p1.storage.remove(Key)
		end
	end
	
	local _ = function(p3)
		-- upvalues: clearFor (copy), p2 (copy)
		local Success, Result = pcall(clearFor, p3)
		
		if not Success then
			local Text = tostring(Result)
			
			if p2.onError then
				p2.onError("write", Text)
			end
		end
	end
	
	local function readStored()
		-- upvalues: IsAppStorage (copy), readLookup (copy), p1 (copy), IsMemory (copy), Key (copy), p2 (copy), Format (copy), TryJsonDecodeFunction (upval)
		if IsAppStorage then
			local Lookup = readLookup()
			
			return if Lookup == nil then nil else Lookup[tostring(p1.identity.userId(false))]
		end
		local Success = nil
		local Result = nil
		if IsMemory then
			Success, Result = pcall(p1.storage.memoryGet, Key)
		else
			Success, Result = pcall(p1.storage.get, Key)
		end
		local Result1 = nil
		if Success then
			Result1 = Result
		else
			local Text = tostring(Result)
			
			if p2.onError then
				p2.onError("read", Text)
			end
			Result1 = nil
		end
		if Result1 == nil or Result1 == "" then
			return nil
		end
		if Format ~= "envelope" then
			return Result1
		end
		local TryJsonDecodeResult = TryJsonDecodeFunction(Result1)
		
		if type(TryJsonDecodeResult) == "table" then
			return TryJsonDecodeResult
		end
		local Message: string = `Failed to decode cache data for key: {Key}`
		
		if p2.onError then
			p2.onError("read", Message)
		end
		return nil
	end
	
	local function save(Data)
		-- upvalues: Format (copy), p1 (copy), p2 (copy), EncodeJsonModule (upval), Codec (copy), IsAppStorage (copy), writeLookupEntry (copy), IsMemory (copy), Key (copy)
		local config = nil
		local EncodeJsonModuleResult = nil
		if Format == "envelope" then
			config = {
				data = Data,
				lastUpdatedTime = math.floor(p1.clock.wallTimeMillis() / 1000),
				version = p2.version
			}
			EncodeJsonModuleResult = EncodeJsonModule(config)
		elseif Format == "codec" and Codec ~= nil then
			EncodeJsonModuleResult = Codec.encode(Data)
			config = EncodeJsonModuleResult
		else
			EncodeJsonModuleResult = if type(Data) == "string" then Data else EncodeJsonModule(Data)
			config = EncodeJsonModuleResult
		end
		if IsAppStorage then
			local UserIdResult = p1.identity.userId(false)
			
			if UserIdResult ~= nil then
				writeLookupEntry(UserIdResult, config)
				
				return
			end
		elseif IsMemory then
			p1.storage.memorySet(Key, EncodeJsonModuleResult)
			
			return
		else
			p1.storage.set(Key, EncodeJsonModuleResult)
		end
	end
	
	return {
		read = function()
			-- upvalues: IsUser (copy), p1 (copy), readStored (copy), Format (copy), IsMemory (copy), PersistedValueTelemetryModule (upval), Key (copy), Codec (copy), p2 (copy)
			if IsUser and p1.identity.userId(false) == nil then
				return nil
			end
			local Stored = readStored()
			
			if Stored == nil then
				if Format == "envelope" and not IsMemory then
					PersistedValueTelemetryModule.sendDiscoveryClientAppStorageEmptyCache({ cacheKey = Key })
				end
				return nil
			else
				if Format == "text" then
					return Stored
				end
				if Format == "codec" then
					local v1 = nil
					
					if type(Stored) == "string" and Codec ~= nil then
						local Success, Result = pcall(Codec.decode, Stored)
						v1 = if Success then Result else nil
					end
					if v1 ~= nil then
						return v1
					end
					local Message: string = `Failed to decode stored value for key: {Key}`
					
					if p2.onError then
						p2.onError("read", Message)
					end
					return nil
				elseif type(Stored) == "table" then
					local Version = Stored.version
					local LastUpdatedTime = Stored.lastUpdatedTime
					
					if type(Version) == "number" then
						if type(LastUpdatedTime) == "number" then
							local WallTimeMillisResultRatio = p1.clock.wallTimeMillis() / 1000
							local TimeToLiveSec = p2.timeToLiveSec
							
							return if Version == p2.version and (TimeToLiveSec == nil or LastUpdatedTime >= WallTimeMillisResultRatio - TimeToLiveSec) then Stored.data else nil
						end
						local Message: string = `Cached data time not found for key: {Key}`
						
						if p2.onError then
							p2.onError("read", Message)
						end
						return nil
					else
						local Message: string = `Cached data version not found for key: {Key}`
						
						if p2.onError then
							p2.onError("read", Message)
						end
						return nil
					end
				else
					local Message: string = `Failed to decode cache data for key: {Key}`
					
					if p2.onError then
						p2.onError("read", Message)
					end
					return nil
				end
			end
		end,
		write = function(p3)
			-- upvalues: IsReadOnly (copy), Key (copy), IsUser (copy), p1 (copy), IsClientStorage (copy), save (copy), p2 (copy), Count (ref)
			if IsReadOnly then
				error(`Persisted value {Key} is read-only`)
			end
			if IsUser and p1.identity.userId(false) == nil then return end
			if IsClientStorage then
				local Count1 = Count
				p1.clock.delay(0, function()
					-- upvalues: Count1 (copy), Count (upval), p1 (upval), save (upval), p3 (copy), p2 (upval)
					if Count1 ~= Count or p1.identity.userId(false) == nil then return end
					local Success, Result = pcall(save, p3)
					
					if not Success then
						local Text = tostring(Result)
						
						if p2.onError then
							p2.onError("write", Text)
						end
					end
				end)
				
				return
			end
			local Success, Result = pcall(save, p3)
			
			if not Success then
				local Text = tostring(Result)
				
				if p2.onError then
					p2.onError("write", Text)
				end
			end
		end,
		clear = function()
			-- upvalues: IsReadOnly (copy), Key (copy), IsUser (copy), p1 (copy), clearFor (copy), p2 (copy)
			if IsReadOnly then
				error(`Persisted value {Key} is read-only`)
			end
			if IsUser and p1.identity.userId(false) == nil then return end
			local Success, Result = pcall(clearFor, (p1.identity.userId(false)))
			
			if not Success then
				local Text = tostring(Result)
				
				if p2.onError then
					p2.onError("write", Text)
				end
			end
		end,
		dispose = if IsReadOnly then function() end else ObserveIdentityModule.observeIdentity(p1.identity, p2.identity or "clear", {
			fence = function()
				-- upvalues: Count (ref)
				Count += 1
			end,
			clear = function()
				-- upvalues: IsUser (copy), clearFor (copy), p2 (copy)
				if not IsUser then
					local Success, Result = pcall(clearFor, nil)
					
					if not Success then
						local Text = tostring(Result)
						
						if p2.onError then
							p2.onError("write", Text)
						end
					end
				end
			end,
			clearUser = function(p3)
				-- upvalues: IsUser (copy), clearFor (copy), p2 (copy)
				if IsUser and p3 ~= nil then
					local Success, Result = pcall(clearFor, p3)
					
					if not Success then
						local Text = tostring(Result)
						
						if p2.onError then
							p2.onError("write", Text)
						end
					end
				end
			end
		})
	}
end