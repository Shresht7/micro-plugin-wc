VERSION = "0.1.0"

-- Library
local micro = import("micro")
local config = import("micro/config")
local util = import("micro/util")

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

-- ========
-- COMMANDS
-- ========

--- Command to count words, lines, and chars
--- @param bp BufPane The current buffer pane
local function countCommand(bp)
    local buf = bp.Buf
    local text = util.String(buf:Bytes())

    local words = countWords(text)
    local lines = buf:LinesNum()
    local chars = #text

    micro.InfoBar():Message(
        string.format("Words: %d | Lines: %d | Chars: %d", words, lines, chars)
    )
end

-- ====
-- INIT
-- ====

--- Plugin Initialization
function init()
    config.MakeCommand("wc", countCommand, config.NoComplete)
end
