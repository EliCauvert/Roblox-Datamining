-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local UserService = game:GetService("UserService")
local Parent = script:FindFirstAncestor("AppChat").Parent
local AppChatNetworkingModule = require(Parent.AppChatNetworking)
local PromiseModule = require(Parent.Promise)
local UserLibModule = require(Parent.UserLib)
local UserCarouselHeadShot = UserLibModule.Utils.AvatarThumbnailRequests.USER_CAROUSEL_HEAD_SHOT
local GetConversationMetadata = AppChatNetworkingModule.rodux.GetConversationMetadata
local PreloadUsersThumbnailFunction = UserLibModule.Thunks.PreloadUsersThumbnail
local UpdateUsersFunction = UserLibModule.Thunks.UpdateUsers
local UserModel = UserLibModule.Models.UserModel

local function AddNewFriend(p1, Id, p2)
	-- upvalues: UserService (copy), UserModel (copy), UpdateUsersFunction (copy), PreloadUsersThumbnailFunction (copy), UserCarouselHeadShot (copy), GetConversationMetadata (copy), PromiseModule (copy)
	local UserService1 = p2 and p2.UserService or UserService
	local Success, Result = pcall(function()
		-- upvalues: UserService1 (copy), Id (copy)
		return UserService1:GetUserInfosByUserIdsAsync({ (tonumber(Id)) })[1]
	end)
	
	if not Success then return end
	if Result and Result.Username and Result.DisplayName then
		p1:dispatch(UpdateUsersFunction({
			(UserModel.fromDataTable({
				isFriend = true,
				friendRank = 0,
				id = Id,
				name = Result.Username,
				displayName = Result.DisplayName,
				hasVerifiedBadge = Result.HasVerifiedBadge
			}))
		}))
		local List = {
			(p1:dispatch(PreloadUsersThumbnailFunction({ Id }, UserCarouselHeadShot, nil)))
		}
		p1:dispatch(GetConversationMetadata.API())
		PromiseModule.all(List)
	end
end

return function(Id)
	-- upvalues: AddNewFriend (copy)
	return function(p1, p2)
		-- upvalues: AddNewFriend (upval), Id (copy)
		AddNewFriend(p1, Id, p2)
	end
end