local Parent = script:FindFirstAncestor("MockNotification").Parent
local CreateChildrenModule = require(Parent.MarginFixture.createChildren)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local PublishDisplayMessageModule = require(script.Parent.publishDisplayMessage)

local function displayMessage(NotificationName, Text, p1)
	local VisualItems = {
		{
			textBody = {
				title = { text = Text },
				label = { text = "this is a label" },
				eventName = "mockBodyTapped",
				actions = {},
				visualItemType = "textBody"
			}
		}
	}
	local P2 = p1 or {}
	for _, value in P2 do
		table.insert(VisualItems, {
			button = {
				label = { text = value.label },
				buttonStyle = value.style,
				eventName = if value.dismiss then nil else "mockButtonClicked",
				actions = if value.dismiss then { { actionType = "dismiss" } } else {},
				visualItemType = "button"
			}
		})
	end
	return {
		deliverTimestamp = DateTime.now().UnixTimestampMillis,
		notificationReceivedTimestampMs = DateTime.now().UnixTimestampMillis,
		content = {
			notificationType = "MockNotification",
			currentState = "initial",
			priority = 1,
			minVersion = 1,
			id = NotificationName,
			clientEventsPayload = {
				sender_userid = "0",
				place_id = "0",
				trigger = "mock",
				is_launch_data_provided = "false"
			},
			states = {
				initial = {
					name = "initial",
					layoutKey = "default",
					timeOnScreenMs = 5000,
					visualItems = VisualItems
				}
			}
		}
	}
end

return function(p2)
	-- upvalues: PublishDisplayMessageModule (copy), displayMessage (copy), CreateChildrenModule (copy), GetRuntimeHostFunction (copy)
	local Count = 0
	
	local function _(p3, p4)
		-- upvalues: Count (ref), PublishDisplayMessageModule (upval), displayMessage (upval)
		Count += 1
		PublishDisplayMessageModule((displayMessage(`mock-notification-{Count}`, p3, p4)))
	end
	
	local List = {}
	p2.scope.onDispose(function()
		-- upvalues: List (copy)
		for _, value in List do
			value()
		end
		table.clear(List)
	end)
	local ChildrenModule = CreateChildrenModule(p2)
	
	return {
		marginPopover = ChildrenModule.popover,
		marginMenu = ChildrenModule.menu,
		onShowNotification = function()
			-- upvalues: Count (ref), PublishDisplayMessageModule (upval), displayMessage (upval)
			Count += 1
			PublishDisplayMessageModule((displayMessage(`mock-notification-{Count}`, "this is a title", nil)))
		end,
		onShowTwo = function()
			-- upvalues: Count (ref), PublishDisplayMessageModule (upval), displayMessage (upval)
			Count += 1
			PublishDisplayMessageModule((displayMessage(`mock-notification-{Count}`, "First", nil)))
			Count += 1
			PublishDisplayMessageModule((displayMessage(`mock-notification-{Count}`, "Second", nil)))
		end,
		onShowWithActions = function()
			-- upvalues: Count (ref), PublishDisplayMessageModule (upval), displayMessage (upval)
			Count += 1
			PublishDisplayMessageModule((displayMessage(`mock-notification-{Count}`, "this is a title", {
				{ label = "this is a mock button", style = "Growth" },
				{ label = "Dismiss", style = "Secondary", dismiss = true }
			})))
		end,
		onShowWithSnackbar = function()
			-- upvalues: GetRuntimeHostFunction (upval), Count (ref), PublishDisplayMessageModule (upval), displayMessage (upval)
			GetRuntimeHostFunction().showSnackbar({ title = "Saved", isLocalized = true })
			Count += 1
			PublishDisplayMessageModule((displayMessage(`mock-notification-{Count}`, "this is a title", nil)))
		end,
		onShowOverDialog = function()
			-- upvalues: GetRuntimeHostFunction (upval), List (copy), Count (ref), PublishDisplayMessageModule (upval), displayMessage (upval)
			local RuntimeHost = GetRuntimeHostFunction()
			local Callback = nil
			
			local function closeModal()
				-- upvalues: Callback (ref)
				if Callback then
					Callback()
				end
			end
			
			Callback = RuntimeHost.showDialog({
				title = "A Dialog under the Notification",
				body = "The Notification draws above this Dialog and its scrim.",
				isLocalized = true,
				actions = {
					{
						text = "Confirm",
						variant = "Emphasis",
						onActivated = closeModal
					},
					{
						text = "Cancel",
						variant = "Standard",
						onActivated = closeModal
					}
				},
				onDismiss = closeModal
			})
			table.insert(List, closeModal)
			Count += 1
			PublishDisplayMessageModule((displayMessage(`mock-notification-{Count}`, "this is a title", nil)))
		end
	}
end