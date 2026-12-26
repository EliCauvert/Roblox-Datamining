-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local function dumpProperty(p1, p2)
	local Success, Result = pcall(function()
		-- upvalues: p1 (copy), p2 (copy)
		return p1[p2]
	end)
	
	return if Success then tostring(Result) else nil
end

local function dumpInstance(p1, p2): string
	local Name = p1.Name
	local Flag = false
	
	for _, Value in p2 or {} do
		local Success, Result = pcall(function()
			-- upvalues: p1 (copy), Value (copy)
			return p1[Value]
		end)
		local Text = if Success then tostring(Result) else nil
		
		if Text then
			local Text1 = nil
			if Flag then
				Text1 = Name .. ", "
			else
				Flag = true
				Text1 = Name .. "   ("
			end
			Name = Text1 .. Value .. "=" .. Text
		end
	end
	if Flag then
		Name ..= ")"
	end
	return Name .. "\n"
end

local function dumpInstanceTree(Object, p3, Text): string
	-- upvalues: dumpInstance (copy), dumpInstanceTree (copy)
	if Object == nil then
		return Text .. "[nil Instance]\n"
	end
	if Object.Name == nil then
		return Text .. "[Invalid Instance]\n"
	end
	local Text1 = Text .. dumpInstance(Object, p3)
	
	for _, Child in Object:GetChildren() do
		Text1 ..= dumpInstanceTree(Child, p3, Text .. "   ")
	end
	return Text1
end

return function(p4, p5)
	-- upvalues: dumpInstanceTree (copy)
	return (dumpInstanceTree(p4, p5, ""))
end