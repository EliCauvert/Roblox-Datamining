-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local LuauPolyfillModule = require(script.Parent.Parent.Parent.LuauPolyfill)
local SetTimeoutFunction = LuauPolyfillModule.setTimeout
local ClearTimeoutFunction = LuauPolyfillModule.clearTimeout
local Methods = {
	runAfterInteractions = function(_, Callback: () -> ())
		Callback()
		
		return nil
	end
}
local Module = {}
Module.__index = Module

function Module.new(_callback, _delay)
	-- upvalues: Module (copy)
	local Meta = setmetatable({}, Module)
	Meta._delay = _delay
	Meta._callback = _callback
	
	return Meta
end

function Module:dispose(p1)
	local Flags = if p1 then p1 else { abort = false }
	
	if self._taskHandle then
		self._taskHandle.cancel()
		
		if not Flags.abort then
			self._callback()
		end
		self._taskHandle = nil
	end
end

function Module:schedule()
	-- upvalues: SetTimeoutFunction (copy), Methods (copy), ClearTimeoutFunction (copy)
	if not self._taskHandle then
		local SetTimeoutResult = SetTimeoutFunction(function()
			-- upvalues: self (copy), Methods (upval)
			self._taskHandle = Methods:runAfterInteractions(function()
				-- upvalues: self (upval)
				self._taskHandle = nil
				self._callback()
			end)
		end, self._delay)
		self._taskHandle = {
			cancel = function()
				-- upvalues: ClearTimeoutFunction (upval), SetTimeoutResult (copy)
				return ClearTimeoutFunction(SetTimeoutResult)
			end
		}
	end
end

return Module