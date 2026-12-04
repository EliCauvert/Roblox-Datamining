local AssetService = game:GetService("AssetService")

return function(p1)
	-- upvalues: AssetService (copy)
	local Success, Result = pcall(function()
		-- upvalues: AssetService (upval), p1 (copy)
		return AssetService:ReadImageContentAsync(p1)
	end)
	
	return if Success then Result else nil
end