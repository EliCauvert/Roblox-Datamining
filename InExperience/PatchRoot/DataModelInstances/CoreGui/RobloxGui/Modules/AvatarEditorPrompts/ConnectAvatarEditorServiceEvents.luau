-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local AvatarEditorService = game:GetService("AvatarEditorService")
local CorePackages = game:GetService("CorePackages")
local Parent = script.Parent
local OpenPromptModule = require(Parent.Actions.OpenPrompt)
local PromptTypeModule = require(Parent.PromptType)
local OpenSetFavoritePromptModule = require(Parent.Thunks.OpenSetFavoritePrompt)
local OpenSaveAvatarPromptModule = require(Parent.Thunks.OpenSaveAvatarPrompt)
local OpenDeleteOutfitPromptModule = require(Parent.Thunks.OpenDeleteOutfitPrompt)
local OpenRenameOutfitPromptModule = require(Parent.Thunks.OpenRenameOutfitPrompt)
local OpenUpdateOutfitPromptModule = require(Parent.Thunks.OpenUpdateOutfitPrompt)
local AvatarExperienceCommonModule = require(CorePackages.Workspace.Packages.AvatarExperienceCommon)
local ShowSaveAvatarTimeoutFeatureRestrictionModule = require(Parent.showSaveAvatarTimeoutFeatureRestriction)
local FFlagAXUseUFRForTimeoutPromptInExperience = require(CorePackages.Workspace.Packages.AvatarExperienceFlags).FFlagAXUseUFRForTimeoutPromptInExperience

return function(p1)
	-- upvalues: AvatarEditorService (copy), AvatarExperienceCommonModule (copy), FFlagAXUseUFRForTimeoutPromptInExperience (copy), ShowSaveAvatarTimeoutFeatureRestrictionModule (copy), OpenPromptModule (copy), PromptTypeModule (copy), OpenSaveAvatarPromptModule (copy), OpenSetFavoritePromptModule (copy), OpenDeleteOutfitPromptModule (copy), OpenRenameOutfitPromptModule (copy), OpenUpdateOutfitPromptModule (copy)
	local List = {}
	table.insert(List, AvatarEditorService.OpenPromptSaveAvatar:Connect(function(HumanoidDescription, RigType)
		-- upvalues: AvatarExperienceCommonModule (upval), FFlagAXUseUFRForTimeoutPromptInExperience (upval), ShowSaveAvatarTimeoutFeatureRestrictionModule (upval), p1 (copy), OpenPromptModule (upval), PromptTypeModule (upval), OpenSaveAvatarPromptModule (upval)
		AvatarExperienceCommonModule.Stores.getTimeoutStatusStore().fetchStatusAsync():andThen(function(Result)
			-- upvalues: FFlagAXUseUFRForTimeoutPromptInExperience (upval), ShowSaveAvatarTimeoutFeatureRestrictionModule (upval), p1 (upval), OpenPromptModule (upval), PromptTypeModule (upval), OpenSaveAvatarPromptModule (upval), HumanoidDescription (copy), RigType (copy)
			if not Result.isTimedOut then
				p1:dispatch(OpenSaveAvatarPromptModule(HumanoidDescription, RigType))
				
				return
			end
			if FFlagAXUseUFRForTimeoutPromptInExperience then
				ShowSaveAvatarTimeoutFeatureRestrictionModule()
			else
				p1:dispatch(OpenPromptModule(PromptTypeModule.SaveAvatarTimeout, {}))
			end
		end)
	end))
	table.insert(List, AvatarEditorService.OpenAllowInventoryReadAccess:Connect(function()
		-- upvalues: p1 (copy), OpenPromptModule (upval), PromptTypeModule (upval)
		p1:dispatch(OpenPromptModule(PromptTypeModule.AllowInventoryReadAccess, {}))
	end))
	table.insert(List, AvatarEditorService.OpenPromptCreateOufit:Connect(function(HumanoidDescription, RigType)
		-- upvalues: p1 (copy), OpenPromptModule (upval), PromptTypeModule (upval)
		p1:dispatch(OpenPromptModule(PromptTypeModule.CreateOutfit, {
			humanoidDescription = HumanoidDescription,
			rigType = RigType
		}))
	end))
	table.insert(List, AvatarEditorService.OpenPromptSetFavorite:Connect(function(ItemId, ItemType, ShouldFavorite)
		-- upvalues: p1 (copy), OpenSetFavoritePromptModule (upval)
		p1:dispatch(OpenSetFavoritePromptModule(ItemId, ItemType, ShouldFavorite))
	end))
	table.insert(List, AvatarEditorService.OpenPromptDeleteOutfit:Connect(function(OutfitId)
		-- upvalues: p1 (copy), OpenDeleteOutfitPromptModule (upval)
		p1:dispatch(OpenDeleteOutfitPromptModule(OutfitId))
	end))
	table.insert(List, AvatarEditorService.OpenPromptRenameOutfit:Connect(function(OutfitId)
		-- upvalues: p1 (copy), OpenRenameOutfitPromptModule (upval)
		p1:dispatch(OpenRenameOutfitPromptModule(OutfitId))
	end))
	table.insert(List, AvatarEditorService.OpenPromptUpdateOutfit:Connect(function(OutfitId, HumanoidDescription, RigType)
		-- upvalues: p1 (copy), OpenUpdateOutfitPromptModule (upval)
		p1:dispatch(OpenUpdateOutfitPromptModule(OutfitId, HumanoidDescription, RigType))
	end))
	
	return List
end