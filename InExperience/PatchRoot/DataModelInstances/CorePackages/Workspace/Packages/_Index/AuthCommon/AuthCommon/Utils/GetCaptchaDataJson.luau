-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local HttpService = game:GetService("HttpService")

return function(p1)
	-- upvalues: HttpService (copy)
	if p1 == nil or p1.errors == nil or not p1.errors[1] or not p1.errors[1].fieldData then
		return "", ""
	end
	local FieldData = p1.errors[1].fieldData
	local Success, Result = pcall(function()
		-- upvalues: HttpService (upval), FieldData (copy)
		return HttpService:JSONDecode(FieldData)
	end)
	
	if not Success then
		return "", FieldData
	end
	local UnifiedCaptchaId = ""
	local DxBlob = ""
	
	if Result.unifiedCaptchaId then
		UnifiedCaptchaId = Result.unifiedCaptchaId
	end
	if Result.dxBlob then
		DxBlob = Result.dxBlob
	end
	return UnifiedCaptchaId, DxBlob
end