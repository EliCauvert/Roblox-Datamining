return function(): boolean
	local LocalPlayer = game:GetService("Players").LocalPlayer
	
	if LocalPlayer == nil then
		return false
	else
		local Success, Result = pcall(function()
			-- upvalues: LocalPlayer (copy)
			return LocalPlayer:GetUnder13()
		end)
		
		return Success and Result == true
	end
end