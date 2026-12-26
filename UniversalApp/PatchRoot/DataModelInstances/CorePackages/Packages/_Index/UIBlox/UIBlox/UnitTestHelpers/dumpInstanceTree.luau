-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local function dumpInstanceTree(Object, p1)
	-- upvalues: dumpInstanceTree (copy)
	local p2 = p1 or ""
	assert(p2 ~= nil, "indent must be a string")
	
	if Object == nil then
		print(p2 .. "[nil Instance]")
		
		return
	end
	assert(Object ~= nil, "instance must be non-nil")
	print(p2 .. Object.Name)
	local Text = p2 .. "  "
	
	for _, Child in ipairs(Object:GetChildren()) do
		dumpInstanceTree(Child, Text)
	end
end

return dumpInstanceTree