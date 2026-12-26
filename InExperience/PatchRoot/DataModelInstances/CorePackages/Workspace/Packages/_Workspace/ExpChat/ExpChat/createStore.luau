-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script:FindFirstAncestor("ExpChat").Parent
local ChatModerationStatusHydrationMiddlewareModule = require(Parent.AppChat.ChatModerationStatusHydrationMiddleware)
local ExpChatSharedModule = require(Parent.ExpChatShared)
local RoduxModule = require(Parent.Rodux)
local RaiseActionAsEventMiddleware = ExpChatSharedModule.RaiseActionAsEventMiddleware
local InstallReducerModule = require(script.Parent.installReducer)
local StickyTabMiddlewareModule = require(script.Parent.StickyTabs.stickyTabMiddleware)
local FFlagAppChatReactiveFeatureRestrictions = require(Parent.SharedFlags).FFlagAppChatReactiveFeatureRestrictions
local FFlagExpChatStickyTabs = require(Parent.SharedFlags).FFlagExpChatStickyTabs

return function(p1)
	-- upvalues: FFlagExpChatStickyTabs (copy), RoduxModule (copy), InstallReducerModule (copy), FFlagAppChatReactiveFeatureRestrictions (copy), ChatModerationStatusHydrationMiddlewareModule (copy), RaiseActionAsEventMiddleware (copy), StickyTabMiddlewareModule (copy)
	if FFlagExpChatStickyTabs then
		return RoduxModule.Store.new(InstallReducerModule, p1, if FFlagAppChatReactiveFeatureRestrictions then {
			RoduxModule.thunkMiddleware,
			ChatModerationStatusHydrationMiddlewareModule,
			RaiseActionAsEventMiddleware,
			StickyTabMiddlewareModule
		} else {
			RoduxModule.thunkMiddleware,
			RaiseActionAsEventMiddleware,
			StickyTabMiddlewareModule
		})
	else
		return RoduxModule.Store.new(InstallReducerModule, p1, if FFlagAppChatReactiveFeatureRestrictions then {
			RoduxModule.thunkMiddleware,
			ChatModerationStatusHydrationMiddlewareModule,
			RaiseActionAsEventMiddleware
		} else {
			RoduxModule.thunkMiddleware,
			RaiseActionAsEventMiddleware
		})
	end
end