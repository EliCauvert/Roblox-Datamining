-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Parent = script.Parent
local _ = require(Parent.Types)
local IncludesModule = require(Parent.includes)
local KeysModule = require(Parent.keys)
local SortFunction = table.sort

local function getDefaultCycles()
	return { nextRef = 1, visited = {}, refs = {}, omit = {} }
end

local function cycles(p1, p2: number, p3)
	-- upvalues: getDefaultCycles (copy), KeysModule (copy), SortFunction (copy), IncludesModule (copy), cycles (copy)
	if p2 == -1 then
		return p3
	end
	if typeof(p1) ~= "table" then
		return nil
	end
	local p4 = p3 or getDefaultCycles()
	
	if p4.visited[p1] then
		if not p4.refs[p1] then
			p4.refs[p1] = p4.nextRef
			p4.nextRef += 1
		end
		return nil
	else
		p4.visited[p1] = true
		local KeysModuleResult = KeysModule(p1)
		SortFunction(KeysModuleResult, function(p5, p6): boolean
			return if typeof(p5) == "number" and typeof(p6) == "number" then p5 < p6 else tostring(p5) < tostring(p6)
		end)
		
		for _, Value in ipairs(KeysModuleResult) do
			local v1 = p1[Value]
			
			if not IncludesModule(p4.omit, Value) then
				if p2 then
					cycles(Value, p2 - 1, p4)
					cycles(v1, p2 - 1, p4)
				else
					cycles(Value, nil, p4)
					cycles(v1, nil, p4)
				end
			end
		end
		return p4
	end
end

return cycles