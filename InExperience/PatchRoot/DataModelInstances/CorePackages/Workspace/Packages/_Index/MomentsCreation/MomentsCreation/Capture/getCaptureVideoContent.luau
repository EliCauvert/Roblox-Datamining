-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(p1)
	if typeof(p1) == "table" and p1.assetId ~= nil then
		return Content.fromUri(`rbxassetid://{p1.assetId}`)
	end
	if typeof(p1) ~= "table" then
		local Success, Result = pcall(Content.fromObject, p1)
		
		if Success then
			return Result
		end
	end
	return nil
end