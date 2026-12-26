-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local DiscoveryUtils = script:FindFirstAncestor("DiscoveryUtils")
local Parent = DiscoveryUtils.Parent
local _ = require(Parent.LuauPolyfill)
local PromiseModule = require(Parent.Promise)
local DiscoveryClientAppStorageModule = require(DiscoveryUtils.DiscoveryClientAppStorage)

return function(Promise, p1, p2)
	-- upvalues: DiscoveryClientAppStorageModule (copy), PromiseModule (copy)
	return Promise:andThen(function(Result)
		return Result
	end):catch(function(Err)
		-- upvalues: DiscoveryClientAppStorageModule (upval), p1 (copy), p2 (copy), PromiseModule (upval)
		local Success, Result = pcall(function()
			-- upvalues: DiscoveryClientAppStorageModule (upval), p1 (upval), p2 (upval)
			return DiscoveryClientAppStorageModule.getJsonStorageData(p1, p2)
		end)
		
		if not Success then
			return PromiseModule.reject(Result)
		elseif Result then
			return PromiseModule.resolve({ isFromCache = true, responseBody = Result })
		else
			return PromiseModule.reject(Err)
		end
	end)
end