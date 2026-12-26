-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.1ms ]]

local function parsePath(Text: string)
	local Parts = string.split(Text, "/")
	
	for i = #Parts, 1, -1 do
		if Parts[i] == "" then
			table.remove(Parts, i)
		end
	end
	return Parts
end

local function isManifestResolved(InstanceDoesNotExists, ManifestSizeTarget): boolean --[[ Line: 14 | Recovered 1 call inlined by the compiler ]]
	local Count = 0
	
	for _ in pairs(InstanceDoesNotExists) do
		Count += 1
	end
	assert(Count <= ManifestSizeTarget, Count)
	
	return Count == ManifestSizeTarget
end

local function unbindNodeDescend(p1, RootInstToManifestIsNil)
	-- upvalues: unbindNodeDescend (copy)
	if p1.instance == nil then return end
	p1.instance = nil
	local Connections = p1.connections
	
	if Connections then
		for _, Connection in ipairs(Connections) do
			Connection:Disconnect()
		end
		table.clear(Connections)
	end
	if RootInstToManifestIsNil and p1.alias then
		RootInstToManifestIsNil[p1.alias] = nil
	end
	local Children = p1.children
	
	if Children then
		for _, Child in pairs(Children) do
			unbindNodeDescend(Child, RootInstToManifestIsNil)
		end
	end
end

local Module = {}
Module.__index = Module

function Module.new(List, _boundFn)
	-- upvalues: parsePath (copy), Module (copy)
	local _dtorMap = {}
	local _connections = {}
	local _rootInstToRootNode = {}
	local _rootInstToManifest = {}
	local _parsedManifest = {}
	local _manifestSizeTarget = 1
	
	for i, Value in pairs(List) do
		_parsedManifest[i] = parsePath(Value)
		_manifestSizeTarget += 1
	end
	return (setmetatable({
		_boundFn = _boundFn,
		_parsedManifest = _parsedManifest,
		_manifestSizeTarget = _manifestSizeTarget,
		_dtorMap = _dtorMap,
		_connections = _connections,
		_rootInstToRootNode = _rootInstToRootNode,
		_rootInstToManifest = _rootInstToManifest
	}, Module))
end

function Module:_startBoundFn(Key, InstanceDoesNotExists)
	local BoundFnFunction = self._boundFn
	local DtorMap = self._dtorMap
	local Callback: () -> () = DtorMap[Key]
	
	if Callback then
		Callback()
		DtorMap[Key] = nil
	end
	local BoundFnResult = BoundFnFunction(InstanceDoesNotExists)
	
	if BoundFnResult then
		DtorMap[Key] = BoundFnResult
	end
end

function Module:_stopBoundFn(Key)
	local DtorMap = self._dtorMap
	local Callback: () -> () = DtorMap[Key]
	
	if Callback then
		Callback()
		DtorMap[Key] = nil
	end
end

