-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local _ = require(script.Parent.Parent.Parent.Types)
local _ = require(script.Parent.Parent.groupMessages)
local UseMessageRowContentsModule = require(script.Parent.Parent.useMessageRowContents)

local function hasIdentity(p1) --[[ Line: 24 | Recovered 3 calls inlined by the compiler ]]
	return p1.message.author ~= nil and p1.groupPosition.isFirst
end

local function renderKeyOf(p1): string --[[ Line: 31 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: hasIdentity (copy)
	return `{hasIdentity(p1)}|{if p1.message.deliveryState == nil then "" else p1.message.deliveryState}`
end

return function(Callback)
	-- upvalues: UseMessageRowContentsModule (copy), ReactModule (copy), SignalsModule (copy), SignalsReactModule (copy), hasIdentity (copy), renderKeyOf (copy)
	local UseMessageRowContentsModuleResult = UseMessageRowContentsModule(Callback)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: Callback (copy), hasIdentity (upval)
		local CallbackResult = Callback(false)
		
		return {
			hasIdentity = hasIdentity(CallbackResult),
			deliveryState = CallbackResult.message.deliveryState
		}
	end, {
		Callback,
		(SignalsReactModule.useSignalState((ReactModule.useMemo(function()
			-- upvalues: SignalsModule (upval), Callback (copy), hasIdentity (upval), renderKeyOf (upval)
			return SignalsModule.createComputed(function(p2): string
				-- upvalues: Callback (upval), hasIdentity (upval), renderKeyOf (upval)
				local CallbackResult = Callback(p2)
				
				return renderKeyOf(CallbackResult)
			end)
		end, { Callback }))))
	})
	
	return {
		hasIdentity = UseMemoResult.hasIdentity,
		getMessageId = UseMessageRowContentsModuleResult.getMessageId,
		getIdentity = UseMessageRowContentsModuleResult.getIdentity,
		contents = UseMessageRowContentsModuleResult.contents,
		deliveryState = UseMemoResult.deliveryState,
		replyText = UseMessageRowContentsModuleResult.replyText
	}
end