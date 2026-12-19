local Parent = script.Parent.Parent
local Error1 = require(Parent.LuauPolyfill).Error
local PromiseModule = require(Parent.Promise)
local _ = require(Parent.JestTypes)

return {
	default = function(p1)
		-- upvalues: PromiseModule (copy), Error1 (copy)
		return PromiseModule.resolve():andThen(function()
			-- upvalues: p1 (copy), Error1 (upval), PromiseModule (upval)
			local Success, Result = pcall(require, p1)
			
			if not Success then
				error(Error1.new(("Failed to load the Luau config file %s\n  %s"):format(tostring(p1), (tostring(Result)))))
			end
			local Callback = Result
			
			if typeof(Callback) == "function" then
				Callback = PromiseModule.resolve(Callback()):expect()
			end
			if not Callback.rootDir or typeof(Callback.rootDir) ~= "Instance" then
				Callback.rootDir = p1.Parent
			end
			return Callback
		end)
	end
}