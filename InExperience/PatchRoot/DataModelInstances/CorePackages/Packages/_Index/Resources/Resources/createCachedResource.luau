-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local _ = require(script.Parent.types)

local function once(p1)
	local Enabled = false
	
	return function()
		-- upvalues: Enabled (ref), p1 (copy)
		if not Enabled then
			Enabled = true
			p1()
		end
	end
end

return function(Callback)
	local v1 = nil
	local v2 = nil
	local Count = 0
	
	local function disposeResource() --[[ Line: 21 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Count (ref), v1 (ref), v2 (ref)
		Count -= 1
		
		if Count == 0 then
			v1 = nil
			
			if v2 ~= nil then
				local Callback: () -> () = v2
				v2 = nil
				Callback()
			end
		end
	end
	
	local function constructResource()
		-- upvalues: v2 (ref), v1 (ref), Callback (copy)
		v2, v3 = Callback()
	end
	
	local function handleError(Success, ...)
		-- upvalues: Count (ref), v1 (ref), v2 (ref), disposeResource (copy)
		if not Success then
			disposeResource()
			error(...)
		end
	end
	
	return function()
		-- upvalues: Count (ref), handleError (copy), constructResource (copy), disposeResource (copy), v1 (ref)
		Count += 1
		
		if Count == 1 then
			handleError(pcall(constructResource))
		end
		local Enabled = false
		
		return function()
			-- upvalues: Enabled (ref), disposeResource (copy)
			if not Enabled then
				Enabled = true
				disposeResource()
			end
		end, v1
	end
end