-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local CorePackages = game:GetService("CorePackages")
local RoactModule = require(CorePackages.Packages.Roact)
require(CorePackages.Packages.UIBlox).init(require(CorePackages.Workspace.Packages.RobloxAppUIBloxConfig))
RoactModule.setGlobalConfig({ elementTracing = true, propValidation = true })

return {
	roact = RoactModule,
	mapStory = function(p1)
		-- upvalues: RoactModule (copy)
		return function(p2)
			-- upvalues: RoactModule (upval), p1 (copy)
			return RoactModule.createElement(p1, p2)
		end
	end
}