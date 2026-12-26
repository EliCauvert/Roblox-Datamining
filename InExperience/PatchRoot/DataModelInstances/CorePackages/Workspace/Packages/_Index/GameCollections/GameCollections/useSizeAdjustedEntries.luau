-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script:FindFirstAncestor("GameCollections").Parent
local CryoModule = require(Parent.Cryo)
local ReactModule = require(Parent.React)

return function(p1, p2, p3)
	-- upvalues: ReactModule (copy), CryoModule (copy)
	return ReactModule.useMemo(function()
		-- upvalues: p1 (copy), CryoModule (upval), p2 (copy), p3 (copy)
		local List = {}
		local Flag = false
		
		for _, Value in p1 do
			local SpanOverride = Value.spanOverride
			
			if SpanOverride then
				Flag = true
				local ColSpan = SpanOverride.colSpan or 1
				local RowSpan = SpanOverride.rowSpan or 1
				table.insert(List, CryoModule.Dictionary.join(Value, {
					sizeOverride = UDim2.new(ColSpan, (p2 or 0) * (ColSpan - 1), RowSpan, (p3 or 0) * (RowSpan - 1))
				}))
			else
				table.insert(List, Value)
			end
		end
		return if Flag then List else p1
	end, { p1, p2, p3 })
end