local Parent = script:FindFirstAncestor("SduiVerticalFeed").Parent
local RealItemCountFunction = require(Parent.SduiBuilder.SduiPlaceholderConfig).realItemCount
local SignalsModule = require(Parent.Signals)
local Frozen = table.freeze({})

local function _(p1, p2): number
	local NumberOfRowsGetterFunction = p1.numberOfRowsGetter
	
	if NumberOfRowsGetterFunction ~= nil then
		local NumberOfRowsGetterResult: number = NumberOfRowsGetterFunction(p2)
		
		if NumberOfRowsGetterResult > 0 then
			return NumberOfRowsGetterResult
		end
	end
	return 1
end

local function rowCountsEqual(p1, p2): boolean
	if #p1 ~= #p2 then
		return false
	end
	for i = 1, #p1 do
		if p1[i] ~= p2[i] then
			return false
		end
	end
	return true
end

return function()
	-- upvalues: SignalsModule (copy), Frozen (copy), rowCountsEqual (copy), RealItemCountFunction (copy)
	local Callback1 = nil
	local Callback = nil
	
	local function _()
		-- upvalues: Callback1 (ref), Callback (ref), SignalsModule (upval)
		if Callback1 == nil or Callback == nil then
			Callback1, Callback = SignalsModule.createSignal(0)
		end
		return Callback1, Callback
	end
	
	return {
		getItemRowCounts = function(Callback1, Callback)
			-- upvalues: SignalsModule (upval), Frozen (upval), rowCountsEqual (upval)
			local Signal = SignalsModule.createSignal(false)
			
			return SignalsModule.createComputed(function(p3)
				-- upvalues: Signal (copy), Callback (copy), Frozen (upval), Callback1 (copy)
				Signal(p3)
				
				if not Callback(p3) then
					return Frozen
				end
				local CallbackResult = Callback1(p3)
				local Buffer = table.create(if CallbackResult then #CallbackResult else 0, 1)
				
				if CallbackResult then
					for i, value in CallbackResult do
						local NumberOfRowsGetterFunction = value.numberOfRowsGetter
						local v1 = nil
						
						if NumberOfRowsGetterFunction ~= nil then
							local NumberOfRowsGetterResult: number = NumberOfRowsGetterFunction(p3)
							
							if NumberOfRowsGetterResult > 0 then
								v1 = NumberOfRowsGetterResult
								Buffer[i] = v1
								continue
							end
						end
						v1 = 1
					end
				end
				return Buffer
			end, rowCountsEqual)
		end,
		getRealItemCount = function(Callback)
			-- upvalues: RealItemCountFunction (upval)
			return function(p3)
				-- upvalues: Callback (copy), RealItemCountFunction (upval)
				local CallbackResult = Callback(p3)
				
				return if CallbackResult then RealItemCountFunction(CallbackResult) else 0
			end
		end,
		getRefreshCount = function(p3)
			-- upvalues: Callback1 (ref), Callback (ref), SignalsModule (upval)
			if Callback1 == nil or Callback == nil then
				Callback1, Callback = SignalsModule.createSignal(0)
			end
			return Callback1(p3)
		end,
		setRefreshCount = function(p3)
			-- upvalues: Callback1 (ref), Callback (ref), SignalsModule (upval)
			if Callback1 == nil or Callback == nil then
				Callback1, Callback = SignalsModule.createSignal(0)
			end
			Callback(p3)
		end
	}
end