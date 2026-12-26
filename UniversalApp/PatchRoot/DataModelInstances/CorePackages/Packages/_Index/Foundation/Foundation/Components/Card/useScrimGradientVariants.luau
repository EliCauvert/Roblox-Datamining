-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local MediaScrimTypeModule = require(Foundation.Enums.MediaScrimType)
local _ = require(Foundation.Providers.Style.Tokens)
local VariantsContextModule = require(Foundation.Providers.Style.VariantsContext)

local function variantsFactory(_)
	-- upvalues: MediaScrimTypeModule (copy)
	return {
		scrims = {
			[MediaScrimTypeModule.RightToLeft] = {
				rotation = 0,
				transparency = NumberSequence.new({
					NumberSequenceKeypoint.new(0, 0.3),
					NumberSequenceKeypoint.new(0.787, 0),
					NumberSequenceKeypoint.new(1, 0)
				})
			},
			[MediaScrimTypeModule.LeftToRightHeavy] = {
				rotation = 0,
				transparency = NumberSequence.new({
					NumberSequenceKeypoint.new(0, 0),
					NumberSequenceKeypoint.new(0.79, 0.3),
					NumberSequenceKeypoint.new(1, 0.3)
				})
			},
			[MediaScrimTypeModule.LeftToRightLight] = {
				rotation = 0,
				transparency = NumberSequence.new({
					NumberSequenceKeypoint.new(0, 0),
					NumberSequenceKeypoint.new(0.5, 0.4),
					NumberSequenceKeypoint.new(1, 0.9)
				})
			},
			[MediaScrimTypeModule.BottomToTop] = {
				rotation = 90,
				transparency = NumberSequence.new({
					NumberSequenceKeypoint.new(0, 0.4),
					NumberSequenceKeypoint.new(0.25, 0.4),
					NumberSequenceKeypoint.new(1, 0)
				})
			}
		}
	}
end

return function(p1, p2)
	-- upvalues: VariantsContextModule (copy), variantsFactory (copy)
	return VariantsContextModule.useVariants("CardMediaScrim", variantsFactory, p1).scrims[p2]
end