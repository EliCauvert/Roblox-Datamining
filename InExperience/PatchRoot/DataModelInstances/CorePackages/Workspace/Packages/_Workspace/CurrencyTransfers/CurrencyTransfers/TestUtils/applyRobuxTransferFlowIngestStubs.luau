-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local TransferDirectionModule = require(CurrencyTransfers.Enums.TransferDirection)
local PromptStateModule = require(CurrencyTransfers.Enums.PromptState)

return function(p1, p2)
	-- upvalues: TransferDirectionModule (copy), PromptStateModule (copy)
	local Direction = if p2 and p2.direction ~= nil then p2.direction else TransferDirectionModule.Send
	
	local function stubIfNil(Key, p3) --[[ Line: 18 | Recovered 15 calls inlined by the compiler ]]
		-- upvalues: p1 (copy)
		if p1[Key] == nil then
			p1[Key] = p3
		end
	end
	
	local function v5()
		-- upvalues: Direction (copy)
		return Direction
	end
	
	
	stubIfNil("getDirection", v5)
	local function v6()
		return nil
	end
	
	
	stubIfNil("getRecipient", v6)
	local function v7(): number
		return 0
	end
	
	
	stubIfNil("getRecipientUserId", v7)
	local function v8()
		return nil
	end
	
	
	stubIfNil("getSender", v8)
	local function v9()
		return nil
	end
	
	
	stubIfNil("getTransferRequestId", v9)
	local function v10()
		return nil
	end
	
	
	stubIfNil("getSelectedAmount", v10)
	local function v11()
		return nil
	end
	
	
	stubIfNil("getRobuxTransfer", v11)
	local function v12()
		return nil
	end
	
	
	stubIfNil("getTransferOrigination", v12)
	local function getUnspecified()
		-- upvalues: PromptStateModule (upval)
		return PromptStateModule.Unspecified
	end
	
	
	stubIfNil("getPromptState", getUnspecified)
	local function v14(): string
		return ""
	end
	
	
	stubIfNil("getTransferClientSessionId", v14)
	local function v15(): boolean
		return false
	end
	
	
	stubIfNil("getBalanceReceivedFromApi", v15)
	local function v16(): number
		return 0
	end
	
	
	stubIfNil("getRobuxBalanceAmount", v16)
	local function v17()
		return nil
	end
	
	
	stubIfNil("getNetworkImpl", v17)
	local function v18()
		return nil
	end
	
	
	stubIfNil("triggerOnPromptOptimisticHide", v18)
	local function v19()
		return nil
	end
	
	
	stubIfNil("triggerOnPromptDismissCommitted", v19)
end