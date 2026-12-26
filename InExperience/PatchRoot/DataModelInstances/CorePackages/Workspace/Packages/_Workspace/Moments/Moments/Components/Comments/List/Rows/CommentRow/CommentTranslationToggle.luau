-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script:FindFirstAncestor("Moments").Parent
local FoundationModule = require(Parent.Foundation)
local LocalizationModule = require(Parent.Localization)
local ReactModule = require(Parent.React)
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local InputSize = FoundationModule.Enums.InputSize
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local Config = {
	seeTranslation = "Feature.Moments.Action.CommentSeeTranslation",
	seeOriginal = "Feature.Moments.Action.CommentSeeOriginal"
}

local function nonEmpty(SeeOriginal) --[[ Line: 20 | Recovered 2 calls inlined by the compiler ]]
	return if SeeOriginal == nil or SeeOriginal == "" then nil else SeeOriginal
end

return ReactModule.memo(function(Frame)
	-- upvalues: UseLocalizationFunction (copy), Config (copy), ReactModule (copy), FoundationModule (copy), InputSize (copy), ButtonVariant (copy), nonEmpty (copy)
	local UseLocalizationResult = UseLocalizationFunction(Config)
	local NonEmptyResult = nil
	
	if Frame.isShowingTranslation then
		local SeeOriginal = UseLocalizationResult.seeOriginal
		NonEmptyResult = nonEmpty(SeeOriginal) or "See original"
	else
		local SeeTranslation = UseLocalizationResult.seeTranslation
		NonEmptyResult = nonEmpty(SeeTranslation) or "See translation"
	end
	local OnToggleFunction = Frame.onToggle
	local CommentId = Frame.commentId
	
	return ReactModule.createElement(FoundationModule.Button, {
		text = NonEmptyResult,
		size = InputSize.XSmall,
		variant = ButtonVariant.Utility,
		onActivated = ReactModule.useCallback(function()
			-- upvalues: OnToggleFunction (copy), CommentId (copy)
			OnToggleFunction(CommentId)
		end, { OnToggleFunction, CommentId }),
		LayoutOrder = Frame.LayoutOrder,
		testId = `moments-comment-translation-toggle-{CommentId}`
	})
end)