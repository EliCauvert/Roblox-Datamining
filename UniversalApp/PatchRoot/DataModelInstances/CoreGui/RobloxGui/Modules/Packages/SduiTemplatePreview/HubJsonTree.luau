local _ = script:FindFirstAncestor("SduiTemplatePreview").Parent

return table.freeze({
	setAt = function(p1, p2, p3)
		if #p2 == 0 then
			return p3
		else
			local function write(Tbl, Count: number)
				-- upvalues: p2 (copy), p3 (copy), write (copy)
				local Copy = if typeof(Tbl) == "table" then table.clone(Tbl) else {}
				local v1 = p2[Count]
				
				if Count == #p2 then
					Copy[v1] = p3
					
					return Copy
				else
					Copy[v1] = write(Copy[v1], Count + 1)
					
					return Copy
				end
			end
			
			return (write(p1, 1))
		end
	end
})