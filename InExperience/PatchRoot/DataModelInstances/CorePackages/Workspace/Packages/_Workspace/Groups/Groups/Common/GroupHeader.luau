local Groups = script:FindFirstAncestor("Groups")

return table.freeze({
	FrameContext = require(Groups.Contexts.GroupPageFrameContext),
	aboutStore = require(Groups.Stores.createGroupAboutStore)(),
	EventNames = require(Groups.Analytics.EventNames),
	contentMaxWidth = require(Groups.Common.constants).COMMUNITY_CONTENT_MAX_WIDTH,
	verificationModalRoute = require(Groups.Navigation.GroupsRoutes).CommunityVerificationModal
})