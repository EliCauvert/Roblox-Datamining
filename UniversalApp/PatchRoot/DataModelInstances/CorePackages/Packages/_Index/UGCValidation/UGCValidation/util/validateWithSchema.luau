-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.2ms ]]

local function checkName(List, p1): boolean
	if type(List) == "table" then
		for _, Value in pairs(List) do
			if Value == p1 then
				return true
			end
		end
	elseif type(List) == "string" then
		return List == p1
	end
	return false
end

local function getReadableName(List)
	if type(List) == "table" then
		return table.concat(List, " or ")
	else
		return if type(List) == "string" then List else "*"
	end
end

local function validateWithSchemaHelper(p2, Key, p3)
	-- upvalues: validateWithSchemaHelper (copy)
	if Key.ClassName == p2.ClassName then
		local Flag = false
		
		if p2.Name == nil then
			Flag = true
		else
			local Name = p2.Name
			local Name1 = Key.Name
			local Flag2 = nil
			
			if type(Name) == "table" then
				local Flag1 = false
				
				for _, Value in pairs(Name) do
					if Value == Name1 then
						Flag2 = true
						Flag1 = true
						break
					end
				end
				if not Flag1 then
					Flag2 = false
				end
			elseif type(Name) == "string" then
				Flag2 = Name == Name1
			else
				Flag2 = false
			end
			if Flag2 then
				Flag = true
			end
		end
		if Flag then
			if p2._ignoreDescendants then
				assert(not p2._children, "if _ignoreDescendants is true, there should be no descendants in the schema as they would be ignored anyway")
				
				for _, Descendant in Key:GetDescendants() do
					p3[Descendant] = true
				end
				p3[Key] = true
				
				return { success = true }
			else
				if p2._children then
					local v1 = nil
					local Flag3 = nil
					for _, Child in pairs(p2._children) do
						Flag3 = false
						v1 = nil
						
						for _, Child1 in pairs(Key:GetChildren()) do
							if not p3[Child1] then
								local ValidateWithSchemaHelperResult = validateWithSchemaHelper(Child, Child1, p3)
								
								if ValidateWithSchemaHelperResult.success then
									Flag3 = true
									break
								else
									if ValidateWithSchemaHelperResult.message then
										v1 = ValidateWithSchemaHelperResult
									end
								end
							end
						end
						if not Flag3 and not Child._optional then
							if v1 then
								return v1
							else
								local Name = Child.Name
								
								return {
									success = false,
									message = "Could not find a " .. Child.ClassName .. " called " .. (if type(Name) == "table" then table.concat(Name, " or ") elseif type(Name) == "string" then Name else "*") .. " inside " .. Key.Name
								}
							end
						end
					end
				end
				p3[Key] = true
				
				return { success = true }
			end
		end
	end
	return { success = false }
end

return function(p4, Key, _)
	-- upvalues: validateWithSchemaHelper (copy)
	if Key.ClassName == p4.ClassName then
		local Flag = false
		
		if p4.Name == nil then
			Flag = true
		else
			local Name = p4.Name
			local Name1 = Key.Name
			local Flag2 = nil
			
			if type(Name) == "table" then
				local Flag1 = false
				
				for _, Value in pairs(Name) do
					if Value == Name1 then
						Flag2 = true
						Flag1 = true
						break
					end
				end
				if not Flag1 then
					Flag2 = false
				end
			elseif type(Name) == "string" then
				Flag2 = Name == Name1
			else
				Flag2 = false
			end
			if Flag2 then
				Flag = true
			end
		end
		if Flag then
			local T = {}
			
			if not validateWithSchemaHelper(p4, Key, T).success then
				return { success = false, message = "" }
			end
			local FullNames = {}
			
			for _, Descendant in pairs(Key:GetDescendants()) do
				if T[Descendant] == nil then
					FullNames[#FullNames + 1] = Descendant:GetFullName()
				end
			end
			return if #FullNames > 0 then { success = false, message = "" } else { success = true }
		end
	end
	local Name = p4.Name
	
	return {
		success = false,
		message = "Expected top-level instance to be a " .. p4.ClassName .. " named " .. (if type(Name) == "table" then table.concat(Name, " or ") elseif type(Name) == "string" then Name else "*")
	}
end