local _ = script:FindFirstAncestor("GamePlayButton").Parent

return {
	api = function(p1, _)
		local function refresh()
			-- upvalues: p1 (copy)
			local Success, Result = pcall(function()
				local PopLatencyService = game:GetService("PopLatencyService")
				
				return if PopLatencyService and type(PopLatencyService.SetForcedPop) == "function" then PopLatencyService:GetForcedPop() else nil
			end)
			
			if Success and type(Result) == "string" then
				p1.setSelection(Result)
				p1.setSupported(true)
				
				return
			else
				p1.setSupported(false)
			end
		end
		
		return {
			refresh = refresh,
			select = function(Selection): boolean
				-- upvalues: refresh (copy), p1 (copy)
				local Success = pcall(function()
					-- upvalues: Selection (copy)
					game:GetService("PopLatencyService"):SetForcedPop(Selection)
				end)
				refresh()
				
				return Success and (p1.getSupported(false) and p1.getSelection(false) == Selection)
			end,
			getSnapshot = function()
				local Success, Result = pcall(function()
					return game:GetService("PopLatencyService"):GetSnapshot()
				end)
				
				return if Success and type(Result) == "table" then Result else nil
			end
		}
	end
}