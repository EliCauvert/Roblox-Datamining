-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.0ms ]]

local TextChatService = game:GetService("TextChatService")
local ExpChat = script:FindFirstAncestor("ExpChat")
local Actions = ExpChat.Actions
local BubbleChatSettingsChangedModule = require(Actions.BubbleChatSettingsChanged)
local BubbleChatChildSettingChangedModule = require(Actions.BubbleChatChildSettingChanged)
local BubbleChatChildRemovedModule = require(Actions.BubbleChatChildRemoved)
local ConfigModule = require(ExpChat.Config)
local GetSetUpBubbleChatConfigurationChildPropertiesModule = require(ExpChat.Flags.getSetUpBubbleChatConfigurationChildProperties)
local DefaultBubbleChatChildrenCustomizationProperties = ConfigModule.DefaultBubbleChatChildrenCustomizationProperties
local ClassNames = { "ImageLabel", "UIGradient", "UICorner", "UIPadding" }

local function getSettingsFromInstance(ClassName)
	-- upvalues: DefaultBubbleChatChildrenCustomizationProperties (copy)
	local T = {}
	
	for i, _ in pairs(DefaultBubbleChatChildrenCustomizationProperties[ClassName.ClassName]) do
		if ClassName[i] ~= nil then
			T[i] = ClassName[i]
		end
	end
	return T
end

local function connectPropertyChangedSignalsToInstance(p1, ClassName)
	-- upvalues: DefaultBubbleChatChildrenCustomizationProperties (copy), BubbleChatChildSettingChangedModule (copy)
	local Connections = {}
	
	for PropertyName, _ in pairs(DefaultBubbleChatChildrenCustomizationProperties[ClassName.ClassName]) do
		if ClassName[PropertyName] ~= nil then
			table.insert(Connections, (ClassName:GetPropertyChangedSignal(PropertyName):Connect(function()
				-- upvalues: p1 (copy), BubbleChatChildSettingChangedModule (upval), ClassName (copy), PropertyName (copy)
				p1:dispatch(BubbleChatChildSettingChangedModule(ClassName.ClassName, PropertyName, ClassName[PropertyName]))
			end)))
		end
	end
	return Connections
end

local function disconnectPropertyChangedSignalsToInstance(Connections) --[[ Line: 47 | Recovered 1 call inlined by the compiler ]]
	if Connections then
		for _, Connection in ipairs(Connections) do
			Connection:Disconnect()
		end
	end
end

local function isValidBubbleChatChild(p2): boolean
	-- upvalues: ClassNames (copy)
	for _, ClassName in ipairs(ClassNames) do
		if ClassName == p2.ClassName then
			return true
		end
	end
	return false
end

return function(p3)
	-- upvalues: TextChatService (copy), GetSetUpBubbleChatConfigurationChildPropertiesModule (copy), DefaultBubbleChatChildrenCustomizationProperties (copy), getSettingsFromInstance (copy), connectPropertyChangedSignalsToInstance (copy), ClassNames (copy), BubbleChatChildRemovedModule (copy), BubbleChatSettingsChangedModule (copy), disconnectPropertyChangedSignalsToInstance (copy)
	local BubbleChatConfiguration = TextChatService:FindFirstChildOfClass("BubbleChatConfiguration")
	
	if BubbleChatConfiguration == nil or GetSetUpBubbleChatConfigurationChildPropertiesModule() == false then
		return DefaultBubbleChatChildrenCustomizationProperties
	end
	local T = {}
	local T1 = {}
	assert(BubbleChatConfiguration ~= nil, "BubbleChatConfiguration cannot be nil.")
	
	for _, Value in ipairs({
		BubbleChatConfiguration:FindFirstChildOfClass("ImageLabel"),
		BubbleChatConfiguration:FindFirstChildOfClass("UIGradient"),
		BubbleChatConfiguration:FindFirstChildOfClass("UICorner"),
		(BubbleChatConfiguration:FindFirstChildOfClass("UIPadding"))
	}) do
		if Value then
			T[Value.ClassName] = getSettingsFromInstance(Value)
			T1[Value.ClassName] = connectPropertyChangedSignalsToInstance(p3, Value)
		end
	end
	BubbleChatConfiguration.ChildRemoved:Connect(function(Child)
		-- upvalues: ClassNames (upval), T1 (copy), p3 (copy), BubbleChatChildRemovedModule (upval), BubbleChatConfiguration (copy), getSettingsFromInstance (upval), BubbleChatSettingsChangedModule (upval), connectPropertyChangedSignalsToInstance (upval), disconnectPropertyChangedSignalsToInstance (upval)
		local Flag = false
		
		for _, ClassName in ipairs(ClassNames) do
			if ClassName == Child.ClassName then
				Flag = true
				break
			end
		end
		if Flag then
			local Entry = T1[Child.ClassName]
			disconnectPropertyChangedSignalsToInstance(Entry)
			T1[Child.ClassName] = nil
			p3:dispatch(BubbleChatChildRemovedModule(Child.ClassName))
			local ClassName1 = BubbleChatConfiguration:FindFirstChildOfClass(Child.ClassName)
			
			if ClassName1 then
				p3:dispatch(BubbleChatSettingsChangedModule(Child.ClassName, (getSettingsFromInstance(ClassName1))))
				T1[ClassName1.ClassName] = connectPropertyChangedSignalsToInstance(p3, ClassName1)
			end
		end
	end)
	BubbleChatConfiguration.ChildAdded:Connect(function(Child)
		-- upvalues: ClassNames (upval), p3 (copy), getSettingsFromInstance (upval), BubbleChatSettingsChangedModule (upval), connectPropertyChangedSignalsToInstance (upval), T1 (copy)
		local Flag = false
		
		for _, ClassName in ipairs(ClassNames) do
			if ClassName == Child.ClassName then
				Flag = true
				break
			end
		end
		if Flag and p3:getState().BubbleChatSettings[Child.ClassName] == nil then
			p3:dispatch(BubbleChatSettingsChangedModule(Child.ClassName, (getSettingsFromInstance(Child))))
			T1[Child.ClassName] = connectPropertyChangedSignalsToInstance(p3, Child)
		end
	end)
	
	return T
end