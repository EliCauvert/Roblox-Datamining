-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Parent = script.Parent.Parent
local ReactGlobalsModule = require(Parent.ReactGlobals)
local Console = require(Parent.Shared).console
local ReactSymbols = require(Parent.Shared).ReactSymbols
local ReactProviderType = ReactSymbols.REACT_PROVIDER_TYPE
local ReactContextType = ReactSymbols.REACT_CONTEXT_TYPE

return {
	createContext = function(_currentValue, _calculateChangedBits)
		-- upvalues: ReactContextType (copy), ReactProviderType (copy), ReactGlobalsModule (copy), Console (copy)
		local Map = {
			["$$typeof"] = ReactContextType,
			_calculateChangedBits = _calculateChangedBits,
			_currentValue = _currentValue,
			_currentValue2 = _currentValue,
			_threadCount = 0,
			Provider = nil,
			Consumer = nil,
			displayName = nil,
			_currentRenderer = nil,
			_currentRenderer2 = nil
		}
		Map.Provider = { ["$$typeof"] = ReactProviderType, _context = Map }
		local Flag = false
		
		if ReactGlobalsModule.__DEV__ then
			local Map1 = {
				["$$typeof"] = ReactContextType,
				_context = Map,
				_calculateChangedBits = Map._calculateChangedBits
			}
			setmetatable(Map1, {
				__index = function(_, p1)
					-- upvalues: Map (copy)
					return if p1 == "_currentValue" then Map._currentValue elseif p1 == "_currentValue2" then Map._currentValue2 elseif p1 == "_threadCount" then Map._threadCount elseif p1 == "displayName" then Map.displayName else nil
				end,
				__newindex = function(_, p1, _currentValue)
					-- upvalues: Map (copy), Flag (ref), Console (upval)
					if p1 == "_currentValue" then
						Map._currentValue = _currentValue
						
						return
					end
					if p1 == "_currentValue2" then
						Map._currentValue2 = _currentValue
						
						return
					end
					if p1 == "_threadCount" then
						Map._threadCount = _currentValue
						
						return
					end
					if p1 == "displayName" and not Flag then
						Console.warn("Setting `displayName` on Context.Consumer has no effect. " .. "You should set it directly on the context with Context.displayName = " .. _currentValue .. ".")
						Flag = true
					end
				end
			})
			Map.Consumer = Map1
		else
			Map.Consumer = Map
		end
		if ReactGlobalsModule.__DEV__ then
			Map._currentRenderer = nil
			Map._currentRenderer2 = nil
		end
		return Map
	end
}