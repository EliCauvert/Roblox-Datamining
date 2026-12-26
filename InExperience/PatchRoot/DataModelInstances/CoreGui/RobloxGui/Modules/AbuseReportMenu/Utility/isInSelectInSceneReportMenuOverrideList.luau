-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Players = game:GetService("Players")
game:DefineFastString("SelectInSceneReportMenuOverrideUserIds", "")

function isInSelectInSceneReportMenuOverrideList(): boolean
	-- upvalues: Players (copy)
	local LocalPlayer = Players.LocalPlayer
	while not LocalPlayer do
		Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
		LocalPlayer = Players.LocalPlayer
	end
	for i in game:GetFastString("SelectInSceneReportMenuOverrideUserIds"):gmatch("%d+") do
		if LocalPlayer and tonumber(i) == LocalPlayer.UserId then
			return true
		end
	end
	return false
end

return isInSelectInSceneReportMenuOverrideList