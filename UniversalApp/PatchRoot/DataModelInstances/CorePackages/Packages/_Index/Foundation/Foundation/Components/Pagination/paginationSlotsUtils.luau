-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local PaginationDirectionModule = require(script:FindFirstAncestor("Foundation").Enums.PaginationDirection)
local Map = {
	[PaginationDirectionModule.First] = "first",
	[PaginationDirectionModule.Backward] = "back",
	[PaginationDirectionModule.Forward] = "forward",
	[PaginationDirectionModule.Last] = "last"
}

return {
	NAV_SLOT_IDS = Map,
	getPageSlotId = function(p1): string
		return `page-{p1}`
	end,
	getPaginationSelectableSlotOrder = function(p1)
		-- upvalues: Map (copy), PaginationDirectionModule (copy)
		local List = {}
		
		if p1.hasFirstLastButtons and not p1.isFirstDisabled then
			table.insert(List, Map[PaginationDirectionModule.First])
		end
		if not p1.isBackDisabled then
			table.insert(List, Map[PaginationDirectionModule.Backward])
		end
		if p1.pageSlots then
			for _, PageSlot in p1.pageSlots do
				if PageSlot ~= "ellipsis" and PageSlot ~= p1.currentPage then
					table.insert(List, `page-{PageSlot}`)
				end
			end
		end
		if not p1.isForwardDisabled then
			table.insert(List, Map[PaginationDirectionModule.Forward])
		end
		if p1.hasFirstLastButtons and not p1.isLastDisabled then
			table.insert(List, Map[PaginationDirectionModule.Last])
		end
		return List
	end,
	getVisiblePageSlots = function(A: number, B: number)
		if B <= 7 then
			local List = {}
			
			for i = 1, B do
				table.insert(List, i)
			end
			return List
		else
			local List1 = {}
			
			if A <= 4 then
				table.insert(List1, 1)
				table.insert(List1, 2)
				table.insert(List1, 3)
				table.insert(List1, 4)
				table.insert(List1, 5)
				table.insert(List1, "ellipsis")
				table.insert(List1, B)
				
				return List1
			end
			if B - 4 + 1 <= A then
				table.insert(List1, 1)
				table.insert(List1, "ellipsis")
				
				for i = B - 4, B do
					table.insert(List1, i)
				end
				return List1
			else
				table.insert(List1, 1)
				table.insert(List1, "ellipsis")
				
				for i1 = A - 1, A + 1 do
					table.insert(List1, i1)
				end
				table.insert(List1, "ellipsis")
				table.insert(List1, B)
				
				return List1
			end
		end
	end
}