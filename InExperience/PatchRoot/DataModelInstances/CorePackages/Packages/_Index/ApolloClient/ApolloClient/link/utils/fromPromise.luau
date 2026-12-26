-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local _ = require(script.Parent.Parent.Parent.Parent.LuauPolyfill)
local Observable = require(script.Parent.Parent.Parent.utilities).Observable

return {
	fromPromise = function(Promise)
		-- upvalues: Observable (copy)
		return Observable.new(function(p1)
			-- upvalues: Promise (copy)
			Promise:andThen(function(Result)
				-- upvalues: p1 (copy)
				p1:next(Result)
				p1:complete()
			end):catch(function(Err)
				-- upvalues: p1 (copy)
				p1.error(p1, Err)
			end)
		end)
	end
}