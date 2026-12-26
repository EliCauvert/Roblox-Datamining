-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local MomentsGetMomentsShareLinkStoreModule = require(script:FindFirstAncestor("Moments").Parent.DataHydration.MomentsGetMomentsShareLinkStore)

return function(p1)
	-- upvalues: MomentsGetMomentsShareLinkStoreModule (copy)
	local AndFetchShareLink = MomentsGetMomentsShareLinkStoreModule(false).getAndFetchShareLink(p1.momentId, p1.description, p1.title, p1.feedItemId)
	while AndFetchShareLink.status(false) == "NotReady" do
		task.wait()
	end
	if AndFetchShareLink.status(false) == "Ready" then
		return AndFetchShareLink.data(false)
	else
		return nil
	end
end