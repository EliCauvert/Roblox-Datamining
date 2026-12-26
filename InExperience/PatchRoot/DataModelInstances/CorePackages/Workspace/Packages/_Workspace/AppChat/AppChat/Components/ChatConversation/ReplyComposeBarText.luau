-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script:FindFirstAncestor("AppChat").Parent
local ReactModule = require(Parent.React)
local CryoModule = require(Parent.Cryo)
local FoundationModule = require(Parent.Foundation)
local View = FoundationModule.View
local Text = FoundationModule.Text
local Config = { layoutOrder = 2, userText = "", contentText = "" }

function ReplyComposeBarText(p1)
	-- upvalues: CryoModule (copy), Config (copy), ReactModule (copy), View (copy), Text (copy)
	local UnionResult = CryoModule.Dictionary.union(Config, p1)
	
	return ReactModule.createElement(View, {
		tag = "col fill auto-y align-x-left clip",
		LayoutOrder = UnionResult.layoutOrder
	}, {
		UserReplyingTo = ReactModule.createElement(Text, {
			tag = "text-caption-medium content-muted text-truncate-end text-align-x-left auto-xy",
			LayoutOrder = 1,
			Text = UnionResult.userText
		}),
		ContentReplyingTo = ReactModule.createElement(Text, {
			tag = "text-body-medium content-emphasis text-truncate-end text-align-x-left auto-xy",
			LayoutOrder = 2,
			Text = UnionResult.contentText
		})
	})
end

return ReactModule.memo(ReplyComposeBarText)