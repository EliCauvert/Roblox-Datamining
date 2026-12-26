-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return {
	getDisplayName = function(p1)
		local TitleForViewer = p1.titleForViewer
		
		return if TitleForViewer and TitleForViewer ~= "" then TitleForViewer else p1.title or ""
	end
}