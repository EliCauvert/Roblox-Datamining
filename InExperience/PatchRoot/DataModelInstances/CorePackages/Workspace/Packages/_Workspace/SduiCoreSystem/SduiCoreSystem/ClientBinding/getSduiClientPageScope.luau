-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local SignalsModule = require(script:FindFirstAncestor("SduiCoreSystem").Parent.Signals)
local Meta = setmetatable({}, { __mode = "v" })

local function ensureFieldSignal(p1, Key) --[[ Line: 17 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: SignalsModule (copy)
	local v1 = p1[Key]
	
	if v1 then
		return v1
	else
		local Signal, Signal2 = SignalsModule.createSignal(nil)
		local Data = { get = Signal, set = Signal2 }
		p1[Key] = Data
		
		return Data
	end
end

return function(Key)
	-- upvalues: Meta (copy), SignalsModule (copy), ensureFieldSignal (copy)
	local Entry = Meta[Key]
	
	if Entry then
		return Entry
	else
		local T = {}
		local Methods = {
			get = function(p1)
				-- upvalues: T (copy), SignalsModule (upval), ensureFieldSignal (upval)
				local EnsureFieldSignalResult = ensureFieldSignal(T, p1)
				return EnsureFieldSignalResult.get(false)
			end,
			set = function(p1, p2)
				-- upvalues: T (copy), SignalsModule (upval), ensureFieldSignal (upval)
				local EnsureFieldSignalResult = ensureFieldSignal(T, p1)
				EnsureFieldSignalResult.set(p2)
			end,
			getSignal = function(p1)
				-- upvalues: T (copy), SignalsModule (upval), ensureFieldSignal (upval)
				local EnsureFieldSignalResult = ensureFieldSignal(T, p1)
				return EnsureFieldSignalResult.get
			end
		}
		Meta[Key] = Methods
		
		return Methods
	end
end