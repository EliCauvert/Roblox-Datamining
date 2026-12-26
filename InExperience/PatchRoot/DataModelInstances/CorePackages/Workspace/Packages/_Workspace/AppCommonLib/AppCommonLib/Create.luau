-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

return function(p1)
	return function(List)
		-- upvalues: p1 (copy)
		local NewInstance = Instance.new(p1)
		local Parent = nil
		
		for i, Value in pairs(List) do
			if type(i) == "number" and typeof(Value) == "Instance" then
				Value.Parent = NewInstance
			elseif type(i) == "string" then
				if i == "Parent" then
					Parent = Value
				else
					NewInstance[i] = Value
				end
			end
		end
		NewInstance.Parent = Parent
		
		return NewInstance
	end
end