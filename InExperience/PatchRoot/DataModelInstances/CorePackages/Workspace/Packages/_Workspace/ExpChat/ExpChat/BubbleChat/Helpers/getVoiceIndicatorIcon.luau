-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

return function(Callback, p1, Scale: number, p2)
	if not Callback then
		return ""
	elseif p1 == "Muted" or p1 == "LOCAL_MUTED" then
		return Callback("Muted", p2)
	elseif p1 == "Connecting" then
		return Callback("Connecting", p2)
	elseif p1 == "Inactive" then
		return Callback("Unmuted0", p2)
	elseif p1 == "Talking" then
		return Callback("Unmuted" .. tostring(math.floor(0.5 + 5 * Scale) * 20), p2)
	else
		return Callback("Error", p2)
	end
end