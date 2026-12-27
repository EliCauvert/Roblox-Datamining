return function(p1): boolean
	if p1 == nil then
		return false
	end
	local Success, Result = pcall(function()
		-- upvalues: p1 (copy)
		return p1.CaptureType
	end)
	
	if Success and Result == Enum.CaptureType.Video then
		local Success1, Result1 = pcall(function()
			-- upvalues: p1 (copy)
			return p1:GetDmrInfo()
		end)
		
		return Success1 and (typeof(Result1) == "table" and Result1.Status == "Ready")
	else
		return false
	end
end