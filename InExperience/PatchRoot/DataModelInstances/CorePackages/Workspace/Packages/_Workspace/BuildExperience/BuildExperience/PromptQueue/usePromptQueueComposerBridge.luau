local BuildExperience = script:FindFirstAncestor("BuildExperience")
local ReactModule = require(BuildExperience.Parent.React)
local ChatTypesModule = require(BuildExperience.Chat.chatTypes)
local PastedTextAttachmentModule = require(BuildExperience.Chat.pastedTextAttachment)
local FFlagBuildChatAttachTextFilesModule = require(BuildExperience.Flags.FFlagBuildChatAttachTextFiles)
local FFlagBuildChatPasteAsAttachmentModule = require(BuildExperience.Flags.FFlagBuildChatPasteAsAttachment)
local _ = require(script.Parent.PromptQueueSenderTypes)
local _ = require(script.Parent.PromptQueueTypes)

local function _(Text: string): string
	return (string.gsub(Text, "^%s*(.-)%s*$", "%1"))
end

return function(p1)
	-- upvalues: ReactModule (copy), FFlagBuildChatAttachTextFilesModule (copy), ChatTypesModule (copy), FFlagBuildChatPasteAsAttachmentModule (copy), PastedTextAttachmentModule (copy)
	local SetComposerTextFunction = p1.setComposerText
	local IsNotReplacedMatch = (if p1.hasComposerText == nil then string.gsub(p1.composerText:getValue(), "^%s*(.-)%s*$", "%1") ~= "" else p1.hasComposerText) or (#p1.composerImages > 0 or #p1.composerResourceAttachments > 0)
	local UseRefResult = ReactModule.useRef(p1.composerImages)
	UseRefResult.current = p1.composerImages
	
	return {
		isComposerFilled = IsNotReplacedMatch,
		readPrompt = ReactModule.useCallback(function(Text)
			-- upvalues: p1 (copy), FFlagBuildChatAttachTextFilesModule (upval), ChatTypesModule (upval), FFlagBuildChatPasteAsAttachmentModule (upval), PastedTextAttachmentModule (upval)
			local Images = {}
			
			for _, composerImage in p1.composerImages do
				if composerImage.uri == nil or composerImage.uploadStatus == "uploading" or composerImage.uploadStatus == "failed" then
					return nil
				end
				table.insert(Images, {
					uri = composerImage.uri,
					capture = composerImage.capture,
					previewContent = composerImage.previewContent,
					aspectRatio = composerImage.aspectRatio
				})
			end
			local Copy = table.clone(p1.composerResourceAttachments)
			
			if FFlagBuildChatAttachTextFilesModule and ChatTypesModule.hasPendingResourceAttachment(p1.composerResourceAttachments) then
				return nil
			else
				local HasEmbeddedResourceAttachment = if FFlagBuildChatAttachTextFilesModule then ChatTypesModule.hasEmbeddedResourceAttachment(p1.composerResourceAttachments) else FFlagBuildChatPasteAsAttachmentModule and PastedTextAttachmentModule.hasPastedText(p1.composerResourceAttachments)
				
				return if Text == "" and #Images == 0 and not HasEmbeddedResourceAttachment then nil else { text = Text, images = Images, resourceAttachments = Copy }
			end
		end, { p1.composerImages, p1.composerResourceAttachments }),
		clearComposer = ReactModule.useCallback(function()
			-- upvalues: p1 (copy)
			p1.setComposerText("")
			
			if p1.setComposerImages ~= nil then
				p1.setComposerImages({})
			end
			if p1.clearComposerResourceAttachments ~= nil then
				p1.clearComposerResourceAttachments()
			end
		end, {
			p1.setComposerText,
			p1.setComposerImages,
			p1.clearComposerResourceAttachments
		}),
		putBackInComposer = ReactModule.useCallback(function(List)
			-- upvalues: p1 (copy), SetComposerTextFunction (copy), UseRefResult (copy)
			local List1 = {}
			local List2 = {}
			local List3 = {}
			
			for _, value in List do
				if string.match(value.text, "^%s*$") == nil then
					table.insert(List1, value.text)
				end
				if value.images ~= nil then
					for _, image in value.images do
						table.insert(List2, {
							uploadStatus = "uploaded",
							capture = image.capture,
							uri = image.uri
						})
					end
				end
				if value.resourceAttachments ~= nil then
					for _, resourceAttachment in value.resourceAttachments do
						table.insert(List3, resourceAttachment)
					end
				end
			end
			if #List1 > 0 then
				local Value: string = p1.composerText:getValue()
				local Joined = table.concat(List1, "\n")
				SetComposerTextFunction(if string.gsub(Value, "^%s*(.-)%s*$", "%1") == "" then Joined else `{Joined}\n\n{Value}`)
			end
			if #List2 > 0 and p1.setComposerImages ~= nil then
				local Current = {}
				table.move(List2, 1, #List2, 1, Current)
				
				for _, value1 in UseRefResult.current do
					table.insert(Current, value1)
				end
				UseRefResult.current = Current
				p1.setComposerImages(Current)
			end
			local AddComposerResourceAttachmentFunction: (any) -> () = p1.addComposerResourceAttachment
			
			if AddComposerResourceAttachmentFunction ~= nil then
				for _, value2 in List3 do
					local Uri = if value2.type == "resource_link" then value2.uri elseif value2.resource == nil then nil else value2.resource.uri
					local FindComposerResourceAttachmentIndexByUriFunction = p1.findComposerResourceAttachmentIndexByUri
					
					if Uri == nil or FindComposerResourceAttachmentIndexByUriFunction == nil or FindComposerResourceAttachmentIndexByUriFunction(Uri) == nil then
						AddComposerResourceAttachmentFunction(value2)
					end
				end
			end
		end, {
			p1.composerText, p1.composerImages, p1.setComposerImages,
			p1.addComposerResourceAttachment, p1.findComposerResourceAttachmentIndexByUri,
			SetComposerTextFunction
		}),
		focusComposer = ReactModule.useCallback(function()
			-- upvalues: p1 (copy)
			local Current = p1.textBoxRef.current
			
			if Current ~= nil then
				task.defer(function()
					-- upvalues: Current (copy)
					Current.focus()
				end)
			end
		end, { p1.textBoxRef })
	}
end