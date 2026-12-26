-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

return function(p1, p2, UserId)
	local TextSource = p1.TextSource
	
	if not TextSource then
		return false
	elseif UserId and TextSource.UserId == UserId then
		return false
	else
		local Lowered = string.lower(TextSource.Username or "")
		local Lowered1 = string.lower(TextSource.DisplayName or "")
		
		return if Lowered == "" then if Lowered1 == "" then p2.isUserIdMuted(TextSource.UserId) else p2.isDisplayNameMuted(Lowered1) or p2.isUserIdMuted(TextSource.UserId) else p2.isUsernameMuted(Lowered) or (if Lowered1 == "" then p2.isUserIdMuted(TextSource.UserId) else p2.isDisplayNameMuted(Lowered1) or p2.isUserIdMuted(TextSource.UserId))
	end
end