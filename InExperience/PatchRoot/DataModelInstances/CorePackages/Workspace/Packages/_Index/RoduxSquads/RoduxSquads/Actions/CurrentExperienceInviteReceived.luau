-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return require(script:FindFirstAncestor("RoduxSquads").Parent.Rodux).makeActionCreator(script.Name, function(ExperienceInviteId, MembershipEntityId, NotificationId, IsInviter)
	return {
		payload = {
			experienceInviteId = ExperienceInviteId,
			membershipEntityId = MembershipEntityId,
			notificationId = NotificationId,
			isInviter = IsInviter
		}
	}
end)