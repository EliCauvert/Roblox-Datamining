-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local PeopleReactView = script:FindFirstAncestor("PeopleReactView")
local Parent = PeopleReactView.Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local GetScrollingFrameStoreModule = require(PeopleReactView.Stores.GetScrollingFrameStore)

local function isGuiObjectOutOfScrollingFrameView(Y, Y1, AbsolutePositionY, AbsoluteSizeY): boolean --[[ Line: 10 | Recovered 1 call inlined by the compiler ]]
	return Y + Y1 < AbsolutePositionY or AbsolutePositionY + AbsoluteSizeY < Y
end

return function(p1, Callback, p2)
	-- upvalues: SignalsReactModule (copy), GetScrollingFrameStoreModule (copy), ReactModule (copy), SignalsModule (copy), isGuiObjectOutOfScrollingFrameView (copy)
	local UseSignalStateResult = SignalsReactModule.useSignalState(GetScrollingFrameStoreModule)
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), p2 (copy), UseSignalStateResult (copy), Callback (copy), SignalsModule (upval), isGuiObjectOutOfScrollingFrameView (upval)
		if not p1 then return end
		local Flag = false
		
		local function dismissIfOutOfView()
			-- upvalues: Flag (ref), p2 (upval), UseSignalStateResult (upval), Callback (upval), isGuiObjectOutOfScrollingFrameView (upval)
			if Flag then return end
			local Current = p2.current
			
			if not Current then return end
			local AbsoluteSizeY: number = UseSignalStateResult.getAbsoluteSizeY(false)
			
			if AbsoluteSizeY <= 0 then return end
			local Y = Current.AbsolutePosition.Y
			local Y1 = Current.AbsoluteSize.Y
			local AbsolutePositionY: number = UseSignalStateResult.getAbsolutePositionY(false)
			
			if isGuiObjectOutOfScrollingFrameView(Y, Y1, AbsolutePositionY, AbsoluteSizeY) then
				Flag = true
				Callback()
			end
		end
		
		local Effect = SignalsModule.createEffect(function(p3)
			-- upvalues: UseSignalStateResult (upval), dismissIfOutOfView (copy)
			local _ = UseSignalStateResult.getCanvasPositionY(p3)
			local _ = UseSignalStateResult.getAbsolutePositionY(p3)
			local _ = UseSignalStateResult.getAbsoluteSizeY(p3)
			dismissIfOutOfView()
		end)
		local Connection = if p2.current then p2.current:GetPropertyChangedSignal("AbsolutePosition"):Connect(dismissIfOutOfView) else nil
		
		return function()
			-- upvalues: Effect (copy), Connection (ref)
			Effect()
			
			if Connection then
				Connection:Disconnect()
			end
		end
	end, { p1, Callback, UseSignalStateResult })
end