local Parent = script.Parent.Parent
local ReactModule = require(Parent.React)
local UseEventConnectionFunction = require(Parent.ReactUtils).useEventConnection
local FFlagExpChatTextChannelWindowFontOverrideModule = require(script.Parent.Flags.FFlagExpChatTextChannelWindowFontOverride)
local EngineFeatureTextChannelWindowShowAvatarsModule = require(script.Parent.Flags.EngineFeatureTextChannelWindowShowAvatars)
local FFlagExpChatMessageListInlineMetrics = require(Parent.ChatUIPrimitives).Flags.FFlagExpChatMessageListInlineMetrics

local function _(Mouse)
	local Target = Mouse.Target
	
	return if Target and Target:IsA("TextChannel") then Target else nil
end

local _ = function(Label)
	-- upvalues: FFlagExpChatTextChannelWindowFontOverrideModule (copy)
	return if FFlagExpChatTextChannelWindowFontOverrideModule then if Label.UseDefaultFont then nil else Label.FontFace else nil
end

local _ = function(p1): boolean
	-- upvalues: EngineFeatureTextChannelWindowShowAvatarsModule (copy)
	return if EngineFeatureTextChannelWindowShowAvatarsModule then p1.ShowAvatars == true else false
end

return function(Label)
	-- upvalues: ReactModule (copy), UseEventConnectionFunction (copy), FFlagExpChatTextChannelWindowFontOverrideModule (copy), FFlagExpChatMessageListInlineMetrics (copy), EngineFeatureTextChannelWindowShowAvatarsModule (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(function()
		-- upvalues: Label (copy)
		local Target = Label.Target
		
		return if Target and Target:IsA("TextChannel") then Target else nil
	end)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(function()
		-- upvalues: Label (copy)
		return Label.BackgroundColor3
	end)
	local UseRefResult = ReactModule.useRef(UseStateResult)
	UseEventConnectionFunction(Label:GetPropertyChangedSignal("Target"), function()
		-- upvalues: Label (copy), UseRefResult (copy), UseStateResult2 (copy)
		local Target = Label.Target
		local Target1 = if Target and Target:IsA("TextChannel") then Target else nil
		UseRefResult.current = Target1
		UseStateResult2(Target1)
	end, { Label })
	UseEventConnectionFunction(Label:GetPropertyChangedSignal("BackgroundColor3"), function()
		-- upvalues: UseStateResult2_1 (copy), Label (copy)
		UseStateResult2_1(Label.BackgroundColor3)
	end, { Label })
	local FontOverride = nil
	
	if FFlagExpChatTextChannelWindowFontOverrideModule then
		local UseStateResult2_2 = nil
		FontOverride, UseStateResult2_2 = ReactModule.useState(function()
			-- upvalues: Label (copy), FFlagExpChatTextChannelWindowFontOverrideModule (upval)
			return if FFlagExpChatTextChannelWindowFontOverrideModule then if Label.UseDefaultFont then nil else Label.FontFace else nil
		end)
		UseEventConnectionFunction(Label:GetPropertyChangedSignal("FontFace"), function()
			-- upvalues: UseStateResult2_2 (ref), Label (copy), FFlagExpChatTextChannelWindowFontOverrideModule (upval)
			UseStateResult2_2(if FFlagExpChatTextChannelWindowFontOverrideModule then if Label.UseDefaultFont then nil else Label.FontFace else nil)
		end, { Label })
		UseEventConnectionFunction(Label:GetPropertyChangedSignal("UseDefaultFont"), function()
			-- upvalues: UseStateResult2_2 (ref), Label (copy), FFlagExpChatTextChannelWindowFontOverrideModule (upval)
			UseStateResult2_2(if FFlagExpChatTextChannelWindowFontOverrideModule then if Label.UseDefaultFont then nil else Label.FontFace else nil)
		end, { Label })
	end
	local ShowAvatars = false
	
	if FFlagExpChatMessageListInlineMetrics and EngineFeatureTextChannelWindowShowAvatarsModule then
		local UseStateResult2_3 = nil
		ShowAvatars, UseStateResult2_3 = ReactModule.useState(function(): boolean
			-- upvalues: Label (copy), EngineFeatureTextChannelWindowShowAvatarsModule (upval)
			return if EngineFeatureTextChannelWindowShowAvatarsModule then Label.ShowAvatars == true else false
		end)
		UseEventConnectionFunction(Label:GetPropertyChangedSignal("ShowAvatars"), function()
			-- upvalues: UseStateResult2_3 (ref), Label (copy), EngineFeatureTextChannelWindowShowAvatarsModule (upval)
			UseStateResult2_3(EngineFeatureTextChannelWindowShowAvatarsModule and Label.ShowAvatars == true or false)
		end, { Label })
	end
	return {
		target = UseStateResult,
		backgroundColor = UseStateResult1,
		fontOverride = FontOverride,
		showAvatars = ShowAvatars
	}
end