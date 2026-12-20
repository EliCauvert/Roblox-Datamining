local ConstantGetterModule = require(script.Parent.Parent.constantGetter)

local function _(p1)
	local ValueType = typeof(p1)
	
	return if ValueType == "boolean" then p1 elseif ValueType == "number" then p1 elseif ValueType == "string" then p1 else nil
end

local _ = function(p1): boolean
	return typeof(p1) == "table" and getmetatable(p1) == nil
end

local _ = function(Text: string): boolean
	return string.match(Text, "^on%u") ~= nil
end

local function collect(List, List2, List1, IsGetter)
	-- upvalues: collect (copy)
	local ValueType = typeof(List2)
	local List3 = if ValueType == "boolean" then List2 elseif ValueType == "number" then List2 elseif ValueType == "string" then List2 else nil
	
	if List3 ~= nil then
		table.insert(List, {
			name = table.concat(List1, "."),
			path = List1,
			default = List3,
			isGetter = IsGetter
		})
		
		return
	end
	if typeof(List2) == "table" and getmetatable(List2) == nil and #List1 < 3 then
		for i, value in List2 do
			if typeof(i) == "string" then
				local Copy = table.clone(List1)
				table.insert(Copy, i)
				collect(List, value, Copy, IsGetter)
			end
		end
	end
end

local function cloneDeep(List)
	-- upvalues: cloneDeep (copy)
	if typeof(List) ~= "table" or getmetatable(List) ~= nil then
		return List
	end
	local t = {}
	
	for i, value in List do
		t[i] = cloneDeep(value)
	end
	return t
end

local _ = function(p1)
	local Success, Result = pcall(p1, false)
	
	return if Success then Result else nil
end

local function entriesOf(List)
	-- upvalues: collect (copy)
	local t = {}
	
	for i, value in List do
		if string.match(i, "^on%u") == nil and i ~= "containerWidth" and i ~= "variant" then
			if typeof(value) == "function" then
				local Success, Result = pcall(value, false)
				collect(t, if Success then Result else nil, { i }, true)
			else
				collect(t, value, { i }, false)
			end
		end
	end
	return t
end

local _ = function(p1)
	local ContainerWidth = p1.containerWidth
	local Result1 = nil
	
	if typeof(ContainerWidth) == "function" then
		local Success, Result = pcall(ContainerWidth, false)
		Result1 = if Success then Result else nil
	else
		Result1 = ContainerWidth
	end
	return if typeof(Result1) == "number" then Result1 else nil
end

local _ = function(p1, p2)
	local Variant = if p1 then p1.variant else nil
	
	if typeof(Variant) == "table" then
		Variant = Variant[1]
	end
	return if typeof(Variant) == "string" and p2[Variant] ~= nil then Variant else "Sample"
end

return function(Callback, p1)
	-- upvalues: entriesOf (copy), cloneDeep (copy), ConstantGetterModule (copy)
	local P10 = p1 or {}
	local CallbackResult = Callback()
	local EntriesOfResult = entriesOf(CallbackResult)
	local ContainerWidth = CallbackResult.containerWidth
	local Result1 = nil
	
	if typeof(ContainerWidth) == "function" then
		local Success, Result = pcall(ContainerWidth, false)
		Result1 = if Success then Result else nil
	else
		Result1 = ContainerWidth
	end
	local Result2 = (if typeof(Result1) == "number" then Result1 else nil) or 360
	local List = {}
	
	for i in P10 do
		table.insert(List, i)
	end
	table.sort(List)
	table.insert(List, 1, "Sample")
	local Controls = { variant = List, containerWidth = Result2 }
	
	for _, value in EntriesOfResult do
		Controls[value.name] = value.default
	end
	return {
		controls = Controls,
		apply = function(Controls)
			-- upvalues: Callback (copy), P10 (copy), EntriesOfResult (copy), cloneDeep (upval), ConstantGetterModule (upval), Result2 (copy)
			local CallbackResult = Callback()
			local Variant = if Controls then Controls.variant else nil
			
			if typeof(Variant) == "table" then
				Variant = Variant[1]
			end
			local Variant1 = if typeof(Variant) == "string" and P10[Variant] ~= nil then Variant else "Sample"
			local Entry: (any) -> () = P10[Variant1]
			
			if Entry then
				Entry(CallbackResult)
			end
			local t = {}
			local t1 = {}
			
			if Controls then
				for _, value in EntriesOfResult do
					local Control = Controls[value.name]
					local ValueType = typeof(Control)
					local Control1 = if ValueType == "boolean" then Control elseif ValueType == "number" then Control elseif ValueType == "string" then Control else nil
					
					if Control1 ~= nil and typeof(Control1) == typeof(value.default) and Control1 ~= value.default then
						local PathEntry = value.path[1]
						t[PathEntry] = t[PathEntry] or {}
						t1[PathEntry] = value.isGetter
						table.insert(t[PathEntry], { path = value.path, value = Control1 })
					end
				end
			end
			for i, value1 in t do
				local Result1 = nil
				if t1[i] then
					local Success, Result = pcall(CallbackResult[i], false)
					Result1 = if Success then Result else nil
				else
					Result1 = CallbackResult[i]
				end
				local CloneDeepResult = cloneDeep(Result1)
				
				for _, value2 in value1 do
					if #value2.path == 1 then
						CloneDeepResult = value2.value
						continue
					end
					local CloneDeepResult1 = CloneDeepResult
					
					for i1 = 2, #value2.path - 1 do
						CloneDeepResult1 = CloneDeepResult1[value2.path[i1]]
					end
					CloneDeepResult1[value2.path[#value2.path]] = value2.value
				end
				CallbackResult[i] = if t1[i] then ConstantGetterModule(CloneDeepResult) else CloneDeepResult
			end
			local ContainerWidth = CallbackResult.containerWidth
			local Result4 = nil
			
			if typeof(ContainerWidth) == "function" then
				local Success1, Result3 = pcall(ContainerWidth, false)
				Result4 = if Success1 then Result3 else nil
			else
				Result4 = ContainerWidth
			end
			local Result5 = (if typeof(Result4) == "number" then Result4 else nil) or Result2
			local ContainerWidth1 = if Controls then Controls.containerWidth else nil
			
			if typeof(ContainerWidth1) == "number" and ContainerWidth1 ~= Result2 then
				Result5 = ContainerWidth1
				
				if CallbackResult.containerWidth ~= nil then
					CallbackResult.containerWidth = ConstantGetterModule(Result5)
				end
			end
			return {
				viewModel = CallbackResult,
				containerWidth = Result5,
				variant = Variant1
			}
		end
	}
end