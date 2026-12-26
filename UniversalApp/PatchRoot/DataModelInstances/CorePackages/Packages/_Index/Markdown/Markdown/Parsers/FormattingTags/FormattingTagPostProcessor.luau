-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.5ms ]]

local _ = require(script:FindFirstAncestor("Markdown").Parent.CommonMark)
local FormattingTagModule = require(script.Parent.FormattingTag)
local Tags = FormattingTagModule.TAGS
local Module = {}
Module.__index = Module

function Module.new(_maxNesting)
	-- upvalues: Module (copy)
	return (setmetatable({ _maxNesting = _maxNesting }, Module))
end

local function tagOf(FirstChild) --[[ Line: 48 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Tags (copy)
	return if FirstChild.kind == "FormattingTagText" or FirstChild.kind == "HtmlInline" then Tags[FirstChild.literal] else nil
end

local function containersTopDown(p1)
	local List = {}
	local Map = { [p1] = 0 }
	local List1 = { p1 }
	while #List1 > 0 do
		local Removed = table.remove(List1)
		
		if Removed:getFirstChild() == nil then continue end
		table.insert(List, Removed)
		local FirstChild = Removed:getFirstChild()
		while FirstChild do
			Map[FirstChild] = Map[Removed] + (if FirstChild.isBlock then 0 else 1)
			table.insert(List1, FirstChild)
			FirstChild = FirstChild:getNext()
		end
	end
	return List, Map
end

local function wrap(p2, Next, MaxNesting, p3, p4): boolean
	-- upvalues: FormattingTagModule (copy)
	local Largest = 0
	local Next1 = p2:getNext()
	while Next1 ~= Next do
		Largest = math.max(Largest, p3[Next1] or 0)
		Next1 = Next1:getNext()
	end
	if p4 ~= nil and p4 <= Largest then
		return false
	end
	local NewFormattingTag = FormattingTagModule.new(MaxNesting)
	p2:insertBefore(NewFormattingTag)
	local Next2 = p2:getNext()
	while Next2 ~= Next do
		local Next3 = Next2:getNext()
		NewFormattingTag:appendChild(Next2)
		Next2 = Next3
	end
	p2:unlink()
	Next:unlink()
	p3[NewFormattingTag] = Largest + 1
	
	return true
end

local function pairChildren(p5, p6, p7)
	-- upvalues: Tags (copy), wrap (copy), tagOf (copy)
	local FirstChilds = {}
	local Names = {}
	local Config = { b = {}, i = {}, u = {}, s = {} }
	local FirstChild = p5:getFirstChild()
	while FirstChild ~= nil do
		local Next = FirstChild:getNext()
		local TagOfResult = tagOf(FirstChild)
		
		if TagOfResult ~= nil then
			local List = Config[TagOfResult.name]
			
			if TagOfResult.closing then
				local Item = List[#List]
				
				if Item ~= nil then
					local FirstChild1 = FirstChilds[Item]
					
					for i = #FirstChilds, Item, -1 do
						table.remove(Config[Names[i]])
						FirstChilds[i] = nil
						Names[i] = nil
					end
					if not wrap(FirstChild1, FirstChild, TagOfResult.name, p6, p7) then
						for i = #FirstChilds, 1, -1 do
							table.remove(Config[Names[i]])
							FirstChilds[i] = nil
							Names[i] = nil
						end
					end
				end
			else
				table.insert(FirstChilds, FirstChild)
				table.insert(Names, TagOfResult.name)
				table.insert(List, #FirstChilds)
			end
		end
		FirstChild = Next
	end
end

function Module:process(p8)
	-- upvalues: containersTopDown (copy), pairChildren (copy)
	local T = {}
	local ContainersTopDownResult, ContainersTopDownResult2 = containersTopDown(p8)
	local MaxNesting = self._maxNesting
	
	for i = #ContainersTopDownResult, 1, -1 do
		local ContainersTopDownResultEntry = ContainersTopDownResult[i]
		pairChildren(ContainersTopDownResultEntry, T, if MaxNesting == nil then nil else MaxNesting - ContainersTopDownResult2[ContainersTopDownResultEntry])
		
		if not ContainersTopDownResultEntry.isBlock then
			local Largest = 0
			local FirstChild = ContainersTopDownResultEntry:getFirstChild()
			while FirstChild ~= nil do
				Largest = math.max(Largest, T[FirstChild] or 0)
				FirstChild = FirstChild:getNext()
			end
			T[ContainersTopDownResultEntry] = Largest + 1
		end
	end
	return p8
end

return Module