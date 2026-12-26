-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.4ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local FFlagBuildCheckGamePermissionsModule = require(BuildExperience.Flags.FFlagBuildCheckGamePermissions)
local FFlagBuildExperienceSuggestedContentRatingModule = require(BuildExperience.Flags.FFlagBuildExperienceSuggestedContentRating)
local SuggestedContentRatingCardContainerModule = if FFlagBuildExperienceSuggestedContentRatingModule then require(BuildExperience.Components.SuggestedContentRatingCard.SuggestedContentRatingCardContainer) else nil
local BuildMaturityBannerModule = require(BuildExperience.Components.GameConfigurations.BuildMaturityBanner.BuildMaturityBanner)
local GameConfigurationListModule = require(BuildExperience.Components.GameConfigurations.GameConfigurationList.GameConfigurationList)
local View = FoundationModule.View
local IconName = FoundationModule.Enums.IconName

return function(p1)
	-- upvalues: UseLocalizationFunction (copy), FFlagBuildExperienceSuggestedContentRatingModule (copy), LocalizationStringsModule (copy), FFlagBuildCheckGamePermissionsModule (copy), IconName (copy), ReactModule (copy), View (copy), GameConfigurationListModule (copy), SuggestedContentRatingCardContainerModule (copy), BuildMaturityBannerModule (copy)
	local TestId = p1.testId or "game-configuration-content"
	local UseLocalizationResult = UseLocalizationFunction({
		contentBody = if FFlagBuildExperienceSuggestedContentRatingModule then LocalizationStringsModule.PUBLISH_SUGGESTED_RATING_CONTENT_BODY else LocalizationStringsModule.PUBLISH_CONTENT_BODY,
		contentMaturity = LocalizationStringsModule.PUBLISH_CONTENT_MATURITY,
		contentTitle = LocalizationStringsModule.PUBLISH_CONTENT_TITLE,
		gameDetails = LocalizationStringsModule.GAME_CONFIGURATION_GAME_DETAILS,
		gameDetailsBody = LocalizationStringsModule.GAME_CONFIGURATION_GAME_DETAILS_BODY,
		iconAndThumbnails = LocalizationStringsModule.GAME_CONFIGURATION_ICON_AND_THUMBNAILS,
		titleAndDescription = LocalizationStringsModule.GAME_CONFIGURATION_TITLE_AND_DESCRIPTION,
		versionInformationBody = LocalizationStringsModule.PUBLISH_VERSION_INFORMATION_BODY,
		versionInformationTitle = LocalizationStringsModule.PUBLISH_VERSION_INFORMATION_TITLE,
		versionHistory = LocalizationStringsModule.VERSION_HISTORY_TITLE,
		versionTitleDescription = LocalizationStringsModule.PUBLISH_VERSION_TITLE_DESCRIPTION
	})
	local ContentBody = UseLocalizationResult.contentBody
	local ContentMaturity = UseLocalizationResult.contentMaturity
	local ContentTitle = UseLocalizationResult.contentTitle
	local GameDetails = UseLocalizationResult.gameDetails
	local GameDetailsBody = UseLocalizationResult.gameDetailsBody
	local IconAndThumbnails = UseLocalizationResult.iconAndThumbnails
	local TitleAndDescription = UseLocalizationResult.titleAndDescription
	local VersionInformationBody = UseLocalizationResult.versionInformationBody
	local VersionInformationTitle = UseLocalizationResult.versionInformationTitle
	local VersionHistory = UseLocalizationResult.versionHistory
	local VersionTitleDescription = UseLocalizationResult.versionTitleDescription
	local IsEditDisabled = FFlagBuildCheckGamePermissionsModule and p1.isEditDisabled
	local IsIconAndThumbnailsDisabled = FFlagBuildCheckGamePermissionsModule and p1.isIconAndThumbnailsDisabled
	local Rows = {
		{
			id = "icon-thumbnails",
			title = IconAndThumbnails,
			onActivated = p1.onOpenIconAndThumbnails,
			isDisabled = IsEditDisabled or IsIconAndThumbnailsDisabled
		},
		{
			id = "title-description",
			title = TitleAndDescription,
			onActivated = p1.onOpenTitleDescriptionPage,
			isDisabled = IsEditDisabled
		}
	}
	local Rows1 = {
		{
			id = "content-rating",
			title = ContentMaturity,
			description = p1.contentMaturityText,
			trailingIcon = IconName.ArrowUpRightFromSquare,
			onActivated = p1.onOpenContentMaturity,
			isDisabled = IsEditDisabled
		}
	}
	local List = {}
	table.insert(List, {
		id = "version-title-description",
		title = VersionTitleDescription,
		onActivated = p1.onOpenVersionTitleDescriptionPage
	})
	table.insert(List, {
		id = "version-history",
		title = VersionHistory,
		onActivated = p1.onOpenVersionHistory,
		isDisabled = IsEditDisabled
	})
	
	return ReactModule.createElement(View, {
		tag = "col gap-large size-full-0 auto-y",
		LayoutOrder = p1.layoutOrder,
		testId = TestId
	}, {
		VersionInformation = ReactModule.createElement(GameConfigurationListModule, {
			layoutOrder = 1,
			title = VersionInformationTitle,
			body = VersionInformationBody,
			rows = List,
			onRowActivated = p1.onRowActivated,
			testId = `{TestId}-version-information`
		}),
		GameDetails = ReactModule.createElement(GameConfigurationListModule, {
			layoutOrder = 2,
			title = GameDetails,
			body = GameDetailsBody,
			rows = Rows,
			onRowActivated = p1.onRowActivated,
			testId = `{TestId}-game-details`
		}),
		Content = ReactModule.createElement(View, {
			LayoutOrder = 3,
			tag = "col gap-medium size-full-0 auto-y",
			testId = `{TestId}-content-section`
		}, {
			Configuration = ReactModule.createElement(GameConfigurationListModule, {
				layoutOrder = 1,
				title = ContentTitle,
				body = ContentBody,
				rows = Rows1,
				beforeRows = if FFlagBuildExperienceSuggestedContentRatingModule and p1.suggestedRatingUniverseId ~= nil and not IsEditDisabled then ReactModule.createElement(SuggestedContentRatingCardContainerModule, {
					layoutOrder = 2,
					universeId = p1.suggestedRatingUniverseId
				}) else nil,
				onRowActivated = p1.onRowActivated,
				testId = `{TestId}-content`
			}),
			BuildMaturityBanner = if p1.buildMaturityBannerText == nil then nil else ReactModule.createElement(BuildMaturityBannerModule, { text = p1.buildMaturityBannerText })
		})
	})
end