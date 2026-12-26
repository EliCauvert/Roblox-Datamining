-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.4ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local ChatActionsModule = require(BuildExperience.Components.Chat.ChatActions)
local FFlagBuildExperiencePromptQueueModule = require(BuildExperience.Flags.FFlagBuildExperiencePromptQueue)
local AnswerFormContainerModule = require(BuildExperience.Components.AnswerForm.AnswerFormContainer)
local _ = require(BuildExperience.Components.Chat.ChatComposer)
local ChatTypesModule = require(BuildExperience.Chat.chatTypes)
local LibraryTypesModule = require(BuildExperience.Components.Library.LibraryTypes)
local ModelViewportModule = require(BuildExperience.Components.Library.ModelViewport)
local LibraryAudioPlayerContainerModule = require(BuildExperience.Components.Library.LibraryAudioPlayer.LibraryAudioPlayerContainer)
local UseHardwareInsetsModule = require(BuildExperience.Components.ChatSheet.useHardwareInsets)
local FFlagBuildExperienceLibrary = require(Parent.SharedFlags).FFlagBuildExperienceLibrary
local FFlagBuildLibraryAttachPhotosAndFilesModule = require(BuildExperience.Flags.FFlagBuildLibraryAttachPhotosAndFiles)
local Image = FoundationModule.Image
local Skeleton = FoundationModule.Skeleton
local ScrollView = FoundationModule.ScrollView
local Text = FoundationModule.Text
local View = FoundationModule.View
local Radius = FoundationModule.Enums.Radius

local function isRemovableOnDetail(p1): boolean
	-- upvalues: LibraryTypesModule (copy), ChatTypesModule (copy)
	return not LibraryTypesModule.isResourceUri(ChatTypesModule.getResourceAttachmentUri(p1))
end

