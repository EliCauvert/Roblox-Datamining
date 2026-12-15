local Players = game:GetService("Players")

return function()
	-- upvalues: Players (copy)
	local LocalPlayer = Players.LocalPlayer
	
	return LocalPlayer ~= nil and LocalPlayer:GetUnder13()
end