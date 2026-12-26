-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local RoduxModule = require(Parent.Rodux)
local Dictionary = require(Parent.llama).Dictionary
local ExpChatSharedModule = require(Parent.ExpChatShared)
local Actions = ExpChat.Actions
local AdorneeAddedModule = require(Actions.AdorneeAdded)
local PlayerRemoved = ExpChatSharedModule.Actions.PlayerRemoved
local HumanoidDiedModule = require(Actions.HumanoidDied)

local function findFirstChildByNameAndClass(Character, Name, ClassName)
	for _, Child in ipairs(Character:GetChildren()) do
		if Child.Name == Name and Child:IsA(ClassName) then
			return Child
		end
	end
	return nil
end

return RoduxModule.createReducer({}, {
	[AdorneeAddedModule.name] = function(p1, p2)
		-- upvalues: findFirstChildByNameAndClass (copy), Dictionary (copy)
		local Head = findFirstChildByNameAndClass(p2.character, "Head", "BasePart")
		
		return Dictionary.join(p1, {
			[p2.userId] = if p2.humanoid.Health == 0 then Head else p2.character
		})
	end,
	[HumanoidDiedModule.name] = function(p1, p2)
		-- upvalues: findFirstChildByNameAndClass (copy), Dictionary (copy)
		local v1 = p1[p2.userId]
		local Head = if v1 then findFirstChildByNameAndClass(v1, "Head", "BasePart") or v1 else nil
		
		return Dictionary.join(p1, { [p2.userId] = Head })
	end,
	[PlayerRemoved.name] = function(p1, p2)
		-- upvalues: Dictionary (copy)
		return Dictionary.removeKey(p1, p2.userId)
	end
})