-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local _ = require(Parent.SduiCompat)
local Banner = FoundationModule.Banner

local function getThumbnail(p1)
	return if p1.thumbnailComponent then { type = "Slot", children = p1.thumbnailComponent } elseif p1.thumbnailIcon then { type = "Icon", icon = p1.thumbnailIcon } elseif p1.thumbnailImage then { type = "Image", image = p1.thumbnailImage } elseif p1.thumbnailUserId then {
		type = "Avatar",
		userId = p1.thumbnailUserId,
		userPresence = p1.thumbnailUserPresence
	} else nil
end

local function withOnClose(p1, OnClose)
	if OnClose then
		p1.onClose = OnClose
	end
	return p1
end

return ReactModule.memo(function(p1)
	-- upvalues: ReactModule (copy), Banner (copy), getThumbnail (copy)
	if p1.size == "Small" then
		local CreateElementFunction = ReactModule.createElement
		local Data = {
			size = "Small",
			density = p1.density,
			title = p1.title,
			description = p1.description,
			thumbnail = getThumbnail(p1),
			actions = if p1.primaryAction then { primary = { onActivated = p1.primaryAction } } else nil,
			LayoutOrder = p1.layoutOrder,
			AnchorPoint = p1.anchorPoint,
			Position = p1.position,
			Visible = p1.visible,
			ZIndex = p1.zIndex,
			testId = p1.testId
		}
		local OnClose = p1.onClose
		
		if OnClose then
			Data.onClose = OnClose
		end
		return CreateElementFunction(Banner, Data)
	else
		local CreateElementFunction1 = ReactModule.createElement
		local Data1 = {
			size = p1.size,
			density = p1.density,
			title = p1.title,
			description = p1.description,
			media = if p1.media and p1.mediaWidth then { image = p1.media, width = p1.mediaWidth } else p1.media,
			actions = if p1.primaryAction or p1.secondaryActionText and p1.secondaryAction then {
				primary = if p1.primaryAction then { onActivated = p1.primaryAction } else nil,
				secondary = if p1.secondaryActionText and p1.secondaryAction then {
					text = p1.secondaryActionText,
					onActivated = p1.secondaryAction
				} else nil
			} else nil,
			LayoutOrder = p1.layoutOrder,
			AnchorPoint = p1.anchorPoint,
			Position = p1.position,
			Visible = p1.visible,
			ZIndex = p1.zIndex,
			testId = p1.testId
		}
		local OnClose1 = p1.onClose
		
		if OnClose1 then
			Data1.onClose = OnClose1
		end
		return CreateElementFunction1(Banner, Data1)
	end
end)