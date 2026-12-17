local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local FFlagAvatarWorkshopGamepadSupportModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopGamepadSupport)
local WorkshopDialogRegistryModule = require(AvatarWorkshop.Utils.workshopDialogRegistry)
local UseTokensFunction = FoundationModule.Hooks.useTokens
local Toast = FoundationModule.Toast

return function(p1)
	-- upvalues: UseTokensFunction (copy), FFlagAvatarWorkshopGamepadSupportModule (copy), ReactModule (copy), WorkshopDialogRegistryModule (copy), Toast (copy)
	local UseTokensResult = UseTokensFunction()
	local OnDismiss = p1.onDismiss
	local UseRefResult = if FFlagAvatarWorkshopGamepadSupportModule then ReactModule.useRef(nil) else nil
	ReactModule.useEffect(function()
		-- upvalues: FFlagAvatarWorkshopGamepadSupportModule (upval), UseRefResult (copy), OnDismiss (copy), WorkshopDialogRegistryModule (upval)
		if not FFlagAvatarWorkshopGamepadSupportModule or not UseRefResult then
			local DelayedThread = task.delay(5, OnDismiss)
			
			return function()
				-- upvalues: DelayedThread (copy)
				task.cancel(DelayedThread)
			end
		end
		local GuiService = game:GetService("GuiService")
		local DelayedThread1 = nil
		local IsDescendantOf = false
		
		local function _()
			-- upvalues: DelayedThread1 (ref)
			if DelayedThread1 then
				task.cancel(DelayedThread1)
				DelayedThread1 = nil
			end
		end
		
		local function update()
			-- upvalues: GuiService (copy), UseRefResult (upval), IsDescendantOf (ref), DelayedThread1 (ref), OnDismiss (upval)
			local SelectedCoreObject = GuiService.SelectedCoreObject
			local Current = UseRefResult.current
			IsDescendantOf = SelectedCoreObject ~= nil and (Current ~= nil and SelectedCoreObject:IsDescendantOf(Current))
			
			if IsDescendantOf then
				if DelayedThread1 then
					task.cancel(DelayedThread1)
					DelayedThread1 = nil
					
					return
				end
			elseif not DelayedThread1 then
				DelayedThread1 = task.delay(5, OnDismiss)
			end
		end
		
		local SelectedCoreObject = GuiService.SelectedCoreObject
		local Current = UseRefResult.current
		IsDescendantOf = SelectedCoreObject ~= nil and (Current ~= nil and SelectedCoreObject:IsDescendantOf(Current))
		
		if IsDescendantOf then
			if DelayedThread1 then
				task.cancel(DelayedThread1)
				DelayedThread1 = nil
			end
		elseif not DelayedThread1 then
			DelayedThread1 = task.delay(5, OnDismiss)
		end
		local Connection = GuiService:GetPropertyChangedSignal("SelectedCoreObject"):Connect(update)
		
		return function()
			-- upvalues: Connection (copy), DelayedThread1 (ref), IsDescendantOf (ref), WorkshopDialogRegistryModule (upval)
			Connection:Disconnect()
			
			if DelayedThread1 then
				task.cancel(DelayedThread1)
				DelayedThread1 = nil
			end
			if IsDescendantOf then
				task.defer(WorkshopDialogRegistryModule.refresh)
			end
		end
	end, { OnDismiss })
	
	return ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		ZIndex = 10,
		ref = if FFlagAvatarWorkshopGamepadSupportModule then UseRefResult else nil,
		AutomaticSize = Enum.AutomaticSize.Y,
		AnchorPoint = Vector2.new(0.5, 1),
		Position = UDim2.new(0.5, 0, 1, -UseTokensResult.Padding.Large),
		Size = UDim2.new(1, -2 * UseTokensResult.Padding.Large, 0, 0)
	}, {
		MaxWidth = ReactModule.createElement("UISizeConstraint", { MaxSize = Vector2.new(400, 1e999) }),
		Toast = ReactModule.createElement(Toast, {
			title = p1.title,
			actions = p1.actions,
			width = UDim.new(1, 0),
			testId = p1.testId
		})
	})
end