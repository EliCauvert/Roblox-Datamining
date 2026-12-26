-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("TrustedFriendCandidates").Parent.React)
local TrustedFriendCandidatesSectionViewModule = require(script.Parent.TrustedFriendCandidatesSectionView)
local UseTrustedFriendCandidatesSectionViewModelModule = require(script.Parent.useTrustedFriendCandidatesSectionViewModel)

return function(p1)
	-- upvalues: UseTrustedFriendCandidatesSectionViewModelModule (copy), ReactModule (copy), TrustedFriendCandidatesSectionViewModule (copy)
	return ReactModule.createElement(TrustedFriendCandidatesSectionViewModule, (UseTrustedFriendCandidatesSectionViewModelModule(p1)))
end