local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local Banner = require(Parent.Foundation).Banner

local function _(p1)
	return if p1 == "Active" or p1 == "Away" or p1 == "InExperience" or p1 == "None" then p1 else nil
end

local _ = function(p1)
	return if p1 == "Compact" or p1 == "Default" or p1 == "Auto" then p1 else nil
end

return TypedReactModule.memo(function(p1)
	-- upvalues: TypedReactModule (copy), Banner (copy)
	local Density = p1.density
	local Density1 = if Density == "Compact" or Density == "Default" or Density == "Auto" then Density else nil
	local PrimaryAction = p1.primaryAction
	local ThumbnailIcon = p1.thumbnailIcon
	local Config = nil
	
	if p1.thumbnailComponent then
		Config = { type = "Slot", children = p1.thumbnailComponent }
	elseif ThumbnailIcon and ThumbnailIcon.name then
		Config = {
			type = "Icon",
			icon = {
				name = ThumbnailIcon.name,
				variant = if ThumbnailIcon.variant == "Filled" then "Filled" else "Regular"
			}
		}
	elseif p1.thumbnailImage then
		Config = { type = "Image", image = p1.thumbnailImage }
	elseif p1.thumbnailUserId then
		local ThumbnailUserPresence = p1.thumbnailUserPresence
		Config = {
			type = "Avatar",
			userId = p1.thumbnailUserId,
			userPresence = if ThumbnailUserPresence == "Active" or ThumbnailUserPresence == "Away" or ThumbnailUserPresence == "InExperience" or ThumbnailUserPresence == "None" then ThumbnailUserPresence else nil
		}
	end
	if p1.size == "Small" then
		return TypedReactModule.createElement(Banner, {
			size = "Small",
			density = Density1,
			title = p1.title,
			description = p1.description,
			thumbnail = Config,
			actions = if PrimaryAction then { primary = { onActivated = PrimaryAction } } else nil,
			onClose = p1.onClose,
			LayoutOrder = p1.layoutOrder,
			AnchorPoint = p1.anchorPoint,
			Position = p1.position,
			Visible = p1.visible,
			ZIndex = p1.zIndex,
			testId = p1.testId
		})
	else
		local SecondaryAction = p1.secondaryAction
		local SecondaryActionText = p1.secondaryActionText
		
		return TypedReactModule.createElement(Banner, {
			size = "Medium",
			density = Density1,
			title = p1.title,
			description = p1.description,
			media = if p1.media and p1.mediaWidth then { image = p1.media, width = p1.mediaWidth } else p1.media,
			actions = if PrimaryAction or SecondaryActionText and SecondaryAction then {
				primary = if PrimaryAction then { onActivated = PrimaryAction } else nil,
				secondary = if SecondaryActionText and SecondaryAction then {
					text = SecondaryActionText,
					onActivated = SecondaryAction
				} else nil
			} else nil,
			onClose = p1.onClose,
			LayoutOrder = p1.layoutOrder,
			AnchorPoint = p1.anchorPoint,
			Position = p1.position,
			Visible = p1.visible,
			ZIndex = p1.zIndex,
			testId = p1.testId
		})
	end
end)