return function(p1)
	-- upvalues: UseHardwareInsetsModule (copy), FoundationModule (copy), ReactModule (copy), FFlagBuildExperienceLibrary (copy), FFlagBuildLibraryAttachPhotosAndFilesModule (copy), isRemovableOnDetail (copy), FFlagBuildExperiencePromptQueueModule (copy), View (copy), ModelViewportModule (copy), Text (copy), Image (copy), ScrollView (copy), LibraryAudioPlayerContainerModule (copy), Skeleton (copy), Radius (copy), AnswerFormContainerModule (copy), ChatActionsModule (copy)
	local Bottom: number = UseHardwareInsetsModule().bottom
	local UseScaledValueResult = FoundationModule.Hooks.useScaledValue(400)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(0)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseResult = ReactModule.useCallback(function(Frame)
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(Frame.AbsoluteSize.Y < 400)
	end, {})
	local UseRefResult = ReactModule.useRef(nil)
	local Copy = if p1.chatActions == nil then nil else table.clone(p1.chatActions)
	
	if Copy ~= nil then
		Copy.textBoxRef = UseRefResult
		Copy.allowsTypingWhileResponding = true
		
		if FFlagBuildExperienceLibrary then
			if FFlagBuildLibraryAttachPhotosAndFilesModule then
				Copy.isResourceAttachmentRemovable = isRemovableOnDetail
			else
				Copy.onRemoveResourceAttachment = nil
			end
		end
		local OnSendFunction = Copy.onSend
		
		function Copy.onSend()
			-- upvalues: OnSendFunction (copy), Copy (copy), FFlagBuildExperiencePromptQueueModule (upval), UseRefResult (copy)
			local OnSendResult = OnSendFunction()
			local PromptQueue = Copy.promptQueue
			local WasLastSendQueuedResult = FFlagBuildExperiencePromptQueueModule and (PromptQueue ~= nil and (PromptQueue.wasLastSendQueued ~= nil and PromptQueue.wasLastSendQueued()))
			
			if OnSendResult and not WasLastSendQueuedResult and UseRefResult.current ~= nil then
				UseRefResult.current.releaseFocus()
			end
			return OnSendResult
		end
	end
	local HasAnswerForm: boolean = p1.isActive ~= false and (Copy ~= nil and Copy.answerForm ~= nil)
	local LiveModel = p1.liveModel
	local ModelName = if LiveModel == nil then p1.modelName or "" else LiveModel.displayName
	local Element = if p1.status == "Ready" and LiveModel ~= nil then ReactModule.createElement(View, {
		tag = "col size-full clip",
		testId = "Library.Preview.ModelRegion"
	}, {
		Viewport = ReactModule.createElement(View, {
			LayoutOrder = 1,
			tag = "fill size-full-0 clip",
			testId = "Library.Preview.ViewportRegion"
		}, {
			Model = ReactModule.createElement(ModelViewportModule, {
				backgroundTransparency = 1,
				cameraDistanceScale = 1.25,
				testId = "Library.Preview.Model",
				model = LiveModel.model,
				size = UDim2.fromScale(1, 1),
				isInteractive = p1.isActive ~= false,
				unavailableText = p1.unavailableText
			})
		})
	}) elseif p1.status == "Ready" and p1.image ~= nil then if p1.imageLoadFailed then ReactModule.createElement(Text, {
		tag = "size-full-0 auto-y padding-large text-body-medium text-align-x-center content-default",
		Text = p1.unavailableText
	}) else ReactModule.createElement(Image, {
		tag = "size-full",
		testId = "Library.Preview.Image",
		Image = p1.image,
		onLoaded = p1.onImageLoaded,
		ScaleType = Enum.ScaleType.Fit
	}) elseif p1.status == "Ready" and p1.soundId ~= nil then ReactModule.createElement(ScrollView, {
		tag = "size-full clip",
		testId = "Library.Preview.Sound",
		scroll = {
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			CanvasSize = UDim2.fromOffset(0, 0),
			ScrollingDirection = Enum.ScrollingDirection.Y
		},
		onAbsoluteSizeChanged = UseResult
	}, {
		Content = ReactModule.createElement(View, {
			tag = "col align-x-center align-y-center size-full auto-y padding-x-large padding-y-medium"
		}, {
			[p1.soundId] = ReactModule.createElement(LibraryAudioPlayerContainerModule, {
				soundId = p1.soundId,
				unavailableText = p1.unavailableText,
				soundLabel = p1.soundLabel,
				title = ModelName,
				isActive = p1.isActive,
				isCompact = UseStateResult
			})
		})
	}) elseif p1.status == "Failed" then ReactModule.createElement(Text, {
		tag = "size-full-0 auto-y padding-large text-body-medium text-align-x-center content-default",
		Text = p1.unavailableText
	}) else ReactModule.createElement(View, {
		tag = "col align-x-center gap-large size-full-0 auto-y padding-y-xlarge",
		testId = "Library.Preview.Skeleton"
	}, {
		Preview = ReactModule.createElement(Skeleton, {
			Size = UDim2.fromOffset(320, 320),
			radius = Radius.Medium
		})
	})
	
	return (ReactModule.createElement(View, {
		tag = "col size-full",
		testId = "Library.Preview",
		onAbsolutePositionChanged = p1.onPageMetricsChanged,
		onAbsoluteSizeChanged = p1.onPageMetricsChanged,
		padding = {
			bottom = UDim.new(0, (math.max(p1.keyboardOverlap or 0, Bottom)))
		}
	}, {
		Content = ReactModule.createElement(View, { LayoutOrder = 1, tag = "fill size-full-0" }, { Body = Element }),
		Description = if p1.description == nil or p1.status ~= "Ready" then nil else ReactModule.createElement(View, {
			LayoutOrder = 2,
			tag = "col size-full-0 auto-y padding-x-xlarge padding-bottom-xlarge padding-top-medium"
		}, {
			Text = ReactModule.createElement(Text, {
				tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-muted",
				testId = "Library.Preview.Description",
				Text = p1.description
			})
		}),
		AnswerForm = if HasAnswerForm then ReactModule.createElement(ScrollView, {
			LayoutOrder = 3,
			tag = "shrink size-full-0 padding-x-medium",
			testId = "Library.Preview.AnswerFormScroll",
			Size = UseBindingResult:map(function(A: number): UDim2
				-- upvalues: UseScaledValueResult (copy)
				return UDim2.new(1, 0, 0, (math.min(A, UseScaledValueResult)))
			end),
			onAbsoluteCanvasSizeChanged = function(ScrollFrame)
				-- upvalues: UseBindingResult2 (copy)
				UseBindingResult2(ScrollFrame.AbsoluteCanvasSize.Y)
			end,
			scroll = {
				AutomaticCanvasSize = Enum.AutomaticSize.Y,
				CanvasSize = UDim2.new(),
				ScrollingDirection = Enum.ScrollingDirection.Y
			}
		}, ReactModule.createElement(AnswerFormContainerModule, {
			state = Copy.answerForm,
			actions = Copy.localToolActions,
			onSubmitText = Copy.onSubmitAnswerText,
			onStop = Copy.onStop,
			errorText = Copy.composerErrorText,
			isReadOnly = Copy.isReadOnly
		})) else nil,
		Composer = if Copy == nil or p1.isActive == false or HasAnswerForm then nil else ReactModule.createElement(View, {
			LayoutOrder = 3,
			tag = "col size-full-0 auto-y padding-x-medium padding-bottom-medium",
			testId = "Library.Preview.Composer"
		}, {
			Actions = ReactModule.createElement(ChatActionsModule, Copy)
		})
	}))
end