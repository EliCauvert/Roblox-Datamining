-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script:FindFirstAncestor("AppChat").Parent
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local ViewRecyclerModule = require(Parent.ViewRecycler)
local MessageRowModule = require(script.Parent.MessageRow)

return {
	MessageRowType = ViewRecyclerModule.createRecyclableView(function(p1)
		-- upvalues: SignalsReactModule (copy), ReactModule (copy), MessageRowModule (copy)
		local UseSignalStateResult = SignalsReactModule.useSignalState(p1.itemSignal)
		
		return ReactModule.createElement(MessageRowModule, {
			key = UseSignalStateResult.stable_key,
			item = UseSignalStateResult
		})
	end, {
		readiness = ViewRecyclerModule.RecyclableViewReadiness.ReadyOnCommit
	}),
	EndSpacerItem = ViewRecyclerModule.createPinnedItem({
		key = "EndSpacer",
		value = {},
		itemType = ViewRecyclerModule.createRecyclableView(function()
			-- upvalues: ReactModule (copy)
			return ReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, 10)
			})
		end)
	})
}