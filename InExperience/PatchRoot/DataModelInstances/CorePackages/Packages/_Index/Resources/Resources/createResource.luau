-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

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

local function disposeChildren(p1)
	local List = {}
	
	for i = #p1, 1, -1 do
		local Success, Result = pcall(p1[i])
		
		if not Success then
			table.insert(List, Result)
		end
	end
	if #List > 0 then
		error(table.concat(List, "\n"))
	end
end

return function(p2)
	-- upvalues: disposeChildren (copy)
	local Flag = false
	local List = {}
	
	local function dispose() --[[ Line: 37 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Flag (ref), List (ref), disposeChildren (upval)
		if not Flag then
			Flag = true
			local List1 = List
			List = {}
			disposeChildren(List1)
		end
	end
	
	local function capture(p3) --[[ Line: 46 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Flag (ref), List (ref)
		if Flag then
			error("attempted to track a child after the resource has been disposed")
		else
			table.insert(List, p3)
		end
	end
	
	local Enabled = false
	
	local function handleError(p3, ...)
		-- upvalues: Flag (ref), List (ref), disposeChildren (upval), dispose (copy)
		if not p3 then
			dispose()
			error((select(1, ...)))
		end
		return ...
	end
	
	return function()
		-- upvalues: Enabled (ref), dispose (copy)
		if not Enabled then
			Enabled = true
			dispose()
		end
	end, handleError(pcall(p2, function(p3, ...)
		-- upvalues: Flag (ref), List (ref), capture (copy)
		capture(p3)
		return ...
	end))
end