return table.freeze({
	enabledById = function(p1)
		return table.freeze({
			home = p1.home,
			moments = p1.moments,
			avatar = p1.avatar,
			build = p1.build,
			chat = p1.chat,
			avatarLast = p1.avatarLast,
			avatarApart = p1.avatarApart
		})
	end
})