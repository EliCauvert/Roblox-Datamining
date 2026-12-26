-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.3ms ]]

local Signal = require(script:FindFirstAncestor("SessionizationUtil").Parent.AppCommonLib).Signal
local Module1 = {}
Module1.__index = Module1

function Module1.new(Sid, Tag)
	-- upvalues: Module1 (copy)
	local Data = {
		parent = nil,
		sid = Sid,
		tag = Tag,
		metadata = {},
		children = {},
		timestamp = tick()
	}
	setmetatable(Data, { __index = Module1 })
	
	return Data
end

function Module1:addChild(Sid, Tag)
	-- upvalues: Module1 (copy)
	local NewModule = Module1.new(Sid, Tag)
	NewModule.parent = self
	self.children[Sid] = NewModule
end

function Module1:dump(Text, DumpResult)
	local Text1 = DumpResult .. `{Text} sid: {self.sid}, tag: {self.tag}\n`
	local Text2 = Text .. "----"
	
	for _, Child in self.children do
		Text1 = Child:dump(Text2, Text1)
	end
	return Text1
end

function findSid(p1, Sid)
	if p1.sid == Sid then
		return p1
	end
	local Sid1 = nil
	for _, Child in p1.children do
		Sid1 = findSid(Child, Sid)
		
		if Sid1 ~= nil then
			return Sid1
		end
	end
	return nil
end

local Module = { MOCK_ROOT_SID = "MOCK_ROOT_SID" }
Module.__index = Module

function Module.new()
	-- upvalues: Module1 (copy), Module (copy), Signal (copy)
	local Data = {
		mockRootNode = Module1.new(Module.MOCK_ROOT_SID, Module.MOCK_ROOT_SID),
		SessionChangedSignal = Signal.new()
	}
	setmetatable(Data, { __index = Module })
	
	return Data
end

function Module:_resetMockData()
	-- upvalues: Module1 (copy), Module (copy)
	self.mockRootNode = Module1.new(Module.MOCK_ROOT_SID, Module.MOCK_ROOT_SID)
end

function Module:_findSid(p2)
	return findSid(self.mockRootNode, p2)
end

function Module:_dumpSessionTree()
	if self.mockRootNode == nil then
		return "Root node is nil!"
	else
		return self.mockRootNode:dump("", "")
	end
end

function Module:GetRootSID()
	return self.MOCK_ROOT_SID
end

function Module:SetSession(p2, p3, p4)
	(findSid(self.mockRootNode, p2) or self.mockRootNode):addChild(p3, p4)
end

function Module:ReplaceSession(p2, p3)
	local Sid = findSid(self.mockRootNode, p2)
	
	if Sid ~= nil and Sid.parent ~= nil then
		Sid.parent.children[p2] = nil
		Sid.parent:addChild(p2, p3)
	end
end

function Module:RemoveSession(Sid)
	local Sid1 = findSid(self.mockRootNode, Sid)
	
	if Sid1 ~= nil then
		local Parent = Sid1.parent
		
		if Parent ~= nil then
			Parent.children[Sid] = nil
		end
	end
end

function Module:GetMetadata(p2, p3)
	local Sid = findSid(self.mockRootNode, p2)
	
	return if Sid == nil then nil else Sid.metadata[p3]
end

function Module:SetMetadata(p2, p3, p4)
	local Sid = findSid(self.mockRootNode, p2)
	
	if Sid ~= nil then
		Sid.metadata[p3] = p4
	end
end

function Module:SessionExists(p2): boolean
	return findSid(self.mockRootNode, p2) ~= nil
end

function Module:RemoveSessionsWithMetadataKey(p2)
	if p2 == nil then return end
	local function findNodeWithMetadataKey(p3, MockRootNode)
		-- upvalues: findNodeWithMetadataKey (copy)
		if MockRootNode ~= nil then
			if MockRootNode.metadata[p3] ~= nil then
				return MockRootNode
			end
			local NodeWithMetadataKey = nil
			for _, Child in MockRootNode.children do
				NodeWithMetadataKey = findNodeWithMetadataKey(p3, Child)
				
				if NodeWithMetadataKey ~= nil then
					return NodeWithMetadataKey
				end
			end
		end
		return nil
	end
	
	local NodeWithMetadataKey = findNodeWithMetadataKey(p2, self.mockRootNode)
	while NodeWithMetadataKey ~= nil do
		self:RemoveSession(NodeWithMetadataKey.sid)
		NodeWithMetadataKey = findNodeWithMetadataKey(p2, self.mockRootNode)
	end
end

function Module:generateSessionInfoString(_, _, _, _): string
	return ""
end

function Module:GetSessionTag(p4)
	local Sid = findSid(self.mockRootNode, p4)
	
	return if Sid == nil then "" else Sid.tag
end

return Module