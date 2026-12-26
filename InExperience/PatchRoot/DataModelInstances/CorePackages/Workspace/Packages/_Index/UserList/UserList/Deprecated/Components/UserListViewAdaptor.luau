-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local UserList = script:FindFirstAncestor("UserList")
local Parent = UserList.Parent
local ReactModule = require(Parent.React)
local UserListPeekViewModule = require(script.Parent.UserListPeekView)
local AppFormFactor = require(UserList.Common.Enums).AppFormFactor
local View = require(Parent.Foundation).View
local UseListFormFactorModule = require(UserList.Hooks.useListFormFactor)
local _ = require(UserList.Common.Types)
local Config = {
	position = UDim2.fromScale(0, 0),
	size = UDim2.fromScale(1, 1),
	anchorPoint = Vector2.new(0, 0)
}

return function(p1)
	-- upvalues: UseListFormFactorModule (copy), AppFormFactor (copy), ReactModule (copy), Config (copy), View (copy), UserListPeekViewModule (copy)
	local UseListFormFactorModuleResult = UseListFormFactorModule()
	local IsFormFactorMatch = UseListFormFactorModuleResult.formFactor == AppFormFactor.Compact
	local HasWideModePeekViewLayout: boolean = not IsFormFactorMatch and p1.wideModePeekViewLayout ~= nil
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: HasWideModePeekViewLayout (copy), p1 (copy), Config (upval)
		return if HasWideModePeekViewLayout then p1.wideModePeekViewLayout else Config
	end, {
		UseListFormFactorModuleResult.formFactor,
		p1.wideModePeekViewLayout
	})
	
	if IsFormFactorMatch or HasWideModePeekViewLayout then
		return ReactModule.createElement(View, {
			Size = UseMemoResult.size,
			Position = UseMemoResult.position,
			AnchorPoint = UseMemoResult.anchorPoint
		}, {
			UserListPeekView = ReactModule.createElement(UserListPeekViewModule, {
				users = p1.users,
				title = p1.title,
				onLoadMore = p1.onLoadMore,
				onUserSelected = p1.onUserSelected,
				hasMore = p1.hasMore
			})
		})
	else
		return nil
	end
end