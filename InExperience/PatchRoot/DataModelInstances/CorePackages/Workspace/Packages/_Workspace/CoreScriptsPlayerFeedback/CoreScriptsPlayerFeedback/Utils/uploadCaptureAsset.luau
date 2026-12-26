-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local EnableCaptureUploadForSupportTicketEngineFeature = game:GetEngineFeature("EnableCaptureUploadForSupportTicket")
local EnableCheckUploadCaptureStatusForSupportTicketEngineFeature = game:GetEngineFeature("EnableCheckUploadCaptureStatusForSupportTicket")

return function(Capture, p1)
	-- upvalues: EnableCaptureUploadForSupportTicketEngineFeature (copy), EnableCheckUploadCaptureStatusForSupportTicketEngineFeature (copy)
	if not EnableCaptureUploadForSupportTicketEngineFeature or not EnableCheckUploadCaptureStatusForSupportTicketEngineFeature then
		return nil, Enum.UploadCaptureResult.UploadFailed
	end
	local p2 = p1 or game:GetService("CaptureService")
	local Success, Result, Result3 = pcall(function()
		-- upvalues: p2 (copy), Capture (copy)
		return p2:StartUploadCaptureForSupportTicketAsync(Capture)
	end)
	
	if not Success or Result ~= Enum.UploadCaptureResult.Success then
		return nil, if Success and Result ~= nil then Result else Enum.UploadCaptureResult.UploadFailed
	end
	local Result1 = nil
	local Result3_1 = nil
	for _ = 1, 120 do
		task.wait(5)
		local Success1
		Success1, Result1, Result3_1 = pcall(function()
			-- upvalues: p2 (copy), Result3 (copy)
			return p2:CheckUploadCaptureStatusForSupportTicketAsync(Result3)
		end)
		
		if not Success1 then
			return nil, Enum.UploadCaptureResult.UploadFailed
		elseif Result1 ~= Enum.UploadCaptureResult.Success then
			if Result1 ~= Enum.UploadCaptureResult.UploadPending then
				return nil, Result1
			end
		else
			return Result3_1, nil
		end
	end
	return nil, Enum.UploadCaptureResult.UploadFailed
end