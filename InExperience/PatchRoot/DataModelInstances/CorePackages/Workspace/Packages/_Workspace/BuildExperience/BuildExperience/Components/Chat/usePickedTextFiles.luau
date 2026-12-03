local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local ReactModule = require(Parent.React)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local _ = require(BuildExperience.Chat.chatTypes)
local PickedTextFileAttachmentModule = require(BuildExperience.Chat.pickedTextFileAttachment)
local GetRemainingResourceAttachmentsModule = require(BuildExperience.Chat.getRemainingResourceAttachments)
local GetFilePickerServiceModule = require(BuildExperience.FilePicker.getFilePickerService)
local IsUnknownMimeTypeModule = require(BuildExperience.FilePicker.isUnknownMimeType)
local ReadTextFileAsyncModule = require(BuildExperience.FilePicker.readTextFileAsync)
local FIntBuildChatTextAttachmentMaxUtf16CodeUnitsModule = require(BuildExperience.Flags.FIntBuildChatTextAttachmentMaxUtf16CodeUnits)
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local UseLocalizedFileSizeModule = require(BuildExperience.utils.useLocalizedFileSize)
local Extensions = { "txt", "md" }
local MimeTypes = { "text/plain", "text/markdown" }
local config = {
	NotText = "NotSupported",
	Empty = "NotSupported",
	TooLarge = "TooLarge"
}
local config1 = {
	NotSupported = LocalizationStringsModule.CHAT_ATTACHMENT_FILE_TYPES_NOT_SUPPORTED,
	TooLarge = LocalizationStringsModule.CHAT_ATTACHMENT_FILES_EXCEED_SIZE_LIMIT,
	LoadFailed = LocalizationStringsModule.CHAT_ATTACHMENTS_LOAD_FAILED
}

local function _(MaxCount)
	-- upvalues: Extensions (copy), MimeTypes (copy)
	return {
		Source = "Files",
		Extensions = Extensions,
		MimeTypes = MimeTypes,
		MaxCount = MaxCount
	}
end

