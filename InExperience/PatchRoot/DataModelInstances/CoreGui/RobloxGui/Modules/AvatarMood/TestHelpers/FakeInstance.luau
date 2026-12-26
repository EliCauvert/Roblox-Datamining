-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.5ms ]]

local CreateFakeSignalModule = require(script.Parent.createFakeSignal)
local Config = {
	MeshPart = { "BasePart" },
	Part = { "BasePart" },
	LocalScript = { "BaseScript" }
}
local Module = {}
Module.__index = Module

function Module.new(ClassName, p1)
	-- upvalues: CreateFakeSignalModule (copy), Module (copy)
	return (setmetatable({
		Parent = nil,
		ClassName = ClassName,
		Name = p1 or ClassName,
		_children = {},
		ChildAdded = CreateFakeSignalModule(),
		ChildRemoved = CreateFakeSignalModule(),
		DescendantAdded = CreateFakeSignalModule(),
		DescendantRemoving = CreateFakeSignalModule(),
		Changed = CreateFakeSignalModule()
	}, Module))
end

function Module:IsA(Value): boolean
	-- upvalues: Config (copy)
	if self.ClassName == Value or Value == "Instance" then
		return true
	else
		local Setting = Config[self.ClassName]
		
		return Setting ~= nil and table.find(Setting, Value) ~= nil
	end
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

function Module.FindFirstChild(p2, Name)
	for _, Child in p2._children do
		if Child.Name == Name then
			return Child
		end
	end
	return nil
end

function Module.FindFirstChildOfClass(p3, ClassName)
	for _, Child in p3._children do
		if Child.ClassName == ClassName then
			return Child
		end
	end
	return nil
end

function Module.FindFirstChildWhichIsA(Object, ClassName, p4)
	for _, Value in if p4 then Object:GetDescendants() else Object._children do
		if Value:IsA(ClassName) then
			return Value
		end
	end
	return nil
end

local function subtree(Object)
	local List = { Object }
	
	for _, Descendant in Object:GetDescendants() do
		table.insert(List, Descendant)
	end
	return List
end

local function forEachAncestor(p5, Callback: (any) -> ())
	while p5 do
		Callback(p5)
		p5 = p5.Parent
	end
end

function Module:setParent(Parent)
	local Parent1 = self.Parent
	
	if Parent1 == Parent then return end
	if Parent1 then
		local List = { self }
		
		for _, Descendant in self:GetDescendants() do
			table.insert(List, Descendant)
		end
		local Parent2 = Parent1
		
		local function v10(Parent) --[[ Line: 106 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: List (copy)
			for _, Value in List do
				Parent.DescendantRemoving:Fire(Value)
			end
		end
		while Parent2 do
			v10(Parent2)
			Parent2 = Parent2.Parent
		end
		table.remove(Parent1._children, table.find(Parent1._children, self))
		self.Parent = nil
		Parent1.ChildRemoved:Fire(self)
	end
	self.Parent = Parent
	
	if Parent then
		table.insert(Parent._children, self)
		Parent.ChildAdded:Fire(self)
		local List1 = { self }
		
		for _, Descendant1 in self:GetDescendants() do
			table.insert(List1, Descendant1)
		end
		local Parent3 = Parent
		
		local function v13(Parent) --[[ Line: 122 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: List1 (copy)
			for _, Value in List1 do
				Parent.DescendantAdded:Fire(Value)
			end
		end
		while Parent3 do
			v13(Parent3)
			Parent3 = Parent3.Parent
		end
	end
end

function Module:setProperty(Key, p6)
	self[Key] = p6
	self.Changed:Fire(Key)
end

function Module:Destroy()
	self.Destroyed = true
	self:setParent(nil)
end

return Module