function Module:bindRoot(Key)
	-- upvalues: unbindNodeDescend (copy), isManifestResolved (copy)
	debug.profilebegin("AtomicBinding:BindRoot")
	local ParsedManifest = self._parsedManifest
	local RootInstToRootNode = self._rootInstToRootNode
	local RootInstToManifest = self._rootInstToManifest
	local ManifestSizeTarget = self._manifestSizeTarget
	
	if RootInstToManifest[Key] ~= nil then return end
	local InstanceDoesNotExists = {}
	RootInstToManifest[Key] = InstanceDoesNotExists
	debug.profilebegin("BuildTree")
	local Data = { alias = "root", instance = Key }
	
	if next(ParsedManifest) then
		Data.children = {}
		Data.connections = {}
	end
	RootInstToRootNode[Key] = Data
	
	for Alias, Value in pairs(ParsedManifest) do
		local Data1 = Data
		
		for i, Value1 in ipairs(Value) do
			local Child = Data1.children[Value1] or {}
			
			if i == #Value then
				if Child.alias ~= nil then
					error("Multiple aliases assigned to one instance")
				end
				Child.alias = Alias
			else
				Child.children = Child.children or {}
				Child.connections = Child.connections or {}
			end
			Data1.children[Value1] = Child
			Data1 = Child
		end
	end
	debug.profileend()
	
	local function processNode(p2)
		-- upvalues: InstanceDoesNotExists (copy), processNode (copy), self (copy), Key (copy), unbindNodeDescend (upval), ManifestSizeTarget (copy), isManifestResolved (upval)
		local InstanceDoesNotExist = assert(p2.instance, "instance does not exist")
		local Children = p2.children
		local Alias = p2.alias
		local NoChildren = not Children
		
		if Alias then
			InstanceDoesNotExists[Alias] = InstanceDoesNotExist
		end
		if not NoChildren then
			local function processAddChild(Child)
				-- upvalues: Children (copy), processNode (upval)
				local Child1 = Children[Child.Name]
				
				if Child1 and Child1.instance == nil then
					Child1.instance = Child
					processNode(Child1)
				end
			end
			
			local function processDeleteChild(Child)
				-- upvalues: Children (copy), self (upval), Key (upval), unbindNodeDescend (upval), InstanceDoesNotExists (upval), InstanceDoesNotExist (copy), processNode (upval)
				local Name = Child.Name
				local Child1 = Children[Name]
				
				if not Child1 then return end
				if Child1.instance ~= Child then return end
				self:_stopBoundFn(Key)
				unbindNodeDescend(Child1, InstanceDoesNotExists)
				assert(Child1.instance == nil, "unbindNodeDescend failed")
				local Name1 = InstanceDoesNotExist:FindFirstChild(Name)
				
				if Name1 then
					local Child2 = Children[Name1.Name]
					
					if Child2 then
						if Child2.instance ~= nil then return end
						Child2.instance = Name1
						processNode(Child2)
					end
				end
			end
			
			for _, Child1 in ipairs(InstanceDoesNotExist:GetChildren()) do
				local Child = Children[Child1.Name]
				
				if Child and Child.instance == nil then
					Child.instance = Child1
					processNode(Child)
				end
			end
			table.insert(p2.connections, InstanceDoesNotExist.ChildAdded:Connect(processAddChild))
			table.insert(p2.connections, InstanceDoesNotExist.ChildRemoved:Connect(processDeleteChild))
		end
		if NoChildren then
			if isManifestResolved(InstanceDoesNotExists, ManifestSizeTarget) then
				self:_startBoundFn(Key, InstanceDoesNotExists)
			end
		end
	end
	
	debug.profilebegin("ResolveTree")
	processNode(Data)
	debug.profileend()
	debug.profileend()
end

function Module:unbindRoot(Key)
	-- upvalues: unbindNodeDescend (copy)
	local RootInstToRootNode = self._rootInstToRootNode
	local RootInstToManifest = self._rootInstToManifest
	self:_stopBoundFn(Key)
	local RootInstToRootNodeEntry = RootInstToRootNode[Key]
	
	if RootInstToRootNodeEntry then
		unbindNodeDescend(RootInstToRootNodeEntry, (assert(RootInstToManifest[Key], "rootInstToManifest is nil")))
		RootInstToRootNode[Key] = nil
	end
	RootInstToManifest[Key] = nil
end

function Module:destroy()
	-- upvalues: unbindNodeDescend (copy)
	debug.profilebegin("AtomicBinding:destroy")
	
	for _, Value in pairs(self._dtorMap) do
		Value:destroy()
	end
	table.clear(self._dtorMap)
	
	for _, Connection in ipairs(self._connections) do
		Connection:Disconnect()
	end
	table.clear(self._connections)
	local RootInstToManifest = self._rootInstToManifest
	
	for i, Value1 in pairs(self._rootInstToRootNode) do
		unbindNodeDescend(Value1, (assert(RootInstToManifest[i], "rootInstToManifest is nil")))
	end
	table.clear(self._rootInstToManifest)
	table.clear(self._rootInstToRootNode)
	debug.profileend()
end

return Module