return function(p1)
	-- upvalues: ReactModule (copy), GetFilePickerServiceModule (copy), Extensions (copy), MimeTypes (copy), ReadTextFileAsyncModule (copy), config (copy), IsUnknownMimeTypeModule (copy), PickedTextFileAttachmentModule (copy), GetRemainingResourceAttachmentsModule (copy), UseLocalizedFileSizeModule (copy), FIntBuildChatTextAttachmentMaxUtf16CodeUnitsModule (copy), UseLocalizationFunction (copy), config1 (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState({})
	local UseMemoResult = ReactModule.useMemo(GetFilePickerServiceModule, {})
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: UseMemoResult (copy), Extensions (upval), MimeTypes (upval)
		return UseMemoResult ~= nil and UseMemoResult:IsSupported({
			Source = "Files",
			MaxCount = nil,
			Extensions = Extensions,
			MimeTypes = MimeTypes
		})
	end, { UseMemoResult })
	local UseRefResult = ReactModule.useRef(p1.onAddResourceAttachment)
	UseRefResult.current = p1.onAddResourceAttachment
	local UseRefResult1 = ReactModule.useRef({})
	local UseRefResult2 = ReactModule.useRef(0)
	local UseRefResult3 = ReactModule.useRef(false)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult3 (copy), UseRefResult1 (copy)
		return function()
			-- upvalues: UseRefResult3 (upval), UseRefResult1 (upval)
			UseRefResult3.current = true
			
			for _, value in UseRefResult1.current do
				value:Destroy()
			end
			table.clear(UseRefResult1.current)
		end
	end, {})
	
	local function _(Id, p2)
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(function(List)
			-- upvalues: Id (copy), p2 (copy)
			local List1 = {}
			
			for _, value in List do
				if value.id ~= Id then
					table.insert(List1, value)
				elseif p2 ~= nil then
					table.insert(List1, { status = "Error", id = Id, name = value.name, error = p2 })
				end
			end
			return List1
		end)
	end
	
	local function loadFile(Id, CurrentEntry)
		-- upvalues: ReadTextFileAsyncModule (upval), UseRefResult1 (copy), UseRefResult (copy), config (upval), UseStateResult2 (copy), IsUnknownMimeTypeModule (upval), PickedTextFileAttachmentModule (upval)
		local TextFileAsyncModule = ReadTextFileAsyncModule(CurrentEntry)
		
		if UseRefResult1.current[Id] ~= CurrentEntry then return end
		UseRefResult1.current[Id] = nil
		local Name = CurrentEntry:GetName()
		local MimeType = CurrentEntry:GetMimeType()
		CurrentEntry:Destroy()
		local CurrentFunction: (any) -> () = UseRefResult.current
		
		if TextFileAsyncModule.status ~= "Success" then
			local Entry = config[TextFileAsyncModule.status] or "LoadFailed"
			UseStateResult2(function(List)
				-- upvalues: Id (copy), Entry (copy)
				local List1 = {}
				
				for _, value in List do
					if value.id ~= Id then
						table.insert(List1, value)
					elseif Entry ~= nil then
						table.insert(List1, {
							status = "Error",
							id = Id,
							name = value.name,
							error = Entry
						})
					end
				end
				return List1
			end)
			
			return
		end
		if CurrentFunction == nil then
			local v1 = "LoadFailed"
			UseStateResult2(function(List)
				-- upvalues: Id (copy), v1 (copy)
				local List1 = {}
				
				for _, value in List do
					if value.id ~= Id then
						table.insert(List1, value)
					elseif v1 ~= nil then
						table.insert(List1, {
							status = "Error",
							id = Id,
							name = value.name,
							error = v1
						})
					end
				end
				return List1
			end)
			
			return
		else
			CurrentFunction(PickedTextFileAttachmentModule.create(Name, TextFileAsyncModule.text, if IsUnknownMimeTypeModule(MimeType) then "text/plain" else MimeType))
			local v2 = nil
			UseStateResult2(function(List)
				-- upvalues: Id (copy), v2 (copy)
				local List1 = {}
				
				for _, value in List do
					if value.id ~= Id then
						table.insert(List1, value)
					elseif v2 ~= nil then
						table.insert(List1, {
							status = "Error",
							id = Id,
							name = value.name,
							error = v2
						})
					end
				end
				return List1
			end)
		end
	end
	
	local RemainingResourceAttachmentsModule: number = GetRemainingResourceAttachmentsModule(p1.resourceAttachments, #UseStateResult)
	local IsRemainingResourceAttachmentsModuleAbove = RemainingResourceAttachmentsModule > 0
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(nil)
	ReactModule.useEffect(function()
		-- upvalues: IsRemainingResourceAttachmentsModuleAbove (copy), UseStateResult2_1 (copy)
		if IsRemainingResourceAttachmentsModuleAbove then
			UseStateResult2_1(nil)
		end
	end, { IsRemainingResourceAttachmentsModuleAbove })
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2_1 (copy)
		UseStateResult2_1(nil)
	end, {})
	local PickFiles = if UseMemoResult == nil or not UseMemoResult1 or p1.onAddResourceAttachment == nil then nil else function()
		-- upvalues: IsRemainingResourceAttachmentsModuleAbove (copy), UseStateResult2_1 (copy), UseMemoResult (copy), RemainingResourceAttachmentsModule (copy), Extensions (upval), MimeTypes (upval), UseRefResult3 (copy), UseRefResult2 (copy), UseRefResult1 (copy), UseStateResult2 (copy), loadFile (copy)
		if IsRemainingResourceAttachmentsModuleAbove then
			task.spawn(function()
				-- upvalues: UseMemoResult (upval), RemainingResourceAttachmentsModule (upval), Extensions (upval), MimeTypes (upval), UseRefResult3 (upval), UseRefResult2 (upval), UseRefResult1 (upval), UseStateResult2 (upval), loadFile (upval)
				local PickFilesAsyncResult = UseMemoResult:PickFilesAsync({
					Source = "Files",
					Extensions = Extensions,
					MimeTypes = MimeTypes,
					MaxCount = RemainingResourceAttachmentsModule
				})
				
				if UseRefResult3.current then
					for _, file in PickFilesAsyncResult.Files do
						file:Destroy()
					end
					return
				else
					local List = {}
					
					for _, file1 in PickFilesAsyncResult.Files do
						UseRefResult2.current += 1
						UseRefResult1.current[UseRefResult2.current] = file1
						table.insert(List, {
							status = "Loading",
							id = UseRefResult2.current,
							name = file1:GetName()
						})
					end
					if #List == 0 then return end
					UseStateResult2(function(Tbl)
						-- upvalues: List (copy)
						return table.move(List, 1, #List, #Tbl + 1, table.clone(Tbl))
					end)
					
					for _, value in List do
						task.spawn(loadFile, value.id, UseRefResult1.current[value.id])
					end
				end
			end)
			
			return
		else
			UseStateResult2_1(function(p3): number
				return (p3 or 0) + 1
			end)
		end
	end
	local UseResult1 = ReactModule.useCallback(function(Id)
		-- upvalues: UseRefResult1 (copy), UseStateResult2 (copy)
		local CurrentEntry = UseRefResult1.current[Id]
		
		if CurrentEntry ~= nil then
			UseRefResult1.current[Id] = nil
			CurrentEntry:Destroy()
		end
		UseStateResult2(function(List)
			-- upvalues: Id (copy)
			local List1 = {}
			
			for _, value in List do
				if value.id ~= Id then
					table.insert(List1, value)
				end
			end
			return List1
		end)
	end, {})
	local Error = nil
	
	for _, value in UseStateResult do
		if value.status == "Error" then
			Error = value.error
		end
	end
	local UseLocalizedFileSizeModuleResult = UseLocalizedFileSizeModule(FIntBuildChatTextAttachmentMaxUtf16CodeUnitsModule)
	
	return {
		pendingAttachments = UseStateResult,
		pickFiles = PickFiles,
		removePendingAttachment = UseResult1,
		maxFilesMessageCount = if IsRemainingResourceAttachmentsModuleAbove then nil else UseStateResult1,
		dismissMaxFilesMessage = UseResult,
		errorText = UseLocalizationFunction({
			errorText = if Error == nil then nil else { config1[Error], size = UseLocalizedFileSizeModuleResult }
		}).errorText
	}
end