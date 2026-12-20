local TypedReactModule = require(script:FindFirstAncestor("PageRuntimeDev").Parent.Parent.TypedReact.TypedReact)
local Callback = nil

return {
	pageFrameMock = function(p1)
		-- upvalues: Callback (ref), TypedReactModule (copy)
		local self = setmetatable({}, { __mode = "k" })
		
		return function(Tbl)
			-- upvalues: self (copy), Callback (upval), TypedReactModule (upval), p1 (copy)
			local Row = Tbl.row
			local SelfEntry: (any) -> any = if Row == nil then nil else self[Row]
			
			if SelfEntry == nil and Row ~= nil then
				SelfEntry = function(p2)
					-- upvalues: Callback (upval), TypedReactModule (upval), Row (copy)
					if Callback then
						Callback()
					end
					return TypedReactModule.createElement(Row, p2)
				end
				
				self[Row] = SelfEntry
			end
			local Copy = table.clone(Tbl)
			Copy.row = SelfEntry
			
			return TypedReactModule.createElement(p1, Copy)
		end
	end,
	countRowsInto = function(p1)
		-- upvalues: Callback (ref)
		Callback = p1
	end
}