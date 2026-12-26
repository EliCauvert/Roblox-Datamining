-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Module1 = {}
Module1.__index = Module1

function Module1.new(Data)
	-- upvalues: Module1 (copy)
	local Meta = setmetatable({}, Module1)
	Meta.children = {}
	Meta.isEndOfWord = false
	Meta.data = Data
	
	return Meta
end

local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy), Module1 (copy)
	local Meta = setmetatable({}, Module)
	Meta.root = Module1.new("")
	
	return Meta
end

function Module:insert(Text: string)
	-- upvalues: Module1 (copy)
	local Root = self.root
	
	for i = 1, #Text do
		local Segment = string.sub(Text, i, i)
		
		if not Root.children[Segment] then
			Root.children[Segment] = Module1.new(Segment)
		end
		Root = Root.children[Segment]
	end
	Root.isEndOfWord = true
end

function Module:autocomplete(Text: string)
	local T = {}
	local Root = self.root
	
	for i = 1, #Text do
		local Segment = string.sub(Text, i, i)
		
		if not Root.children[Segment] then
			return T
		end
		Root = Root.children[Segment]
	end
	self:_collect(Root, T, (string.sub(Text, 1, #Text - 1)))
	
	return T
end

function Module:_collect(Root, List, Text)
	if Root.isEndOfWord then
		table.insert(List, Text .. Root.data)
	end
	for _, Child in pairs(Root.children) do
		self:_collect(Child, List, Text .. Root.data)
	end
end

return Module