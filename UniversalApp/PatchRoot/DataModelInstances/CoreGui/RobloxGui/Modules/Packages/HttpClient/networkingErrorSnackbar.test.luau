local JestGlobalsModule = require(script:FindFirstAncestor("HttpClient").Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local NetworkingErrorSnackbarModule = require(script.Parent.networkingErrorSnackbar)

local function _(p1)
	-- upvalues: NetworkingErrorSnackbarModule (copy)
	local NetworkingErrorSnackbarModuleResult = NetworkingErrorSnackbarModule(p1)
	
	return if NetworkingErrorSnackbarModuleResult then NetworkingErrorSnackbarModuleResult.title else nil
end

local _ = function(StatusCode, HttpError, p1)
	return {
		statusCode = StatusCode,
		headers = {},
		responseBody = p1 or "",
		httpError = HttpError
	}
end

DescribeFunction("networkingErrorSnackbar", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), NetworkingErrorSnackbarModule (copy)
	ItFunction("SHOULD show no connection for a transport failure of a connection kind", function()
		-- upvalues: ExpectFunction (upval), NetworkingErrorSnackbarModule (upval)
		for _, HttpError in {
			Enum.HttpError.DnsResolve,
			Enum.HttpError.ConnectFail,
			Enum.HttpError.NetFail,
			Enum.HttpError.SslConnectFail
		} do
			local NetworkingErrorSnackbarModuleResult = NetworkingErrorSnackbarModule({ errorMessage = "offline", httpError = HttpError })
			ExpectFunction(if NetworkingErrorSnackbarModuleResult then NetworkingErrorSnackbarModuleResult.title else nil).toBe("Feature.Toast.NetworkingError.UnableToConnect")
		end
	end)
	ItFunction("SHOULD show a timeout for a transport failure that timed out", function()
		-- upvalues: ExpectFunction (upval), NetworkingErrorSnackbarModule (upval)
		local NetworkingErrorSnackbarModuleResult = NetworkingErrorSnackbarModule({
			errorMessage = "timed out",
			httpError = Enum.HttpError.TimedOut
		})
		ExpectFunction(if NetworkingErrorSnackbarModuleResult then NetworkingErrorSnackbarModuleResult.title else nil).toBe("Feature.Toast.NetworkingError.Timeout")
	end)
	ItFunction("SHOULD show nothing for an aborted request", function()
		-- upvalues: ExpectFunction (upval), NetworkingErrorSnackbarModule (upval)
		ExpectFunction(NetworkingErrorSnackbarModule({
			errorMessage = "aborted",
			httpError = Enum.HttpError.Aborted
		})).toBeNil()
		ExpectFunction(NetworkingErrorSnackbarModule({
			response = {
				statusCode = 0,
				responseBody = "",
				headers = {},
				httpError = Enum.HttpError.Aborted
			}
		})).toBeNil()
	end)
	ItFunction("SHOULD read the kind a response carries as it reads a failure's", function()
		-- upvalues: ExpectFunction (upval), NetworkingErrorSnackbarModule (upval)
		local NetworkingErrorSnackbarModuleResult = NetworkingErrorSnackbarModule({
			response = {
				statusCode = 0,
				responseBody = "",
				headers = {},
				httpError = Enum.HttpError.ConnectFail
			}
		})
		ExpectFunction(if NetworkingErrorSnackbarModuleResult then NetworkingErrorSnackbarModuleResult.title else nil).toBe("Feature.Toast.NetworkingError.UnableToConnect")
		local NetworkingErrorSnackbarModuleResult1 = NetworkingErrorSnackbarModule({
			response = {
				statusCode = 503,
				responseBody = "",
				headers = {},
				httpError = Enum.HttpError.TimedOut
			}
		})
		ExpectFunction(if NetworkingErrorSnackbarModuleResult1 then NetworkingErrorSnackbarModuleResult1.title else nil).toBe("Feature.Toast.NetworkingError.Timeout")
	end)
	ItFunction("SHOULD map the status only under kind OK or no kind, and show SomethingIsWrong otherwise", function()
		-- upvalues: ExpectFunction (upval), NetworkingErrorSnackbarModule (upval)
		local NetworkingErrorSnackbarModuleResult = NetworkingErrorSnackbarModule({
			response = {
				statusCode = 404,
				responseBody = "",
				headers = {},
				httpError = Enum.HttpError.OK
			}
		})
		ExpectFunction(if NetworkingErrorSnackbarModuleResult then NetworkingErrorSnackbarModuleResult.title else nil).toBe("Feature.Toast.NetworkingError.NotFound")
		local NetworkingErrorSnackbarModuleResult1 = NetworkingErrorSnackbarModule({
			response = {
				statusCode = 503,
				responseBody = "",
				httpError = nil,
				headers = {}
			}
		})
		ExpectFunction(if NetworkingErrorSnackbarModuleResult1 then NetworkingErrorSnackbarModuleResult1.title else nil).toBe("Feature.Toast.NetworkingError.ServiceUnavailable")
		local NetworkingErrorSnackbarModuleResult2 = NetworkingErrorSnackbarModule({
			response = {
				statusCode = 418,
				responseBody = "",
				headers = {},
				httpError = Enum.HttpError.OK
			}
		})
		ExpectFunction(if NetworkingErrorSnackbarModuleResult2 then NetworkingErrorSnackbarModuleResult2.title else nil).toBe("Feature.Toast.NetworkingError.SomethingIsWrong")
		local NetworkingErrorSnackbarModuleResult3 = NetworkingErrorSnackbarModule({
			response = {
				statusCode = 404,
				responseBody = "",
				headers = {},
				httpError = Enum.HttpError.Unknown
			}
		})
		ExpectFunction(if NetworkingErrorSnackbarModuleResult3 then NetworkingErrorSnackbarModuleResult3.title else nil).toBe("Feature.Toast.NetworkingError.SomethingIsWrong")
		local NetworkingErrorSnackbarModuleResult4 = NetworkingErrorSnackbarModule({ errorMessage = "failed" })
		ExpectFunction(if NetworkingErrorSnackbarModuleResult4 then NetworkingErrorSnackbarModuleResult4.title else nil).toBe("Feature.Toast.NetworkingError.SomethingIsWrong")
		local NetworkingErrorSnackbarModuleResult5 = NetworkingErrorSnackbarModule(nil)
		ExpectFunction(if NetworkingErrorSnackbarModuleResult5 then NetworkingErrorSnackbarModuleResult5.title else nil).toBe("Feature.Toast.NetworkingError.SomethingIsWrong")
	end)
	ItFunction("SHOULD show the response's user-facing message before any kind", function()
		-- upvalues: NetworkingErrorSnackbarModule (upval), ExpectFunction (upval)
		ExpectFunction((NetworkingErrorSnackbarModule({
			response = {
				statusCode = 400,
				responseBody = "{\"errors\":[{\"userFacingMessage\":\"Nope\"}]}",
				headers = {},
				httpError = Enum.HttpError.OK
			}
		}))).toEqual({ title = "Nope", isLocalized = true })
	end)
end)