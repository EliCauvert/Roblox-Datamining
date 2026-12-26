-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local PeopleReactView = script:FindFirstAncestor("PeopleReactView")
local Parent = PeopleReactView.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local GetScrollingFrameStoreModule = require(PeopleReactView.Stores.GetScrollingFrameStore)
local PopoverSide = FoundationModule.Enums.PopoverSide

local function choosePopoverSideForViewport(p1, p2, Y, NewY, AbsolutePositionY, p3, p4: number, p5: number)
	-- upvalues: PopoverSide (copy)
	if p4 <= 0 then
		return p1
	end
	local A = p4 + p5
	local YDelta = Y - AbsolutePositionY
	local v1 = p3 - NewY
	
	local function spaceFor(Top) --[[ Line: 34 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: PopoverSide (upval), YDelta (copy), v1 (copy)
		return if Top == PopoverSide.Top then YDelta else v1
	end
	
	local function fits(Bottom): boolean --[[ Line: 38 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: PopoverSide (upval), YDelta (copy), v1 (copy), A (copy), spaceFor (copy)
		return A <= spaceFor(Bottom)
	end
	
	local Top = if p2 == nil then p1 else p2
	
	if fits(Top) then
		return Top
	else
		local Bottom = if Top == PopoverSide.Top then PopoverSide.Bottom else PopoverSide.Top
		
		return if fits(Bottom) then Bottom elseif YDelta < v1 then PopoverSide.Bottom else PopoverSide.Top
	end
end

return function(p1, p2, p3, p4, p5)
	-- upvalues: SignalsReactModule (copy), GetScrollingFrameStoreModule (copy), ReactModule (copy), choosePopoverSideForViewport (copy), SignalsModule (copy)
	local UseSignalStateResult = SignalsReactModule.useSignalState(GetScrollingFrameStoreModule)
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), UseStateResult2 (copy), p3 (copy), UseSignalStateResult (copy), choosePopoverSideForViewport (upval), p2 (copy), p4 (copy), p5 (copy), SignalsModule (upval)
		if not p1 then
			UseStateResult2(nil)
			
			return
		end
		local function updateSide()
			-- upvalues: p3 (upval), UseSignalStateResult (upval), UseStateResult2 (upval), choosePopoverSideForViewport (upval), p2 (upval), p4 (upval), p5 (upval)
			local Current = p3.current
			
			if not Current then return end
			local AbsolutePositionY: number = UseSignalStateResult.getAbsolutePositionY(false)
			local AbsoluteSizeY: number = UseSignalStateResult.getAbsoluteSizeY(false)
			
			if not (AbsoluteSizeY <= 0) then
				local Y = Current.AbsolutePosition.Y
				local NewY = Y + Current.AbsoluteSize.Y
				local NewAbsolutePositionY = AbsolutePositionY + AbsoluteSizeY
				UseStateResult2(function(p6)
					-- upvalues: choosePopoverSideForViewport (upval), p2 (upval), Y (copy), NewY (copy), AbsolutePositionY (copy), NewAbsolutePositionY (copy), p4 (upval), p5 (upval)
					return (choosePopoverSideForViewport(p2, p6, Y, NewY, AbsolutePositionY, NewAbsolutePositionY, p4, p5))
				end)
			end
		end
		
		local Effect = SignalsModule.createEffect(function(p6)
			-- upvalues: UseSignalStateResult (upval), updateSide (copy)
			local _ = UseSignalStateResult.getCanvasPositionY(p6)
			local _ = UseSignalStateResult.getAbsolutePositionY(p6)
			local _ = UseSignalStateResult.getAbsoluteSizeY(p6)
			updateSide()
		end)
		local Connections = {}
		
		if p3.current then
			table.insert(Connections, p3.current:GetPropertyChangedSignal("AbsolutePosition"):Connect(updateSide))
			table.insert(Connections, p3.current:GetPropertyChangedSignal("AbsoluteSize"):Connect(updateSide))
		end
		return function()
			-- upvalues: Effect (copy), Connections (copy)
			Effect()
			
			for _, Connection in Connections do
				Connection:Disconnect()
			end
		end
	end, {
		p1,
		p2,
		p4,
		p5,
		UseSignalStateResult
	})
	
	return p1 and UseStateResult or p2
end