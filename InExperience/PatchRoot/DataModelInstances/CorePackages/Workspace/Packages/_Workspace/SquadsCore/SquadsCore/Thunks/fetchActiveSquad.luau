-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local SquadsCore = script:FindFirstAncestor("SquadsCore")
local Parent = SquadsCore.Parent
local NetworkingSquadsModule = require(SquadsCore.Http.NetworkingSquads)
local Logger = require(Parent.Loggers).Logger
local PromiseModule = require(Parent.Promise)
local SquadsCore1 = Logger.new(Logger, "SquadsCore")

return function()
	-- upvalues: NetworkingSquadsModule (copy), SquadsCore1 (copy), PromiseModule (copy)
	return function(p1)
		-- upvalues: NetworkingSquadsModule (upval), SquadsCore1 (upval), PromiseModule (upval)
		return p1:dispatch(NetworkingSquadsModule.GetSquadActive.API({})):catch(function(Err)
			-- upvalues: SquadsCore1 (upval), PromiseModule (upval)
			SquadsCore1:warning("Error fetching active squad: {}", if Err.StatusCode then Err.StatusCode else -1)
			
			return PromiseModule.reject(Err)
		end)
	end
end