-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local _ = require(AppChat.types)
local SocialLibrariesModule = require(AppChat.SocialLibraries)
local UseStyleFunction = require(Parent.UIBlox).Core.Style.useStyle
local CryoModule = require(Parent.Cryo)
local ReactModule = require(Parent.React)
local MemoFunction = ReactModule.memo
local ResponseIndicator = SocialLibrariesModule.Components.ResponseIndicator
local RemoveUserDialogModule = require(script.Parent.RemoveUserDialog)
local T = {}

function RemoveUserDialogLayout(p1)
	-- upvalues: CryoModule (copy), T (copy), UseStyleFunction (copy), ReactModule (copy), RemoveUserDialogModule (copy), ResponseIndicator (copy)
	local JoinResult = CryoModule.Dictionary.join(T, p1)
	local UseStyleResult = UseStyleFunction()
	
	return ReactModule.createElement("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0) }, {
		RemoveUserDialog = JoinResult.isModalVisible and ReactModule.createElement(RemoveUserDialogModule, JoinResult),
		ResponseIndicator = JoinResult.isLoading and ReactModule.createElement(ResponseIndicator, {
			soakAreaColor3 = UseStyleResult.Theme.Overlay.Color,
			soakAreaTransparency = UseStyleResult.Theme.Overlay.Transparency
		})
	})
end

return MemoFunction(RemoveUserDialogLayout)