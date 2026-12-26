-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.9ms ]]

local Parent = script.Parent.Parent
local _ = require(Parent.util.Types)
local ErrorSourceStringsModule = require(Parent.validationSystem.ErrorSourceStrings)

local function checkName(List, Value): boolean --[[ Line: 6 | Recovered 2 calls inlined by the compiler ]]
	return if type(List) == "table" then table.find(List, Value) ~= nil else List == Value
end

local function getReadableName(List)
	if type(List) == "table" then
		return table.concat(List, " or ")
	else
		return if type(List) == "string" then List else "*"
	end
end

local function validateInstancesFromSchema(Object, p1, p2, p3, MissingErrorKey, SkipInstanceContext)
	-- upvalues: validateInstancesFromSchema (copy), ErrorSourceStringsModule (copy), checkName (copy)
	p2[Object] = true
	
	if p1._ignoreDescendants then
		assert(not p1._children, "if _ignoreDescendants is true, there should be no descendants in the schema as they would be ignored anyway")
		
		for _, Descendant in Object:GetDescendants() do
			p2[Descendant] = true
		end
	else
		local Flag = nil
		for _, Value in p1._children or {} do
			Flag = false
			
			for _, Child in Object:GetChildren() do
				if p2[Child] == nil and Child.ClassName == Value.ClassName then
					if Value.Name ~= nil then
						local Name = Value.Name
						local Name1 = Child.Name
						
						if not checkName(Name, Name1) then
							continue
						end
					end
					validateInstancesFromSchema(Child, Value, p2, p3, MissingErrorKey, SkipInstanceContext)
					Flag = true
					break
				end
			end
			if not Flag and not Value._optional then
				local Object1 = if SkipInstanceContext then nil else Object
				local MissingErrorKey1 = MissingErrorKey or ErrorSourceStringsModule.Keys.AssetSchemaMissingItem
				local Name = Value.Name
				local Data = {
					ParentPath = Object:GetFullName(),
					ExpectedClass = Value.ClassName,
					ExpectedName = if type(Name) == "table" then table.concat(Name, " or ") elseif type(Name) == "string" then Name else "*"
				}
				local RequiredName: string = `missing required {Value.ClassName}`
				local Named = nil
				
				if Value.Name then
					local Name2 = Value.Name
					Named = ` named '{if type(Name2) == "table" then table.concat(Name2, " or ") elseif type(Name2) == "string" then Name2 else "*"}'`
				else
					Named = ""
				end
				Data.detail = RequiredName .. Named .. ` inside '{Object.Name}'`
				p3:fail(MissingErrorKey1, Data, Object1)
			end
		end
	end
end

local function validateNoInstancesOutsideSchema(Object, p4, p5, UnauthorizedErrorKey, SkipInstanceContext)
	-- upvalues: ErrorSourceStringsModule (copy)
	local List = {}
	
	for _, Descendant in Object:GetDescendants() do
		if p4[Descendant] == nil then
			table.insert(List, Descendant:GetFullName())
		end
	end
	if #List > 0 then
		p5:fail(UnauthorizedErrorKey or ErrorSourceStringsModule.Keys.AssetSchemaUnexpectedItems, {
			UnexpectedDescendantPaths = table.concat(List, ", "),
			detail = `unauthorized instances found: {table.concat(List, ", ")}`
		}, if SkipInstanceContext then nil else Object)
	end
end

return function(p6, p7, p8, p9)
	-- upvalues: ErrorSourceStringsModule (copy), validateInstancesFromSchema (copy), validateNoInstancesOutsideSchema (copy), checkName (copy)
	local MissingErrorKey = if p9 then p9.missingErrorKey else nil
	local UnauthorizedErrorKey = if p9 then p9.unauthorizedErrorKey else nil
	local SkipInstanceContext = if p9 then p9.skipInstanceContext else nil
	local T = {}
	
	if not (if p9 then p9.skipRootClassCheck else nil) then
		if p7.ClassName ~= p6.ClassName then
			p8:fail(ErrorSourceStringsModule.Keys.AssetSchemaWrongRootClass, { RootClass = p6.ClassName, ExpectedClass = p7.ClassName })
			
			return
		end
		if p7.Name ~= nil then
			local Name = p7.Name
			local Name1 = p6.Name
			
			if not checkName(Name, Name1) then
				p8:fail(ErrorSourceStringsModule.Keys.AssetSchemaWrongRootName, { RootName = p6.Name, ExpectedName = p7.Name })
				
				return
			end
		end
	end
	validateInstancesFromSchema(p6, p7, T, p8, MissingErrorKey, SkipInstanceContext)
	validateNoInstancesOutsideSchema(p6, T, p8, UnauthorizedErrorKey, SkipInstanceContext)
end