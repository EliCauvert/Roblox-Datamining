-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script.Parent
local Parent1 = Parent.Parent.Parent
local ReactModule = require(Parent1.Parent.Parent.React)
local StatGroupModule = require(Parent1.Indicator.StatGroup)
local FooterFrameModule = require(Parent.FooterFrame)

return function(p1)
	-- upvalues: ReactModule (copy), FooterFrameModule (copy), StatGroupModule (copy)
	return ReactModule.createElement(FooterFrameModule, p1, {
		Stats = ReactModule.createElement(StatGroupModule, { ratingText = p1.ratingText, playingText = p1.playingText })
	})
end