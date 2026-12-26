-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local CorePackages = game:GetService("CorePackages")
local ReactModule = require(CorePackages.Packages.React)
local Modules = game:GetService("CoreGui").RobloxGui.Modules
local Colors = require(CorePackages.Workspace.Packages.CoreScriptsCommon).Constants.COLORS
local ConstantsModule = require(Modules.Settings.Pages.ShareGame.Constants)
local Constants = require(CorePackages.Workspace.Packages.UserLib).Utils.Constants
local GetRbxthumbWithTypeSizeAndOptionsFunction = require(CorePackages.Workspace.Packages.UserLib).Utils.getRbxthumbWithTypeSizeAndOptions
local InviteAvatarThumbnailSize = ConstantsModule.InviteAvatarThumbnailSize

return function(p1)
	-- upvalues: Constants (copy), InviteAvatarThumbnailSize (copy), GetRbxthumbWithTypeSizeAndOptionsFunction (copy), ConstantsModule (copy), ReactModule (copy), Colors (copy)
	local User = p1.user
	local RbxthumbWithTypeSizeAndOptions = (if User then GetRbxthumbWithTypeSizeAndOptionsFunction(User.id, ConstantsModule.InviteAvatarRbxthumbType, Constants.RbxThumbnailSizeToNumberSize[InviteAvatarThumbnailSize]) else nil) or "rbxasset://textures/ui/LuaApp/graphic/ph-avatar-portrait.png"
	
	return ReactModule.createElement("ImageLabel", {
		BorderSizePixel = 0,
		Size = p1.size,
		Position = p1.position,
		AnchorPoint = p1.anchorPoint,
		Image = RbxthumbWithTypeSizeAndOptions,
		BackgroundColor3 = Colors.FLINT,
		BackgroundTransparency = p1.backgroundTransparency
	}, {
		Corner = if p1.square then nil else ReactModule.createElement("UICorner", { CornerRadius = UDim.new(0.5, 0) })
	})
end