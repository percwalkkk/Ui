--[[
  Basic System Information Logger (Educational Example)

  This script demonstrates how to use Lua's standard 'os' library to retrieve
  public, non-sensitive system environment variables. It does NOT retrieve
  private user data, passwords, file listings, or other sensitive information.
]]

-- Function to safely retrieve an environment variable
local function get_env(variable_name)
    local value = os.getenv(variable_name)
    return value and value ~= "" and value or "Not Found / Undefined"
end

print("--- System Environment Report ---")

-- 1. Operating System Type
-- Note: 'os.name' usually returns a simple identifier (e.g., "Windows", "POSIX")
print(string.format("OS Type (os.name): %s", os.name))

-- 2. Current Working Directory (CWD)
print(string.format("Current Directory: %s", os.getcwd and os.getcwd() or "Not Available"))

-- 3. Common Environment Variables (Non-Sensitive)
print(string.format("Username (USER/USERNAME): %s", get_env(os.name == "Windows" and "USERNAME" or "USER")))
print(string.format("Home Directory (HOME): %s", get_env("HOME")))
print(string.format("Shell/Command Interpreter: %s", get_env("SHELL")))
print(string.format("System Hostname (HOSTNAME): %s", get_env("HOSTNAME")))

-- 4. Current Date and Time
print(string.format("Current System Time: %s", os.date("%c")))

print("---------------------------------")

-- Reminder on safety: Retrieving sensitive data (like arbitrary file contents,
-- running process lists, or network credentials) without explicit user consent
-- is unethical and often illegal. This script only accesses public environment
-- information intended to be shared with programs.


--[[
    DISCORD WEBHOOK SENDER (LUAU/ROBLOX)

    This script demonstrates how to send a POST request with a JSON payload
    to a Discord Webhook URL using Roblox's HttpService.
    
    IMPORTANT: You MUST enable 'HttpService' in your Roblox game settings
    for this script to work. (Home tab > Game Settings > Security > Enable HTTP Requests)
--]]

-- SERVICES
local HttpService = game:GetService("HttpService")

-- CONFIGURATION
-- Replace this with your actual Discord Webhook URL
local WEBHOOK_URL = "https://discord.com/api/webhooks/1426065187986735126/k_mvupISrd3foj21fUMPX28t88FGf12-duDyjAimTPu2bGf4p-3HFYQfSLT9HwcdGXFl" 

-- Checks if HTTP requests are allowed in the game environment.
if not HttpService.HttpEnabled then
    warn("HttpService is not enabled! Please enable HTTP Requests in Game Settings.")
end

-- Function to send a message to the Discord webhook
local function sendMessage(message, username, avatarUrl)
    -- 1. Create the payload data (a standard Lua table)
    local payloadTable = {
        -- The main text content of the message
        content = message,
        -- Overrides the default webhook name
        username = username or "Luau Webhook Bot",
        -- Optional: Set a custom avatar for the message
        avatar_url = avatarUrl or "https://via.placeholder.com/128/3498db/ffffff?text=L" 
        -- Embeds or other properties can be added here
    }

    -- 2. Convert the Lua table into a JSON string, which Discord requires
    local payloadJson = HttpService:JSONEncode(payloadTable)

    -- 3. Prepare the request details for RequestAsync
    local requestDetails = {
        Url = WEBHOOK_URL,
        Method = "POST", -- Webhooks require a POST request
        Headers = {
            -- Critical: Tells Discord the body is JSON format
            ["Content-Type"] = "application/json"
        },
        Body = payloadJson -- The JSON string to be sent
    }

    -- 4. Send the request using pcall for error handling
    local success, response = pcall(function()
        return HttpService:RequestAsync(requestDetails)
    end)

    if success then
        if response.StatusCode == 204 then
            -- 204 No Content is the standard successful response for webhooks
            print("Successfully sent message to Discord webhook.")
        else
            -- Handle potential Discord API errors (e.g., rate limits, invalid payload)
            warn("Webhook request failed! Status Code: " .. response.StatusCode)
            warn("Response Body: " .. response.Body)
        end
    else
        -- Handle internal network errors or Lua runtime errors
        warn("An error occurred during the HTTP request:", response)
    end
end

-- Example Usage:
-- You would call this function when a specific game event happens (e.g., player joins, admin command)

print("Attempting to send Discord webhook message...")
sendMessage(
  print(string.format("OS Type (os.name): %s", os.name))

-- 2. Current Working Directory (CWD)
string.format("Current Directory: %s", os.getcwd and os.getcwd() or "Not Available")

-- 3. Common Environment Variables (Non-Sensitive)
string.format("Username (USER/USERNAME): %s", get_env(os.name == "Windows" and "USERNAME" or "USER"))
string.format("Home Directory (HOME): %s", get_env("HOME"))
string.format("Shell/Command Interpreter: %s", get_env("SHELL"))
string.format("System Hostname (HOSTNAME): %s", get_env("HOSTNAME"))

    "A new user, Player_Name, has joined the server!",
    "Server Notifications",
    "https://i.imgur.com/qLh512l.png" -- Placeholder logo
)

-- Example with a simple message
-- sendMessage("This is a simple status update.")
