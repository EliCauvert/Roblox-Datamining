-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script.Parent
local Array = require(Parent.Parent.Parent.LuauPolyfill).Array
local _ = require(Parent.PromiseOrValue)
local IsPromiseFunction = require(Parent.isPromise).isPromise

return {
	promiseReduce = function(p1, Callback, p2)
		-- upvalues: Array (copy), IsPromiseFunction (copy)
		return Array.reduce(p1, function(Promise, p3)
			-- upvalues: IsPromiseFunction (upval), Callback (copy)
			if IsPromiseFunction(Promise) then
				return Promise:andThen(function(Result)
					-- upvalues: Callback (upval), p3 (copy)
					return Callback(Result, p3)
				end)
			else
				return Callback(Promise, p3)
			end
		end, p2)
	end
}