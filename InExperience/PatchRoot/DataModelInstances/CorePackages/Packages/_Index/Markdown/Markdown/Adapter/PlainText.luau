-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local _ = require(script:FindFirstAncestor("Markdown").Parent.CommonMark)
local _ = require(script.Parent.Registry)

return function(p1, Parent): string
	local List = {}
	local FirstChild = Parent:getFirstChild()
	while FirstChild ~= nil do
		local InlineEntry = p1.inline[FirstChild.kind] or p1.unknownInline
		local Flag = false
		
		if InlineEntry.form == "text" then
			table.insert(List, InlineEntry.text(FirstChild))
		elseif InlineEntry.form ~= "drop" then
			local Literal = if FirstChild.kind == "HardLineBreak" then "\n" else FirstChild.literal
			
			if type(Literal) == "string" then
				table.insert(List, Literal)
			end
			Flag = true
		end
		local FirstChild1 = if Flag then FirstChild:getFirstChild() else nil
		
		if FirstChild1 == nil then
			local Parent1 = FirstChild
			while Parent1 ~= Parent and Parent1:getNext() == nil do
				Parent1 = Parent1:getParent()
			end
			FirstChild = if Parent1 == Parent then nil else Parent1:getNext()
		else
			FirstChild = FirstChild1
		end
	end
	return table.concat(List)
end