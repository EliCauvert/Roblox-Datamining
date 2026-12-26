-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(p1)
	if typeof(p1) == "table" and p1.assetId ~= nil then
		return Content.fromUri(`rbxthumb://type=Asset&id={p1.assetId}&w=420&h=420`)
	else
		return Content.fromObject(p1)
	end
end