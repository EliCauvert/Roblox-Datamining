-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local GuiService = game:GetService("GuiService")
local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local ConfigModule = require(ExpChat.Config)
local GetPresetChatStoreModule = require(ExpChat.Stores.GetPresetChatStore)

local function getTopbarInsetTop() --[[ Line: 27 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: GuiService (copy)
	return GuiService.TopbarInset.Height
end

local function computeHeight(p1, p2, UseSignalStateResult): number --[[ Line: 31 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: ConfigModule (copy)
	return (math.clamp(p1 - p2 - UseSignalStateResult - ConfigModule.PresetTray.ChatWindowPadding, ConfigModule.PresetTray.MinHeight, ConfigModule.PresetTray.MaxHeight))
end

return function()
	-- upvalues: GetPresetChatStoreModule (copy), SignalsReactModule (copy), ReactModule (copy), getTopbarInsetTop (copy), GuiService (copy), ConfigModule (copy), computeHeight (copy)
	local UseSignalStateResult = SignalsReactModule.useSignalState(GetPresetChatStoreModule(false).getChatWindowBottomY)
	local UseStateResult, UseStateResult2 = ReactModule.useState(0)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(getTopbarInsetTop)
	ReactModule.useEffect(function()
		-- upvalues: GuiService (upval), UseStateResult2_1 (copy), getTopbarInsetTop (upval)
		local Connection = GuiService:GetPropertyChangedSignal("TopbarInset"):Connect(function()
			-- upvalues: UseStateResult2_1 (upval), GuiService (upval), getTopbarInsetTop (upval)
			UseStateResult2_1(getTopbarInsetTop())
		end)
		
		return function()
			-- upvalues: Connection (copy)
			Connection:Disconnect()
		end
	end, {})
	local UseResult = ReactModule.useCallback(function(Frame)
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(Frame.AbsoluteSize.Y)
	end, {})
	
	return computeHeight(UseStateResult, UseStateResult1, UseSignalStateResult), UseResult
end