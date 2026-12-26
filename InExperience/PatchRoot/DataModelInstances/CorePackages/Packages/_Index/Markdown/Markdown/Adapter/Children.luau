-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local _ = require(script:FindFirstAncestor("Markdown").Parent.CommonMark)
local _ = require(script.Parent.Registry)

return {
	units = function(p1, p2, p3)
		local List1 = {}
		local List = nil
		
		local function flushRun() --[[ Line: 28 | Recovered 2 calls inlined by the compiler ]]
			-- upvalues: List (ref), List1 (copy)
			if List ~= nil then
				table.insert(List1, { inlines = List })
				List = nil
			end
		end
		
		local FirstChilds = { p1:getFirstChild() }
		local Index = 1
		while Index > 0 do
			local FirstChild = FirstChilds[Index]
			
			if FirstChild == nil then
				FirstChilds[Index] = nil
				Index -= 1
				
				if List == nil then continue end
				table.insert(List1, { inlines = List })
				List = nil
				continue
			else
				FirstChilds[Index] = FirstChild:getNext()
				
				if FirstChild.isBlock then
					local Handler = if p3 and FirstChild.kind == "ListItem" then "handler" else (p2.block[FirstChild.kind] or p2.unknownBlock).form
					
					if Handler == "drop" then continue end
					if Handler == "children" then
						flushRun()
						Index += 1
						FirstChilds[Index] = FirstChild:getFirstChild()
					else
						flushRun()
						table.insert(List1, { block = FirstChild })
					end
				elseif List == nil then
					List = { FirstChild }
				else
					table.insert(List, FirstChild)
				end
			end
		end
		return List1
	end,
	isList = function(p4): boolean
		local Block = p4.block
		
		return Block ~= nil and (Block.kind == "BulletList" or Block.kind == "OrderedList")
	end,
	isParagraphLike = function(p4): boolean
		local Block = p4.block
		
		return Block == nil or Block.kind == "Paragraph"
	end
}