local Parent = script:FindFirstAncestor("Components").Parent.Parent
local CreateTetheredRevealModule = require(Parent.PageRuntime.createTetheredReveal)
local TextWidthModule = require(Parent.LayoutCore.textWidth)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local GetStoreModule = require(Parent.DesignTokens.getStore)

return function(p1)
	-- upvalues: GetRuntimeHostFunction (copy), GetStoreModule (copy), TextWidthModule (copy), CreateTetheredRevealModule (copy)
	local DisplayStore = GetRuntimeHostFunction().getDisplayStore()
	local StoreModule = GetStoreModule()
	
	local function v6(p2)
		-- upvalues: StoreModule (copy), DisplayStore (copy)
		local Tokens = StoreModule.getTokens(p2)
		local Typography = Tokens.Typography
		
		return {
			captionMedium = Typography.CaptionMedium,
			bodySmall = Typography.BodySmall,
			paddingXWithText = Tokens.Size.Size_200,
			paddingXWithoutText = Tokens.Size.Size_150,
			maxWidth = 240 * DisplayStore.getPlatformScale(p2)
		}
	end
	
	local function _(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).text or ""
	end
	
	local _ = function(p2)
		-- upvalues: v6 (copy), p1 (copy)
		local v1 = v6(p2)
		
		return v1.maxWidth - 2 * (if (p1.inputs(p2).text or "") == "" then v1.paddingXWithoutText else v1.paddingXWithText)
	end
	
	return {
		content = p1.inputs,
		mode = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).mode
		end,
		contentWidth = function(p2): number
			-- upvalues: v6 (copy), p1 (copy), TextWidthModule (upval)
			local v1 = v6(p2)
			local Text = p1.inputs(p2).text or ""
			local v2 = v6(p2)
			local MaxWidthDelta = v2.maxWidth - 2 * (if (p1.inputs(p2).text or "") == "" then v2.paddingXWithoutText else v2.paddingXWithText)
			
			return (math.max(math.ceil(TextWidthModule(p1.inputs(p2).title, if Text == "" then v1.bodySmall else v1.captionMedium, MaxWidthDelta) or MaxWidthDelta), (math.ceil(TextWidthModule(Text, v1.bodySmall, MaxWidthDelta) or MaxWidthDelta))))
		end,
		onClose = function()
			-- upvalues: p1 (copy)
			p1.peekInputs().onClose()
		end,
		onTetheredRef = CreateTetheredRevealModule(p1.scope, p1.peekInputs().controller)
	}
end