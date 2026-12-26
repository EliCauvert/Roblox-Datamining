-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Parent = script:FindFirstAncestor("RecycledInlineLayout").Parent
local ReactModule = require(Parent.React)
local ReactIsModule = require(Parent.ReactIs)
local SignalsModule = require(Parent.Signals)

return {
	isBinding = function(p1)
		-- upvalues: ReactIsModule (copy)
		return ReactIsModule.isBinding(p1)
	end,
	isSignal = function(Callback): boolean
		return type(Callback) == "function"
	end,
	peek = function(Callback)
		-- upvalues: ReactIsModule (copy)
		if ReactIsModule.isBinding(Callback) then
			return Callback:getValue()
		elseif type(Callback) == "function" then
			return Callback(false)
		else
			return Callback
		end
	end,
	kindOf = function(Callback)
		-- upvalues: ReactIsModule (copy)
		return if ReactIsModule.isBinding(Callback) then "binding" elseif type(Callback) == "function" then "signal" else nil
	end,
	combine = function(p1, p2, Callback)
		-- upvalues: ReactModule (copy), SignalsModule (copy)
		if p1 == "binding" then
			return ReactModule.joinBindings(p2):map(Callback)
		else
			return SignalsModule.createComputed(function(p3)
				-- upvalues: p2 (copy), Callback (copy)
				local T = {}
				
				for i, Value in p2 do
					T[i] = Value(p3)
				end
				return Callback(T)
			end)
		end
	end
}