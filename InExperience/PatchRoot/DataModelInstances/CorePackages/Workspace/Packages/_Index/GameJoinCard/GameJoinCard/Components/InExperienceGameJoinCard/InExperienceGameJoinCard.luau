-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local GameJoinCard = script:FindFirstAncestor("GameJoinCard")
local ReactModule = require(GameJoinCard.Parent.React)
local MobileGameJoinCardModule = require(GameJoinCard.Components.MobileGameJoinCard.MobileGameJoinCard)
local UseInExperienceGameJoinCardViewModelModule = require(script.Parent.useInExperienceGameJoinCardViewModel)
local _ = require(script.Parent.Types)

return function(p1)
	-- upvalues: UseInExperienceGameJoinCardViewModelModule (copy), ReactModule (copy), MobileGameJoinCardModule (copy)
	return ReactModule.createElement(MobileGameJoinCardModule, (UseInExperienceGameJoinCardViewModelModule(p1)))
end