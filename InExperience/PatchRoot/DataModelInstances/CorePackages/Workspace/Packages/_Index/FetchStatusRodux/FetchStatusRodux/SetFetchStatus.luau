-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return require(script:FindFirstAncestor("FetchStatusRodux").Parent.Rodux).makeActionCreator(script.Name, function(FetchNamespace, FetchKey, FetchStatus)
	return {
		fetchNamespace = FetchNamespace,
		fetchKey = FetchKey,
		fetchStatus = FetchStatus
	}
end)