-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return {
	shouldShowSystemScrim = function(p1, p2, p3)
		return p1 or (p2 or p3)
	end,
	getScrimTapAction = function(p1, p2, p3): string
		return if p1 then "Resume" elseif p2 then "CloseSideSheet" elseif p3 then "CloseStandaloneChat" else "Ignore"
	end
}