VERSION = "0.2.0"

-- Library
local micro = import("micro")
local config = import("micro/config")
local util = import("micro/util")
local utf8 = import("unicode/utf8")

-- =====
-- COUNT
-- =====

--- Counts the number of words in the given text string
---@param text string
---@return integer
local function countWords(text)
    local count = 0
    for _ in string.gmatch(text, "%S+") do
        count = count + 1
    end
    return count
end

--- Counts the number of lines in the given text
---@param text string
---@return integer
local function countLines(text)
    if #text == 0 then return 0 end
    local count = 0
    for _ in string.gmatch(text, "[^\n]+") do
        count = count + 1
    end
    return count
end

-- ========
-- COMMANDS
-- ========

--- Command to count words, lines, and chars
--- @param bp BufPane The current buffer pane
local function countCommand(bp)
    local cursor = bp.Cursor
    local text = ""
    local words, lines, chars = 0, 0, 0
    local scope = "Buffer"

    if cursor:HasSelection() then
        scope = "Selection"
        text = util.String(cursor:GetSelection())
    else
        local buf = bp.Buf
        text = util.String(buf:Bytes())
    end

    lines = countLines(text)
    words = countWords(text)
    chars = utf8.RuneCountInString(text)

    micro.InfoBar():Message(
        string.format("[%s] Words: %d | Lines: %d | Chars: %d", scope, words, lines, chars)
    )
end

-- ====
-- INIT
-- ====

--- Plugin Initialization
function init()
    -- Commands
    config.MakeCommand("wc", countCommand, config.NoComplete)

    -- Help
    config.AddRuntimeFile("wc", config.RTHelp, "help/wc.md")
end
