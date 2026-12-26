-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.4ms ]]

_G.LUAUWEAVE_SENTRY_DEBUG_IDS = _G.LUAUWEAVE_SENTRY_DEBUG_IDS or {}
local DebugInfo = debug.info(1, "s")

if DebugInfo and type(DebugInfo) == "string" then
	_G.LUAUWEAVE_SENTRY_DEBUG_IDS[DebugInfo] = "b26e25ed-57b9-5fee-a6aa-cb7ebe6081a3"
end
local _ = _G.LUAUWEAVE_SENTRY_DEBUG_IDS
_G.ENVIRONMENT = "PRODUCTION"
_ = "apps/UniversalApp/build/app/bootstrap.luau"
local v1 = nil
v1 = {
	cache = {},
	load = function(p1)
		-- upvalues: v1 (ref)
		if not v1.cache[p1] then
			v1.cache[p1] = { c = v1[p1]() }
		end
		return v1.cache[p1].c
	end,
	b = function()
		return {}
	end,
	c = function()
		return {
			chunkMounted = function(OnChunkMounted, ChunkName, LoadingMs)
				if OnChunkMounted ~= nil then
					pcall(OnChunkMounted, table.freeze({ chunkName = ChunkName, loadingMs = LoadingMs }))
				end
			end,
			chunkError = function(OnChunkError, ChunkName, p1, LoadingMs)
				if OnChunkError ~= nil then
					pcall(OnChunkError, table.freeze({ chunkName = ChunkName, loadingMs = LoadingMs, error = p1 }))
				end
			end,
			moduleLoaded = function(OnModuleLoaded, ChunkName, ModuleId, LoadingMs)
				if OnModuleLoaded ~= nil then
					pcall(OnModuleLoaded, table.freeze({
						chunkName = ChunkName,
						moduleId = ModuleId,
						loadingMs = LoadingMs
					}))
				end
			end,
			moduleError = function(OnModuleError, ChunkName, ModuleId, p1, LoadingMs)
				if OnModuleError ~= nil then
					pcall(OnModuleError, table.freeze({
						chunkName = ChunkName,
						moduleId = ModuleId,
						loadingMs = LoadingMs,
						error = p1
					}))
				end
			end
		}
	end
}

