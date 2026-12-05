-- =============================================================================
--  PLASMA LOADER
-- =============================================================================
--  Run this in an executor injected into RIVALS -- not in Roblox Studio.
--  It checks every capability it needs and names the one that is missing
--  instead of dying with "attempt to call a nil value".
--
--  Usage: paste this whole file into the executor and execute.
-- =============================================================================

local URL = "https://raw.githubusercontent.com/heyAnonymousGuy/Plasma/main/Plasma.lua"

local function fail(message)
    error("[Plasma loader] " .. message, 0)
end

-- Environment sanity ---------------------------------------------------------
if type(game) ~= "userdata" and type(game) ~= "table" then
    fail("`game` is missing. Run this in an executor injected into RIVALS, not in Studio.")
end

if type(game.HttpGet) ~= "function" then
    fail("this executor has no game:HttpGet. That means it cannot download the script -- "
        .. "use an executor that supports HttpGet, or paste Plasma.lua directly.")
end

if type(loadstring) ~= "function" then
    fail("this executor has no loadstring. Paste the contents of Plasma.lua directly "
        .. "instead of using this loader.")
end

-- Download -------------------------------------------------------------------
local ok, source = pcall(function()
    return game:HttpGet(URL)
end)

if not ok then
    fail("download failed: " .. tostring(source))
end

if type(source) ~= "string" or #source < 100000 then
    fail("download returned " .. type(source) .. " (" .. tostring(source and #source) .. " bytes). "
        .. "The URL did not serve the script -- check your connection or the repo.")
end

if source:sub(1, 1) == "<" then
    fail("the server returned HTML, not Lua. The raw URL is wrong or blocked.")
end

-- Compile --------------------------------------------------------------------
local chunk, compileError = loadstring(source, "Plasma")
if not chunk then
    fail("compile error: " .. tostring(compileError))
end

-- Run ------------------------------------------------------------------------
local ran, runError = pcall(chunk)
if not ran then
    error("[Plasma] " .. tostring(runError), 0)
end
