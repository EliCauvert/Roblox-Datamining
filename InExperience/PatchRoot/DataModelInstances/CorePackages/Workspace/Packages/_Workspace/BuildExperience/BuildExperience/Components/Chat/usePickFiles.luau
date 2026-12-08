local BuildExperience = script:FindFirstAncestor("BuildExperience")
local ReactModule = require(BuildExperience.Parent.React)
local GetFilePickerServiceModule = require(BuildExperience.FilePicker.getFilePickerService)
local FFlagBuildChatFilePickerErrorMessagesModule = require(BuildExperience.Flags.FFlagBuildChatFilePickerErrorMessages)

return function(p1)
	-- upvalues: ReactModule (copy), GetFilePickerServiceModule (copy), FFlagBuildChatFilePickerErrorMessagesModule (copy)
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
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	ReactModule.useEffect(function()
		-- upvalues: IsRemainingCountAbove (copy), UseStateResult2 (copy)
		if IsRemainingCountAbove then
			UseStateResult2(nil)
		end
	end, { IsRemainingCountAbove })
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(nil)
	end, {})
	local PickError = nil
	local Callback = nil
	local UseResult1 = nil
	
	if FFlagBuildChatFilePickerErrorMessagesModule then
		local UseStateResult2_1
		PickError, UseStateResult2_1 = ReactModule.useState(nil)
		Callback = UseStateResult2_1
		UseResult1 = ReactModule.useCallback(function()
			-- upvalues: UseStateResult2_1 (copy)
			UseStateResult2_1(nil)
		end, {})
	end
	return {
		pick = if UseMemoResult == nil or not UseMemoResult1 or p1.onAddPickedFiles == nil then nil else function()
			-- upvalues: IsRemainingCountAbove (copy), UseStateResult2 (copy), PickerOptions (copy), RemainingCount (copy), UseMemoResult (copy), UseRefResult (copy), UseRefResult1 (copy), FFlagBuildChatFilePickerErrorMessagesModule (upval), Callback (ref)
			if IsRemainingCountAbove then
				local Copy = table.clone(PickerOptions)
				Copy.MaxCount = RemainingCount
				task.spawn(function()
					-- upvalues: UseMemoResult (upval), Copy (copy), UseRefResult (upval), UseRefResult1 (upval), FFlagBuildChatFilePickerErrorMessagesModule (upval), Callback (upval)
					local PickFilesAsyncResult = UseMemoResult:PickFilesAsync(Copy)
					local CurrentFunction: (any) -> () = UseRefResult.current
					
					if UseRefResult1.current or CurrentFunction == nil then
						for _, file in PickFilesAsyncResult.Files do
							file:Destroy()
						end
						return
					else
						if FFlagBuildChatFilePickerErrorMessagesModule then
							local Truncated = if PickFilesAsyncResult.Status == "Success" or PickFilesAsyncResult.Status == "Cancelled" then if PickFilesAsyncResult.Truncated then "Truncated" else nil else "Failed"
							
							if Truncated ~= nil then
								Callback(function(p2)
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
			else
				UseStateResult2(function(p2): number
					return (p2 or 0) + 1
				end)
			end
		end,
		maxMessageCount = if IsRemainingCountAbove then nil else UseStateResult,
		dismissMaxMessage = UseResult,
		pickError = PickError,
		dismissPickError = UseResult1
	}
end