function v1.a()
	-- upvalues: v1 (ref)
	local _ = v1.load("b")
	local C = v1.load("c")
	
	local function newSlot()
		return {
			state = "loading",
			value = nil,
			error = nil,
			waiters = {},
			loadingThread = coroutine.running()
		}
	end
	
	local Frozen = table.freeze({})
	
	local function wakeWaiters(Tbl)
		-- upvalues: Frozen (copy)
		local Frozen1 = table.freeze(Tbl.waiters)
		Tbl.waiters = Frozen
		table.freeze(Tbl)
		
		for _, Value in Frozen1 do
			coroutine.resume(Value)
		end
	end
	
	local function waitForSlot(Slot, ChunkName)
		if Slot.state == "ready" then
			return Slot.value
		end
		if Slot.state == "errored" then
			error(Slot.error)
		elseif Slot.loadingThread == coroutine.running() then
			error(`circular require: {ChunkName}`)
		elseif not coroutine.isyieldable() then
			error("cannot yield from non-yieldable coroutine")
		end
		table.insert(Slot.waiters, coroutine.running())
		coroutine.yield()
		
		if Slot.state == "ready" then
			return Slot.value
		end
		if Slot.state == "errored" then
			error(Slot.error)
		end
		error(`unexpected slot state: {Slot.state}`)
	end
	
	local function fillSlot(Slot, p1)
		-- upvalues: wakeWaiters (copy)
		local ClockTime = os.clock()
		local Success, Result = pcall(p1)
		local Elapsed = os.clock() - ClockTime
		Slot.loadingThread = nil
		
		if Success then
			Slot.state = "ready"
			Slot.value = Result
		else
			Slot.state = "errored"
			Slot.error = Result
		end
		wakeWaiters(Slot)
		
		return Success, Result, Elapsed * 1000
	end
	
	return {
		createContainer = function(Frozen)
			-- upvalues: waitForSlot (copy), newSlot (copy), fillSlot (copy), C (copy)
			local T = {}
			
			local function makeChunkLoadModule(p1)
				-- upvalues: waitForSlot (upval), newSlot (upval), fillSlot (upval), C (upval), Frozen (copy)
				local T = {}
				
				return function(ModuleId, p2)
					-- upvalues: T (copy), waitForSlot (upval), p1 (copy), newSlot (upval), fillSlot (upval), C (upval), Frozen (upval)
					local v2 = T[ModuleId]
					
					if v2 then
						return waitForSlot(v2, `{p1}:{ModuleId}`)
					end
					local v3 = newSlot()
					T[ModuleId] = v3
					local v4, v5, LoadingMs = fillSlot(v3, p2)
					
					if v4 then
						C.moduleLoaded(Frozen.onModuleLoaded, p1, ModuleId, LoadingMs)
						
						return v5
					else
						C.moduleError(Frozen.onModuleError, p1, ModuleId, v5, LoadingMs)
						error(v5)
					end
				end
			end
			
			local function resolveChunk(ChunkName)
				-- upvalues: T (copy), waitForSlot (upval), newSlot (upval), fillSlot (upval), Frozen (copy), resolveChunk (copy), C (upval)
				local Entry = T[ChunkName]
				
				if Entry then
					return waitForSlot(Entry, `chunk {ChunkName}`)
				end
				local Slot = newSlot()
				T[ChunkName] = Slot
				local FillSlotResult, FillSlotResult2, FillSlotResult3 = fillSlot(Slot, function()
					-- upvalues: Frozen (upval), ChunkName (copy), resolveChunk (upval), waitForSlot (upval), newSlot (upval), fillSlot (upval), C (upval)
					local T = {}
					
					return Frozen.loadChunk(ChunkName).mount(table.freeze({
						resolveChunk = resolveChunk,
						loadModule = function(ModuleId, p1)
							-- upvalues: T (copy), waitForSlot (upval), ChunkName (copy), newSlot (upval), fillSlot (upval), C (upval), Frozen (upval)
							local v2 = T[ModuleId]
							
							if v2 then
								return waitForSlot(v2, `{ChunkName}:{ModuleId}`)
							end
							local v3 = newSlot()
							T[ModuleId] = v3
							local v4, v5, LoadingMs = fillSlot(v3, p1)
							
							if v4 then
								C.moduleLoaded(Frozen.onModuleLoaded, ChunkName, ModuleId, LoadingMs)
								
								return v5
							else
								C.moduleError(Frozen.onModuleError, ChunkName, ModuleId, v5, LoadingMs)
								error(v5)
							end
						end
					}))
				end)
				
				if FillSlotResult then
					C.chunkMounted(Frozen.onChunkMounted, ChunkName, FillSlotResult3)
					
					return FillSlotResult2
				else
					C.chunkError(Frozen.onChunkError, ChunkName, FillSlotResult2, FillSlotResult3)
					error(FillSlotResult2)
				end
			end
			
			return table.freeze({
				resolveChunk = resolveChunk,
				preloadChunk = function(ChunkName, p1)
					-- upvalues: resolveChunk (copy)
					coroutine.resume((coroutine.create(function()
						-- upvalues: resolveChunk (upval), ChunkName (copy), p1 (copy)
						local ResolveChunkResult = resolveChunk(ChunkName)
						
						if p1 then
							ResolveChunkResult.loadModule(p1)
						end
					end)))
				end
			})
		end
	}
end

local LuaAppLoadChunksFallbackToEmbedded = game:DefineFastFlag("LuaAppLoadChunksFallbackToEmbedded", false)

