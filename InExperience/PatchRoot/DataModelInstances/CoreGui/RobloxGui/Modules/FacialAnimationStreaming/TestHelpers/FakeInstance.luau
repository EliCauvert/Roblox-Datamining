-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.7ms ]]

local CreateFakeSignalModule = require(script.Parent.createFakeSignal)
local Config = {
	MeshPart = { "MeshPart", "BasePart", "Instance" },
	Part = { "Part", "BasePart", "Instance" }
}
local Module = {}
Module.__index = Module

function Module.new(ClassName, p1)
	-- upvalues: CreateFakeSignalModule (copy), Module (copy)
	return (setmetatable({
		Parent = nil,
		_isDataModelRoot = false,
		Destroyed = false,
		ClassName = ClassName,
		Name = p1 or ClassName,
		_children = {},
		DescendantAdded = CreateFakeSignalModule(),
		DescendantRemoving = CreateFakeSignalModule(),
		AncestryChanged = CreateFakeSignalModule()
	}, Module))
end

function Module.newDataModelRoot()
	-- upvalues: Module (copy)
	local Workspace = Module.new("Workspace")
	Workspace._isDataModelRoot = true
	
	return Workspace
end

function Module:IsA(Value): boolean
	-- upvalues: Config (copy)
	if self.ClassName == Value then
		return true
	else
		local Setting = Config[self.ClassName]
		
		return if Setting then table.find(Setting, Value) ~= nil else Value == "Instance"
	end
end

function Module:IsDescendantOf(Parent): boolean
	local Parent1 = self.Parent
	while Parent1 do
		if Parent1 == Parent then
			return true
		end
		if Parent == game and Parent1._isDataModelRoot then
			return true
		end
		Parent1 = Parent1.Parent
	end
	return false
end

function Module:GetChildren()
	return table.clone(self._children)
end

function Module.GetDescendants(p1)
	local List = {}
	
	for _, Child in p1._children do
		table.insert(List, Child)
		
		for _, Descendant in Child:GetDescendants() do
			table.insert(List, Descendant)
		end
	end
	return List
end

function Module.FindFirstChildOfClass(p2, ClassName)
	for _, Child in p2._children do
		if Child.ClassName == ClassName then
			return Child
		end
	end
	return nil
end

function Module.FindFirstChildWhichIsA(Object, ClassName, p3)
	for _, Value in if p3 then Object:GetDescendants() else Object._children do
		if Value:IsA(ClassName) then
			return Value
		end
	end
	return nil
end

local function forEachAncestor(Parent, Callback: (any) -> ())
	local Parent1 = Parent
	while Parent1 do
		Callback(Parent1)
		Parent1 = Parent1.Parent
	end
end

local function fireAncestryChanged(Object, Parent)
	Object.AncestryChanged:Fire(Object, Parent)
	
	for _, Descendant in Object:GetDescendants() do
		Descendant.AncestryChanged:Fire(Object, Parent)
	end
end

function Module:setParent(Parent)
	-- upvalues: fireAncestryChanged (copy)
	local Parent1 = self.Parent
	
	if Parent1 == Parent then return end
	if Parent1 then
		local List = { self }
		
		for _, Descendant in self:GetDescendants() do
			table.insert(List, Descendant)
		end
		local function v11(Parent) --[[ Line: 124 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: List (copy)
			for _, Value in List do
				Parent.DescendantRemoving:Fire(Value)
			end
		end
		
		local Parent2 = Parent1
		while Parent2 do
			v11(Parent2)
			Parent2 = Parent2.Parent
		end
		local FoundIndex: number? = table.find(Parent1._children, self)
		
		if FoundIndex then
			table.remove(Parent1._children, FoundIndex)
		end
	end
	self.Parent = Parent
	
	if Parent then
		table.insert(Parent._children, self)
		local List1 = { self }
		
		for _, Descendant1 in self:GetDescendants() do
			table.insert(List1, Descendant1)
		end
		local function v15(Parent) --[[ Line: 143 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: List1 (copy)
			for _, Value in List1 do
				Parent.DescendantAdded:Fire(Value)
			end
		end
		
		local Parent3 = Parent
		while Parent3 do
			v15(Parent3)
			Parent3 = Parent3.Parent
		end
	end
	fireAncestryChanged(self, Parent)
end

function Module:Destroy()
	self.Destroyed = true
	self:setParent(nil)
end

return Module