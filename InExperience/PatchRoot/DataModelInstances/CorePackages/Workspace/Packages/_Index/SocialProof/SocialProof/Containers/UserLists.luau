-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local SocialProofVerticalUserListSheetModule = require(script.SocialProofVerticalUserListSheet)
local FFlagEnableSocialProofVerticalUserListSheet = require(script:FindFirstAncestor("SocialProof").Parent.SharedFlags).FFlagEnableSocialProofVerticalUserListSheet

return {
	FriendsOwnedUserList = require(script.FriendsOwnedUserList),
	SocialProofVerticalUserListSheet = if FFlagEnableSocialProofVerticalUserListSheet then SocialProofVerticalUserListSheetModule else nil
}