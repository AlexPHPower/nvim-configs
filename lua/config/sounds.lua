-- Helper: play a sound (cross-platform)
local function play_sound(path)
  local esc = function(s) return string.format("%q", s) end
  if vim.fn.has("mac") == 1 then
    os.execute("afplay -v 0.05 " .. esc(path) .. " >/dev/null 2>&1 &")
  elseif vim.fn.has("unix") == 1 then
    -- Linux options (works with PulseAudio, PipeWire, or ALSA)
    if vim.fn.executable("paplay") == 1 then
      os.execute("paplay " .. esc(path) .. " >/dev/null 2>&1 &")
    elseif vim.fn.executable("pw-play") == 1 then
      os.execute("pw-play " .. esc(path) .. " >/dev/null 2>&1 &")
    elseif vim.fn.executable("aplay") == 1 then
      os.execute("aplay " .. esc(path) .. " >/dev/null 2>&1 &")
    else
      os.execute("ffplay -nodisp -autoexit -loglevel quiet " .. esc(path) .. " >/dev/null 2>&1 &")
    end
  elseif vim.fn.has("win32") == 1 then
    os.execute('powershell -c "(New-Object Media.SoundPlayer ' .. esc(path) .. ').Play()"')
  end
end

-- Your Pokémon save sound path
local save_sound = vim.fn.expand("~/Downloads/sounds/pokemon/save.mp3")

-- Trigger on every file save (:w)
vim.api.nvim_create_autocmd("BufWritePost", {
  callback = function()
    play_sound(save_sound)
  end,
})
