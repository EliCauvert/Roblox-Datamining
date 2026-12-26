-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return require(script:FindFirstAncestor("SocialContextToasts").Parent.Rodux).makeActionCreator(script.Name, function(IsConfirmationModalOpen, CloseCallback)
	return {
		isConfirmationModalOpen = IsConfirmationModalOpen,
		closeCallback = CloseCallback
	}
end)