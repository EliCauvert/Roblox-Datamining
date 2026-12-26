-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local SharedFlagsModule = require(SocialCarousel.Parent.SharedFlags)
local Tile = require(SocialCarousel.Common.Enums).Tile
local FFlagShowRequestsInCarouselForAllUsers = SharedFlagsModule.FFlagShowRequestsInCarouselForAllUsers

return function(Friend)
	-- upvalues: FFlagShowRequestsInCarouselForAllUsers (copy), Tile (copy)
	return if FFlagShowRequestsInCarouselForAllUsers and Friend == Tile.FriendRequest then Enum.FriendStatus.FriendRequestReceived elseif Friend == Tile.Friend then Enum.FriendStatus.Friend else Enum.FriendStatus.NotFriend
end