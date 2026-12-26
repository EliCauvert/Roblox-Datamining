-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.3ms ]]

local Parent = script.Parent.Parent
local ReactModule = require(Parent.React)
local UseEventConnectionFunction = require(Parent.ReactUtils).useEventConnection
local FFlagExpChatTextChannelWindowFontOverrideModule = require(script.Parent.Flags.FFlagExpChatTextChannelWindowFontOverride)
local EngineFeatureTextChannelWindowShowAvatarsModule = require(script.Parent.Flags.EngineFeatureTextChannelWindowShowAvatars)
local FFlagExpChatMessageListInlineMetrics = require(Parent.ChatUIPrimitives).Flags.FFlagExpChatMessageListInlineMetrics

local function resolveTarget(Mouse) --[[ Line: 29 | Recovered 2 calls inlined by the compiler ]]
	local Target = Mouse.Target
	
	return if Target and Target:IsA("TextChannel") then Target else nil
end

local function resolveFontOverride(Label) --[[ Line: 39 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: FFlagExpChatTextChannelWindowFontOverrideModule (copy)
	return if FFlagExpChatTextChannelWindowFontOverrideModule then if Label.UseDefaultFont then nil else Label.FontFace else nil
end

local function resolveShowAvatars(p1): boolean --[[ Line: 51 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: EngineFeatureTextChannelWindowShowAvatarsModule (copy)
	return if EngineFeatureTextChannelWindowShowAvatarsModule then p1.ShowAvatars == true else false
end

return function(Object)
	-- upvalues: ReactModule (copy), UseEventConnectionFunction (copy), FFlagExpChatTextChannelWindowFontOverrideModule (copy), FFlagExpChatMessageListInlineMetrics (copy), EngineFeatureTextChannelWindowShowAvatarsModule (copy), resolveTarget (copy), resolveFontOverride (copy), resolveShowAvatars (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(function()
		-- upvalues: Object (copy), resolveTarget (upval)
		return resolveTarget(Object)
	end)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(function()
		-- upvalues: Object (copy)
		return Object.BackgroundColor3
	end)
	local UseRefResult = ReactModule.useRef(UseStateResult)
	UseEventConnectionFunction(Object:GetPropertyChangedSignal("Target"), function()
		-- upvalues: Object (copy), UseRefResult (copy), UseStateResult2 (copy), resolveTarget (upval)
		local ResolveTargetResult = resolveTarget(Object)
		UseRefResult.current = ResolveTargetResult
		UseStateResult2(ResolveTargetResult)
	end, { Object })
	UseEventConnectionFunction(Object:GetPropertyChangedSignal("BackgroundColor3"), function()
		-- upvalues: UseStateResult2_1 (copy), Object (copy)
		UseStateResult2_1(Object.BackgroundColor3)
	end, { Object })
	local FontOverride = nil
	
	if FFlagExpChatTextChannelWindowFontOverrideModule then
		local UseStateResult2_2 = nil
		FontOverride, UseStateResult2_2 = ReactModule.useState(function()
			-- upvalues: Object (copy), FFlagExpChatTextChannelWindowFontOverrideModule (upval), resolveFontOverride (upval)
			return resolveFontOverride(Object)
		end)
		UseEventConnectionFunction(Object:GetPropertyChangedSignal("FontFace"), function()
			-- upvalues: UseStateResult2_2 (ref), Object (copy), FFlagExpChatTextChannelWindowFontOverrideModule (upval), resolveFontOverride (upval)
			UseStateResult2_2(resolveFontOverride(Object))
		end, { Object })
		UseEventConnectionFunction(Object:GetPropertyChangedSignal("UseDefaultFont"), function()
			-- upvalues: UseStateResult2_2 (ref), Object (copy), FFlagExpChatTextChannelWindowFontOverrideModule (upval), resolveFontOverride (upval)
			UseStateResult2_2(resolveFontOverride(Object))
		end, { Object })
	end
	local ShowAvatars = false
	
	if FFlagExpChatMessageListInlineMetrics and EngineFeatureTextChannelWindowShowAvatarsModule then
		local UseStateResult2_3 = nil
		ShowAvatars, UseStateResult2_3 = ReactModule.useState(function(): boolean
			-- upvalues: Object (copy), EngineFeatureTextChannelWindowShowAvatarsModule (upval), resolveShowAvatars (upval)
			return resolveShowAvatars(Object)
		end)
		UseEventConnectionFunction(Object:GetPropertyChangedSignal("ShowAvatars"), function()
			-- upvalues: UseStateResult2_3 (ref), Object (copy), EngineFeatureTextChannelWindowShowAvatarsModule (upval)
			UseStateResult2_3(EngineFeatureTextChannelWindowShowAvatarsModule and Object.ShowAvatars == true or false)
		end, { Object })
	end
	return {
		target = UseStateResult,
		backgroundColor = UseStateResult1,
		fontOverride = FontOverride,
		showAvatars = ShowAvatars
	}
end