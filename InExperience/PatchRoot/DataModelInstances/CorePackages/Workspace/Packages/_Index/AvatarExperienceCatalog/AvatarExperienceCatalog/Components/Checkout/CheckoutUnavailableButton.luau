-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local ReactModule = require(Parent.React)
local TutilsModule = require(Parent.tutils)
local FoundationModule = require(Parent.Foundation)

return ReactModule.memo(function(Frame)
	-- upvalues: ReactModule (copy), FoundationModule (copy)
	return ReactModule.createElement(FoundationModule.View, {
		tag = "size-full-0 auto-y fill",
		LayoutOrder = Frame.LayoutOrder
	}, {
		UnavailableButton = ReactModule.createElement(FoundationModule.Button, {
			text = Frame.label,
			onActivated = Frame.onActivated,
			variant = FoundationModule.Enums.ButtonVariant.Standard,
			size = FoundationModule.Enums.ButtonSize.Medium,
			fillBehavior = FoundationModule.Enums.FillBehavior.Fill
		})
	})
end, TutilsModule.deepEqual)