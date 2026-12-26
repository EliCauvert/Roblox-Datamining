-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local v1 = nil
local Module = {
	get = function()
		-- upvalues: v1 (ref)
		return v1
	end,
	set = function(p1)
		-- upvalues: v1 (ref)
		v1 = p1
	end,
	cancel = function()
		-- upvalues: v1 (ref)
		local v2 = v1
		
		if v2 ~= nil then
			v1 = nil
			pcall(task.cancel, v2.thread)
		end
	end
}

function Module.flush()
	-- upvalues: v1 (ref), Module (copy)
	local v2 = v1
	
	if v2 == nil then
		return nil
	else
		Module.cancel()
		
		return v2.activate()
	end
end

return Module