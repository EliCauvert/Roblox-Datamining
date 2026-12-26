-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

function getIconSrc(Text, Text1): string
	return "rbxasset://textures/ui/VoiceChat/" .. (Text1 and Text1 .. "/" or "") .. Text .. ".png"
end

return function(p1, p2, p3)
	if p1 == "Unmuted" then
		local ScaledFloored = math.floor(0.5 + 5 * (p3 or math.random())) * 20
		
		return p3 and getIconSrc("Unmuted" .. tostring(ScaledFloored), p2) or getIconSrc("Blank", p2)
	else
		return getIconSrc(p1, p2)
	end
end