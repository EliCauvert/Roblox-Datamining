-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(RaycastResult): boolean
	local CapturesPage = RaycastResult.Instance.CapturesPage
	
	if not CapturesPage then
		return false
	end
	if RaycastResult:GetVisibility() then
		RaycastResult:SwitchToPage(CapturesPage, true)
	else
		RaycastResult:SetVisibility(true, false, CapturesPage)
	end
	return true
end