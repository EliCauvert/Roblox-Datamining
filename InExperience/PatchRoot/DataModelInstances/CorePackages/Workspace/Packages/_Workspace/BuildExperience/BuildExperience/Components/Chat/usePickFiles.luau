-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.7ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local ReactModule = require(BuildExperience.Parent.React)
local GetFilePickerServiceModule = require(BuildExperience.FilePicker.getFilePickerService)
local FFlagBuildChatFilePickerErrorMessagesModule = require(BuildExperience.Flags.FFlagBuildChatFilePickerErrorMessages)
local FFlagBuildChatCapturesMaxImagesMessageModule = require(BuildExperience.Flags.FFlagBuildChatCapturesMaxImagesMessage)
local FFlagBuildChatAttachmentTelemetryModule = require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)

return function(p1)
	-- upvalues: ReactModule (copy), GetFilePickerServiceModule (copy), FFlagBuildChatCapturesMaxImagesMessageModule (copy), FFlagBuildChatFilePickerErrorMessagesModule (copy), FFlagBuildChatAttachmentTelemetryModule (copy)
	local PickerOptions = p1.pickerOptions
	local UseMemoResult = ReactModule.useMemo(GetFilePickerServiceModule, {})
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: UseMemoResult (copy), PickerOptions (copy)
		return UseMemoResult ~= nil and UseMemoResult:IsSupported(PickerOptions)
	end, { UseMemoResult, PickerOptions })
	local UseRefResult = ReactModule.useRef(p1.onAddPickedFiles)
	UseRefResult.current = p1.onAddPickedFiles
	local UseRefResult1 = ReactModule.useRef(false)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult1 (copy)
		return function()
			-- upvalues: UseRefResult1 (upval)
			UseRefResult1.current = true
		end
	end, {})
	local RemainingCount: number = p1.remainingCount
	local IsRemainingCountAbove = RemainingCount > 0
	local v1 = nil
	local Callback = nil
	local UseResult = nil
	
	if not FFlagBuildChatCapturesMaxImagesMessageModule then
		local UseStateResult2
		v1, UseStateResult2 = ReactModule.useState(nil)
		Callback = UseStateResult2
		ReactModule.useEffect(function()
			-- upvalues: IsRemainingCountAbove (copy), UseStateResult2 (copy)
			if IsRemainingCountAbove then
				UseStateResult2(nil)
			end
		end, { IsRemainingCountAbove })
		UseResult = ReactModule.useCallback(function()
			-- upvalues: UseStateResult2 (copy)
			UseStateResult2(nil)
		end, {})
	end
	local PickError = nil
	local Callback1 = nil
	local UseResult1 = nil
	
	if FFlagBuildChatFilePickerErrorMessagesModule then
		local UseStateResult2_1
		PickError, UseStateResult2_1 = ReactModule.useState(nil)
		Callback1 = UseStateResult2_1
		UseResult1 = ReactModule.useCallback(function()
			-- upvalues: UseStateResult2_1 (copy)
			UseStateResult2_1(nil)
		end, {})
	end
	return {
		pick = if UseMemoResult == nil or not UseMemoResult1 or p1.onAddPickedFiles == nil then nil else function()
			-- upvalues: IsRemainingCountAbove (copy), FFlagBuildChatAttachmentTelemetryModule (upval), p1 (copy), FFlagBuildChatCapturesMaxImagesMessageModule (upval), Callback (ref), PickerOptions (copy), RemainingCount (copy), UseMemoResult (copy), UseRefResult (copy), UseRefResult1 (copy), FFlagBuildChatFilePickerErrorMessagesModule (upval), Callback1 (ref)
			if IsRemainingCountAbove then
				local Copy = table.clone(PickerOptions)
				Copy.MaxCount = RemainingCount
				task.spawn(function()
					-- upvalues: UseMemoResult (upval), Copy (copy), UseRefResult (upval), FFlagBuildChatAttachmentTelemetryModule (upval), p1 (upval), UseRefResult1 (upval), FFlagBuildChatFilePickerErrorMessagesModule (upval), Callback1 (upval)
					local PickFilesAsyncResult = UseMemoResult:PickFilesAsync(Copy)
					local CurrentFunction: (any) -> () = UseRefResult.current
					
					if FFlagBuildChatAttachmentTelemetryModule and p1.onPickFinished ~= nil then
						local Current = UseRefResult1.current or CurrentFunction == nil
						p1.onPickFinished({
							status = PickFilesAsyncResult.Status,
							addedCount = if Current then 0 else #PickFilesAsyncResult.Files,
							truncated = PickFilesAsyncResult.Truncated
						})
					end
					if UseRefResult1.current or CurrentFunction == nil then
						for _, File in PickFilesAsyncResult.Files do
							File:Destroy()
						end
					else
						if FFlagBuildChatFilePickerErrorMessagesModule then
							local Truncated = if PickFilesAsyncResult.Status == "Success" or PickFilesAsyncResult.Status == "Cancelled" then if PickFilesAsyncResult.Truncated then "Truncated" else nil else "Failed"
							
							if Truncated ~= nil then
								Callback1(function(p2)
									-- upvalues: Truncated (copy), PickFilesAsyncResult (copy)
									return {
										reason = Truncated,
										count = (if p2 then p2.count else 0) + 1,
										addedCount = if Truncated == "Truncated" then #PickFilesAsyncResult.Files else nil
									}
								end)
							end
						end
						if #PickFilesAsyncResult.Files > 0 then
							CurrentFunction(PickFilesAsyncResult.Files)
						end
					end
				end)
				
				return
			end
			if FFlagBuildChatAttachmentTelemetryModule and p1.onPickFinished ~= nil then
				p1.onPickFinished({ status = "AtLimit", addedCount = 0, truncated = false })
			end
			if FFlagBuildChatCapturesMaxImagesMessageModule then
				p1.onPickAtLimit()
			else
				Callback(function(p2): number
					return (p2 or 0) + 1
				end)
			end
		end,
		maxMessageCount = if FFlagBuildChatCapturesMaxImagesMessageModule then nil elseif IsRemainingCountAbove then nil else v1,
		dismissMaxMessage = UseResult,
		pickError = PickError,
		dismissPickError = UseResult1
	}
end