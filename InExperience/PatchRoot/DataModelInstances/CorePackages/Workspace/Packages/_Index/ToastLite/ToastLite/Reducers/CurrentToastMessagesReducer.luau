-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local Parent = script:FindFirstAncestor("ToastLite").Parent
local CryoModule = require(Parent.Cryo)
local RoduxModule = require(Parent.Rodux)
local ToastRoduxModule = require(Parent.ToastRodux)

local function messagesAreEqual(p1, p2): boolean
	return p1.toastTitle == p2.toastTitle and p1.toastSubtitle == p2.toastSubtitle and p1.toastType == p2.toastType
end

local function messageIsAlreadyPresent(List, p1): boolean
	for _, Value in ipairs(List) do
		if Value.toastTitle == p1.toastTitle and (Value.toastSubtitle == p1.toastSubtitle and Value.toastType == p1.toastType) then
			return true
		end
	end
	return false
end

local SequenceNumber = 0

return RoduxModule.createReducer({}, {
	[ToastRoduxModule.Actions.SetCurrentToastMessage.name] = function(List, p2)
		-- upvalues: CryoModule (copy), SequenceNumber (ref)
		local JoinResult = CryoModule.Dictionary.join(p2.toastMessage, { sequenceNumber = SequenceNumber })
		SequenceNumber += 1
		local Flag = false
		
		for _, Value in ipairs(List) do
			if Value.toastTitle == JoinResult.toastTitle and (Value.toastSubtitle == JoinResult.toastSubtitle and Value.toastType == JoinResult.toastType) then
				Flag = true
				break
			end
		end
		if Flag then
			return List
		else
			return CryoModule.List.join(List, { JoinResult })
		end
	end,
	[ToastRoduxModule.Actions.RemoveCurrentToastMessage.name] = function(p3, _)
		-- upvalues: CryoModule (copy)
		if #p3 == 0 then
			return p3
		else
			return CryoModule.List.removeIndex(p3, 1)
		end
	end,
	[ToastRoduxModule.Actions.RemoveAllToastMessages.name] = function(_, _)
		return {}
	end
})