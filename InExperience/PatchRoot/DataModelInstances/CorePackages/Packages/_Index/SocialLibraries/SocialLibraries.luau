-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local UIBloxModule = require(script.Parent.UIBlox)

return {
	config = function(p1)
		-- upvalues: UIBloxModule (copy)
		if p1.UIBloxConfig then
			UIBloxModule.init(p1.UIBloxConfig)
		end
		return {
			Analytics = require(script.Analytics),
			Components = require(script.Components),
			Conversation = require(script.Conversation),
			Dictionary = require(script.Dictionary),
			User = require(script.User),
			Utils = require(script.Utils),
			RoactLayout = require(script.RoactLayout),
			RoactPaginator = require(script.RoactPaginator),
			RoduxTools = require(script.RoduxTools),
			populate = require(script.populate),
			TestingAnalytics = require(script.TestingAnalytics),
			ReleaseHelpers = require(script.ReleaseHelpers),
			Flags = require(script.Flags),
			StoryMiddleware = require(script.StoryMiddleware),
			Context = require(script.Context)
		}
	end
}