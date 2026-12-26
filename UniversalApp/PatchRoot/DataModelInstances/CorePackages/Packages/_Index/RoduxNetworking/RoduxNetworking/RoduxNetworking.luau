-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local GetModule = require(script.Parent.GET)
local PostModule = require(script.Parent.POST)
local PatchModule = require(script.Parent.PATCH)
local DeleteModule = require(script.Parent.DELETE)
local _ = require(script.Parent.Types)

return function(p1)
	-- upvalues: GetModule (copy), PostModule (copy), PatchModule (copy), DeleteModule (copy)
	assert(p1, "Expected options to be passed into RoduxNetworking")
	assert(p1.keyPath, "Expected options.keyPath to be passed into RoduxNetworking")
	assert(p1.networkImpl, "Expected options.networkImpl to be passed into RoduxNetworking")
	
	return {
		GET = function(p2, p3)
			-- upvalues: GetModule (upval), p1 (copy)
			assert(p2, "RoduxNetworking:GET expects moduleScript argument")
			assert(p2, "RoduxNetworking:GET expects constructBuilderFunction argument")
			
			return GetModule(p1)(p2, p3)
		end,
		POST = function(p2, p3)
			-- upvalues: PostModule (upval), p1 (copy)
			return PostModule(p1)(p2, p3)
		end,
		PATCH = function(p2, p3)
			-- upvalues: PatchModule (upval), p1 (copy)
			return PatchModule(p1)(p2, p3)
		end,
		DELETE = function(p2, p3)
			-- upvalues: DeleteModule (upval), p1 (copy)
			return DeleteModule(p1)(p2, p3)
		end,
		getNetworkImpl = function()
			-- upvalues: p1 (copy)
			return p1.networkImpl
		end,
		setNetworkImpl = function(NetworkImpl)
			-- upvalues: p1 (copy)
			p1.networkImpl = NetworkImpl
		end
	}
end