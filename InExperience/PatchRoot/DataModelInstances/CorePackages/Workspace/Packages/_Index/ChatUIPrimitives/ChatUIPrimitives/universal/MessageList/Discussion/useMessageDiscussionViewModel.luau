-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local _ = require(script.Parent.Parent.Parent.Types)
local _ = require(script.Parent.Parent.groupMessages)
local UseMessageRowContentsModule = require(script.Parent.Parent.useMessageRowContents)

local function renderKeyOf(p1): string --[[ Line: 24 | Recovered 1 call inlined by the compiler ]]
	local Author = p1.message.author
	
	return `{p1.groupPosition.isFirst}|{if Author == nil then "" else Author.userId}`
end

return function(Callback)
	-- upvalues: UseMessageRowContentsModule (copy), ReactModule (copy), SignalsModule (copy), SignalsReactModule (copy), renderKeyOf (copy)
	local UseMessageRowContentsModuleResult = UseMessageRowContentsModule(Callback)
	local UseSignalStateResult = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), Callback (copy), renderKeyOf (upval)
		return SignalsModule.createComputed(function(p2): string
			-- upvalues: Callback (upval), renderKeyOf (upval)
			local CallbackResult = Callback(p2)
			
			return renderKeyOf(CallbackResult)
		end)
	end, { Callback })))
	
	return {
		showIdentity = ReactModule.useMemo(function()
			-- upvalues: Callback (copy)
			local CallbackResult = Callback(false)
			
			return {
				showIdentity = CallbackResult.groupPosition.isFirst and CallbackResult.message.author ~= nil
			}
		end, { Callback, UseSignalStateResult }).showIdentity,
		getMessageId = UseMessageRowContentsModuleResult.getMessageId,
		getIdentity = UseMessageRowContentsModuleResult.getIdentity,
		getSentAtUnixMilliseconds = ReactModule.useMemo(function()
			-- upvalues: SignalsModule (upval), Callback (copy)
			return SignalsModule.createComputed(function(p2)
				-- upvalues: Callback (upval)
				return Callback(p2).message.sentAtUnixMilliseconds
			end)
		end, { Callback }),
		contents = UseMessageRowContentsModuleResult.contents
	}
end