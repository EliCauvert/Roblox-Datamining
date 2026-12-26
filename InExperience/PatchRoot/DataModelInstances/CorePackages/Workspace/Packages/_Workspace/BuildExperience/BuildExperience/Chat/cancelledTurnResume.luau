-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return {
	isCancelConfirmed = function(p1, p2)
		if p1.startSequenceId == nil then
			local LatestDoneTurnStartSequenceId = p2.latestDoneTurnStartSequenceId
			
			return LatestDoneTurnStartSequenceId ~= nil and (p1.baselineSequenceId or -1) < LatestDoneTurnStartSequenceId
		else
			return p2.cancelledTurnEnded
		end
	end
}