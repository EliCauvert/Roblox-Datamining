-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return require(script:FindFirstAncestor("GenericAbuseReporting").Parent.Rodux).makeActionCreator(script.Name, function(p1)
	return {
		context = p1.context,
		place_id = p1.place_id,
		accumulated_time_ms = p1.accumulated_time_ms
	}
end)