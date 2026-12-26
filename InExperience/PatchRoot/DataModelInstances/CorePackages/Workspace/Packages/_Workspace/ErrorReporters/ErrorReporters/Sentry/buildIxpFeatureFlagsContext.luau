-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local function sortedKeys(List)
	local List1 = {}
	
	for i in List do
		if type(i) == "string" then
			table.insert(List1, i)
		end
	end
	table.sort(List1)
	
	return List1
end

local function buildVariableEvaluations(Flag, Result)
	if type(Result) == "boolean" then
		return { { flag = Flag, result = Result } }
	elseif type(Result) == "string" or type(Result) == "number" then
		local Text = tostring(Result)
		
		return {
			{ flag = Flag, result = Text },
			{ result = true, flag = Flag .. ":" .. Text }
		}
	else
		return nil
	end
end

return function(IXPService)
	-- upvalues: sortedKeys (copy), buildVariableEvaluations (copy)
	local Success, Result = pcall(function()
		-- upvalues: IXPService (copy)
		return IXPService:GetRegisteredUserLayersToStatus()
	end)
	
	if not Success or type(Result) ~= "table" then
		return nil
	end
	local Values = {}
	
	for _, Value in sortedKeys(Result) do
		if Result[Value] == Enum.IXPLoadingStatus.Initialized then
			local Success1, Result1 = pcall(function()
				-- upvalues: IXPService (copy), Value (copy)
				return IXPService:GetUserLayerVariables(Value)
			end)
			
			if Success1 and type(Result1) == "table" then
				for _, Value1 in sortedKeys(Result1) do
					local VariableEvaluations = buildVariableEvaluations(string.format("ixp.%s.%s", Value, Value1), Result1[Value1])
					
					if not (VariableEvaluations == nil or #Values + #VariableEvaluations > 100) then
						table.move(VariableEvaluations, 1, #VariableEvaluations, #Values + 1, Values)
					end
				end
			end
		end
	end
	return if #Values == 0 then nil else { values = Values }
end