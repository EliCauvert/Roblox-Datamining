-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local ReactModule = require(Parent.React)
local RoactUtilsModule = require(Parent.RoactUtils)
local EnteredChatFromEntryPointModule = require(AppChat.Actions.EnteredChatFromEntryPoint)
local SetAppChatVisibleFunction = require(AppChat.App.AppChatVisible).setAppChatVisible
local ParentContainerContextModule = require(AppChat.Contexts.ParentContainer.ParentContainerContext)
local UseDispatchFunction = RoactUtilsModule.Hooks.RoactRodux.useDispatch

return function()
	-- upvalues: ReactModule (copy), ParentContainerContextModule (copy), UseDispatchFunction (copy), SetAppChatVisibleFunction (copy), EnteredChatFromEntryPointModule (copy)
	local UseContextResult = ReactModule.useContext(ParentContainerContextModule)
	local VisibilitySignal = UseContextResult.visibilitySignal
	local GetShouldSetAppChatVisibleFunction = UseContextResult.getShouldSetAppChatVisible
	local EntryPoint = UseContextResult.entryPoint
	local UseDispatchResult = UseDispatchFunction()
	ReactModule.useEffect(function()
		-- upvalues: VisibilitySignal (copy), GetShouldSetAppChatVisibleFunction (copy), SetAppChatVisibleFunction (upval), EntryPoint (copy), UseDispatchResult (copy), EnteredChatFromEntryPointModule (upval)
		local Connection = nil
		Connection = VisibilitySignal:connect(function(p1, p2)
			-- upvalues: GetShouldSetAppChatVisibleFunction (upval), SetAppChatVisibleFunction (upval), EntryPoint (upval), UseDispatchResult (upval), EnteredChatFromEntryPointModule (upval)
			if GetShouldSetAppChatVisibleFunction(p1) then
				SetAppChatVisibleFunction(true)
				UseDispatchResult(EnteredChatFromEntryPointModule(p2 or EntryPoint))
			else
				SetAppChatVisibleFunction(false)
			end
		end)
		
		return function()
			-- upvalues: Connection (ref)
			if Connection then
				Connection:disconnect()
			end
		end
	end, {
		SetAppChatVisibleFunction,
		UseDispatchResult,
		VisibilitySignal,
		GetShouldSetAppChatVisibleFunction,
		EntryPoint
	})
end