-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script:FindFirstAncestor("SduiSharedUtilities").Parent
local CollectionService = game:GetService("CollectionService")
local ReactModule = require(Parent.React)
local ReactFocusNavigationModule = require(Parent.ReactFocusNavigation)
local SduiFocusTagsModule = require(script.Parent.SduiFocusTags)

return function(p1, p2, p3)
	-- upvalues: ReactModule (copy), CollectionService (copy), SduiFocusTagsModule (copy), ReactFocusNavigationModule (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(true)
	ReactModule.useEffect(function()
		-- upvalues: CollectionService (upval), SduiFocusTagsModule (upval), p1 (copy), UseStateResult2 (copy)
		local function updateSuppression()
			-- upvalues: CollectionService (upval), SduiFocusTagsModule (upval), p1 (upval), UseStateResult2 (upval)
			local Flag = false
			
			for _, Value in CollectionService:GetTagged(SduiFocusTagsModule.SuppressBindings) do
				if p1.current and Value:IsDescendantOf(p1.current) then
					Flag = true
					break
				end
			end
			UseStateResult2(not Flag)
		end
		
		updateSuppression()
		local Connection = CollectionService:GetInstanceAddedSignal(SduiFocusTagsModule.SuppressBindings):Connect(updateSuppression)
		local Connection1 = CollectionService:GetInstanceRemovedSignal(SduiFocusTagsModule.SuppressBindings):Connect(updateSuppression)
		
		return function()
			-- upvalues: Connection (copy), Connection1 (copy)
			Connection:Disconnect()
			Connection1:Disconnect()
		end
	end, { p1 })
	
	return (ReactFocusNavigationModule.useEventHandlerMap(if UseStateResult then p3 else {}, (ReactFocusNavigationModule.useEventMap(if UseStateResult then p2 else {}, (ReactModule.useRef(nil))))))
end