if game:DefineFastFlag("LuaAppLoadChunksFromManifest", false) then
	local A = v1.load("a")
	local InsertService = game:GetService("InsertService")
	local TelemetryService = game:GetService("TelemetryService")
	local Frozen = table.freeze({
		eventName = "LuauForgeChunkError",
		throttlingPercentage = 10000,
		description = "Fired when a LuauForge container chunk fails to mount.",
		backends = { "EventIngest" },
		lastUpdated = { 2026, 8, 24 }
	})
	local Frozen1 = table.freeze({
		eventName = "LuauForgeModuleError",
		throttlingPercentage = 10000,
		description = "Fired when a module factory inside a LuauForge chunk errors.",
		backends = { "EventIngest" },
		lastUpdated = { 2026, 8, 24 }
	})
	
	local function onChunkError(p1)
		-- upvalues: TelemetryService (copy), Frozen (copy)
		TelemetryService:LogEvent(Frozen, {
			customFields = {
				chunkName = p1.chunkName,
				loadingMs = p1.loadingMs,
				error = tostring(p1.error)
			}
		})
	end
	
	local function getContentManifest()
		return require("@game/CorePackages/LuauForgeContentManifest")
	end
	
	local function resolveEmbeddedChunk(ChunkName)
		return require(`@game/CorePackages/LuauForgeChunks/{ChunkName}`)
	end
	
	local function unpackChunk(AssetWithBytecodeAsync)
		local Bundle = AssetWithBytecodeAsync:FindFirstChild("bundle")
		
		if Bundle == nil or not Bundle:IsA("ModuleScript") then
			error("Chunk is not a ModuleScript named bundle")
		else
			return require(Bundle)
		end
	end
	
	local function resolveContentChunk(LuauForgeContentManifestModuleEntry)
		-- upvalues: InsertService (copy), unpackChunk (copy)
		return unpackChunk((InsertService:LoadAssetWithBytecodeAsync(LuauForgeContentManifestModuleEntry)))
	end
	
	A.createContainer(table.freeze({
		loadChunk = function(ChunkName)
			-- upvalues: LuaAppLoadChunksFallbackToEmbedded (copy), resolveContentChunk (copy), onChunkError (copy), resolveEmbeddedChunk (copy)
			print(`Loading chunk {ChunkName}`)
			local LuauForgeContentManifestModuleEntry = require("@game/CorePackages/LuauForgeContentManifest")[ChunkName]
			
			if LuauForgeContentManifestModuleEntry ~= nil then
				print(`Loading content chunk {LuauForgeContentManifestModuleEntry}`)
				
				if not LuaAppLoadChunksFallbackToEmbedded then
					return resolveContentChunk(LuauForgeContentManifestModuleEntry)
				end
				local ClockTime = os.clock()
				local Success, Result = pcall(resolveContentChunk, LuauForgeContentManifestModuleEntry)
				
				if Success then
					return Result
				end
				onChunkError({
					chunkName = ChunkName,
					loadingMs = (os.clock() - ClockTime) * 1000,
					error = Result
				})
			end
			print(`Loading embedded chunk {ChunkName}`)
			
			return resolveEmbeddedChunk(ChunkName)
		end,
		onChunkError = onChunkError,
		onModuleError = function(p1)
			-- upvalues: TelemetryService (copy), Frozen1 (copy)
			TelemetryService:LogEvent(Frozen1, {
				customFields = {
					chunkName = p1.chunkName,
					moduleId = p1.moduleId,
					loadingMs = p1.loadingMs,
					error = tostring(p1.error)
				}
			})
		end
	})).resolveChunk("bundled").loadModule("LUAUWEAVE_MAIN")
else
	local function createModuleLoader(_)
		local T = {}
		
		return function(Key, Callback)
			-- upvalues: T (copy)
			local v2 = T[Key]
			
			if v2 == nil then
				local CallbackResult = Callback()
				T[Key] = { c = CallbackResult }
				
				return CallbackResult
			else
				return v2.c
			end
		end
	end
	
	local function createChunkLoader(Callback)
		local MountResults = {}
		
		local function resolveChunk(Key)
			-- upvalues: MountResults (copy), Callback (copy), resolveChunk (copy)
			local MountResult = MountResults[Key]
			
			if MountResult then
				return MountResult
			else
				local T = {}
				local MountResult1 = Callback(Key).mount(table.freeze({
					resolveChunk = resolveChunk,
					loadModule = function(Key, Callback)
						-- upvalues: T (copy)
						local v2 = T[Key]
						
						if v2 == nil then
							local CallbackResult = Callback()
							T[Key] = { c = CallbackResult }
							
							return CallbackResult
						else
							return v2.c
						end
					end
				}))
				MountResults[Key] = MountResult1
				
				return MountResult1
			end
		end
		
		return resolveChunk
	end
	
	local function requireChunk(p1)
		return require(`@game/CorePackages/LuauForgeChunks/{p1}`)
	end
	
	local MountResults = {}
	
	local function resolveChunk(Key)
		-- upvalues: MountResults (copy), requireChunk (copy), resolveChunk (copy)
		local MountResult = MountResults[Key]
		
		if MountResult then
			return MountResult
		else
			local T = {}
			local MountResult1 = requireChunk(Key).mount(table.freeze({
				resolveChunk = resolveChunk,
				loadModule = function(Key, Callback)
					-- upvalues: T (copy)
					local v2 = T[Key]
					
					if v2 == nil then
						local CallbackResult = Callback()
						T[Key] = { c = CallbackResult }
						
						return CallbackResult
					else
						return v2.c
					end
				end
			}))
			MountResults[Key] = MountResult1
			
			return MountResult1
		end
	end
	
	resolveChunk("bundled").loadModule("LUAUWEAVE_MAIN")
end