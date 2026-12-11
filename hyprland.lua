local HOME = os.getenv("HOME")
-- Initial boot script enable to apply initial wallpapers, theming, new settings etc.
-- suggest not to change this or delete this including deleting reference file in ~/.config/hypr/.initial_startup_done
-- as long as the reference file is present, this initial-boot.sh will not execute

-- Sourcing external config files
local configs = HOME .. "/.config/hypr/configs" -- Default Configs directory path

-- See also
-- https://wiki.hypr.land/Configuring/Dispatchers/
-- https://wiki.hypr.land/Configuring/Binds/

local mainMod = "CTRL + SUPER"
local secondaryMod = "ALT + SUPER"
local scriptsDir = HOME .. "/.config/hypr/scripts"
local UserConfigs = HOME .. "/.config/hypr/UserConfigs"
local UserScripts = HOME .. "/.config/hypr/UserScripts"

hl.bind("CTRL + ALT + Delete", hl.dsp.exit())
hl.bind(mainMod .. " + C", hl.dsp.window.close())
hl.bind(secondaryMod .. " + C", hl.dsp.window.close())
hl.bind(mainMod .. " + SHIFT + C", hl.dsp.window.kill())
hl.bind(secondaryMod .. " + SHIFT + C", hl.dsp.exec_cmd(scriptsDir .. "/KillActiveProcess.sh"))
hl.bind("CTRL + ALT + L", hl.dsp.exec_cmd(scriptsDir .. "/LockScreen.sh"))
hl.bind("CTRL + ALT + P", hl.dsp.exec_cmd(scriptsDir .. "/Wlogout.sh"))
hl.bind(mainMod .. " + SHIFT + N", hl.dsp.exec_cmd("swaync-client -t -sw"))
hl.bind(mainMod .. " + SHIFT + E", hl.dsp.exec_cmd(scriptsDir .. "/Kool_Quick_Settings.sh"))

-- Master Layout
--bind = $mainMod CTRL, D, layoutmsg, removemaster
hl.bind(mainMod .. " + I", hl.dsp.layout("addmaster"))
hl.bind(mainMod .. " + J", hl.dsp.window.cycle_next({ next = true }))
hl.bind(mainMod .. " + K", hl.dsp.window.cycle_next({ prev = true } --[[ cyclenext: unrecognized arg(s) "hist" ]]))
hl.bind(mainMod .. " + Return", hl.dsp.layout("swapwithmaster"))

-- Dwindle Layout
hl.bind(mainMod .. " + SHIFT + I", hl.dsp.layout("togglesplit"))
hl.bind(mainMod .. " + O", hl.dsp.window.pseudo())

-- Works on either layout (Master or Dwindle)
--bind = $mainMod, M, exec, hyprctl dispatch splitratio 0.3

-- group
--bind = $mainMod, G, togglegroup # toggle group
--sbind = $mainMod CTRL, tab, changegroupactive  # change focus to another window

 -- Cycle windows if floating bring to top
hl.bind("ALT + tab", hl.dsp.window.cycle_next({ next = true }))
hl.bind("ALT + tab", hl.dsp.window.bring_to_top())

-- Special Keys / Hot Keys
hl.bind("xf86audioraisevolume", hl.dsp.exec_cmd(scriptsDir .. "/Volume.sh --inc"), { locked = true, repeating = true })
hl.bind("xf86audiolowervolume", hl.dsp.exec_cmd(scriptsDir .. "/Volume.sh --dec"), { locked = true, repeating = true })
hl.bind("xf86AudioMicMute", hl.dsp.exec_cmd(scriptsDir .. "/Volume.sh --toggle-mic"), { locked = true })
hl.bind("xf86audiomute", hl.dsp.exec_cmd(scriptsDir .. "/Volume.sh --toggle"), { locked = true })
hl.bind("xf86Sleep", hl.dsp.exec_cmd("systemctl suspend"), { locked = true })
hl.bind("xf86Rfkill", hl.dsp.exec_cmd(scriptsDir .. "/AirplaneMode.sh"), { locked = true })

-- media controls using keyboards
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd(scriptsDir .. "/MediaCtrl.sh --pause"), { locked = true })
hl.bind("xf86AudioPause", hl.dsp.exec_cmd(scriptsDir .. "/MediaCtrl.sh --pause"), { locked = true })
hl.bind("xf86AudioPlay", hl.dsp.exec_cmd(scriptsDir .. "/MediaCtrl.sh --pause"), { locked = true })
hl.bind("xf86AudioNext", hl.dsp.exec_cmd(scriptsDir .. "/MediaCtrl.sh --nxt"), { locked = true })
hl.bind("xf86AudioPrev", hl.dsp.exec_cmd(scriptsDir .. "/MediaCtrl.sh --prv"), { locked = true })
hl.bind("xf86audiostop", hl.dsp.exec_cmd(scriptsDir .. "/MediaCtrl.sh --stop"), { locked = true })

-- Screenshot keybindings NOTE: You may need to press Fn key as well
hl.bind(mainMod .. " + Print", hl.dsp.exec_cmd(scriptsDir .. "/ScreenShot.sh --now"))
hl.bind(mainMod .. " + SHIFT + Print", hl.dsp.exec_cmd(scriptsDir .. "/ScreenShot.sh --area"))
hl.bind(mainMod .. " + Print", hl.dsp.exec_cmd(scriptsDir .. "/ScreenShot.sh --in5"))
hl.bind(mainMod .. " + SHIFT + Print", hl.dsp.exec_cmd(scriptsDir .. "/ScreenShot.sh --in10"))
hl.bind("ALT + Print", hl.dsp.exec_cmd(scriptsDir .. "/ScreenShot.sh --active"))

-- screenshot with swappy (another screenshot tool)
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd(scriptsDir .. "/ScreenShot.sh --swappy"))

-- Resize windows
hl.bind(mainMod .. " + SHIFT + left", hl.dsp.window.resize({ x = -50, y = 0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.resize({ x = 50, y = 0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + up", hl.dsp.window.resize({ x = 0, y = -50, relative = true }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + down", hl.dsp.window.resize({ x = 0, y = 50, relative = true }), { repeating = true })

-- Move windows
hl.bind(mainMod .. " + left", hl.dsp.window.move({ direction = "l" }))
hl.bind(mainMod .. " + right", hl.dsp.window.move({ direction = "r" }))
hl.bind(mainMod .. " + up", hl.dsp.window.move({ direction = "u" }))
hl.bind(mainMod .. " + down", hl.dsp.window.move({ direction = "d" }))

-- Swap windows
hl.bind(mainMod .. " + ALT + left", hl.dsp.window.swap({ direction = "l" }))
hl.bind(mainMod .. " + ALT + right", hl.dsp.window.swap({ direction = "r" }))
hl.bind(mainMod .. " + ALT + up", hl.dsp.window.swap({ direction = "u" }))
hl.bind(mainMod .. " + ALT + down", hl.dsp.window.swap({ direction = "d" }))

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))

-- Workspaces related
hl.bind(mainMod .. " + tab", hl.dsp.focus({ workspace = "m+1" }))
hl.bind(mainMod .. " + SHIFT + tab", hl.dsp.focus({ workspace = "m-1" }))

-- Special workspace
hl.bind(mainMod .. " + SHIFT + U", hl.dsp.window.move({ workspace = "special" }))
hl.bind(mainMod .. " + U", hl.dsp.workspace.toggle_special(""))

--bind = $mainMod, code:10, exec, $scriptsDir/MonitorWorkspaceSwitch.sh 1
--bind = $mainMod, code:11, exec, $scriptsDir/MonitorWorkspaceSwitch.sh 2
--bind = $mainMod, code:12, exec, $scriptsDir/MonitorWorkspaceSwitch.sh 3
--bind = $mainMod, code:13, exec, $scriptsDir/MonitorWorkspaceSwitch.sh 4
--bind = $mainMod, code:14, exec, $scriptsDir/MonitorWorkspaceSwitch.sh 5
--bind = $mainMod, code:15, exec, $scriptsDir/MonitorWorkspaceSwitch.sh 6
--bind = $mainMod, code:16, exec, $scriptsDir/MonitorWorkspaceSwitch.sh 7
--bind = $mainMod, code:17, exec, $scriptsDir/MonitorWorkspaceSwitch.sh 8
--bind = $mainMod, code:18, exec, $scriptsDir/MonitorWorkspaceSwitch.sh 9
--bind = $mainMod, code:19, exec, $scriptsDir/MonitorWorkspaceSwitch.sh 0
--
--bind = $secondaryMod, code:10, exec, $scriptsDir/MonitorWorkspaceMoveAndFollow.sh 1
--bind = $secondaryMod, code:11, exec, $scriptsDir/MonitorWorkspaceMoveAndFollow.sh 2
--bind = $secondaryMod, code:12, exec, $scriptsDir/MonitorWorkspaceMoveAndFollow.sh 3
--bind = $secondaryMod, code:13, exec, $scriptsDir/MonitorWorkspaceMoveAndFollow.sh 4
--bind = $secondaryMod, code:14, exec, $scriptsDir/MonitorWorkspaceMoveAndFollow.sh 5
--bind = $secondaryMod, code:15, exec, $scriptsDir/MonitorWorkspaceMoveAndFollow.sh 6
--bind = $secondaryMod, code:16, exec, $scriptsDir/MonitorWorkspaceMoveAndFollow.sh 7
--bind = $secondaryMod, code:17, exec, $scriptsDir/MonitorWorkspaceMoveAndFollow.sh 8
--bind = $secondaryMod, code:18, exec, $scriptsDir/MonitorWorkspaceMoveAndFollow.sh 9
--bind = $secondaryMod, code:19, exec, $scriptsDir/MonitorWorkspaceMoveAndFollow.sh 0
--
--bind = $secondaryMod SHIFT, code:10, exec, $scriptsDir/MonitorWorkspaceMove.sh 1
--bind = $secondaryMod SHIFT, code:11, exec, $scriptsDir/MonitorWorkspaceMove.sh 2
--bind = $secondaryMod SHIFT, code:12, exec, $scriptsDir/MonitorWorkspaceMove.sh 3
--bind = $secondaryMod SHIFT, code:13, exec, $scriptsDir/MonitorWorkspaceMove.sh 4
--bind = $secondaryMod SHIFT, code:14, exec, $scriptsDir/MonitorWorkspaceMove.sh 5
--bind = $secondaryMod SHIFT, code:15, exec, $scriptsDir/MonitorWorkspaceMove.sh 6
--bind = $secondaryMod SHIFT, code:16, exec, $scriptsDir/MonitorWorkspaceMove.sh 7
--bind = $secondaryMod SHIFT, code:17, exec, $scriptsDir/MonitorWorkspaceMove.sh 8
--bind = $secondaryMod SHIFT, code:18, exec, $scriptsDir/MonitorWorkspaceMove.sh 9
--bind = $secondaryMod SHIFT, code:19, exec, $scriptsDir/MonitorWorkspaceMove.sh 0

hl.bind(mainMod .. " + code:10", hl.dsp.focus({ workspace = 1 }))
hl.bind(mainMod .. " + code:11", hl.dsp.focus({ workspace = 2 }))
hl.bind(mainMod .. " + code:12", hl.dsp.focus({ workspace = 3 }))
hl.bind(mainMod .. " + code:13", hl.dsp.focus({ workspace = 4 }))
hl.bind(mainMod .. " + code:14", hl.dsp.focus({ workspace = 5 }))
hl.bind(mainMod .. " + code:15", hl.dsp.focus({ workspace = 6 }))
hl.bind(mainMod .. " + code:16", hl.dsp.focus({ workspace = 7 }))
hl.bind(mainMod .. " + code:17", hl.dsp.focus({ workspace = 8 }))
hl.bind(mainMod .. " + code:18", hl.dsp.focus({ workspace = 9 }))
hl.bind(mainMod .. " + code:19", hl.dsp.focus({ workspace = 10 }))
hl.bind(mainMod .. " + Q", hl.dsp.focus({ workspace = 11 }))
hl.bind(mainMod .. " + W", hl.dsp.focus({ workspace = 12 }))
hl.bind(mainMod .. " + E", hl.dsp.focus({ workspace = 13 }))
hl.bind(mainMod .. " + R", hl.dsp.focus({ workspace = 14 }))
hl.bind(mainMod .. " + T", hl.dsp.focus({ workspace = 15 }))
hl.bind(mainMod .. " + S", hl.dsp.focus({ workspace = 21 }))
hl.bind(mainMod .. " + B", hl.dsp.focus({ workspace = 31 }))

hl.bind(secondaryMod .. " + code:10", hl.dsp.window.move({ workspace = 1, follow = false }))
hl.bind(secondaryMod .. " + code:11", hl.dsp.window.move({ workspace = 2, follow = false }))
hl.bind(secondaryMod .. " + code:12", hl.dsp.window.move({ workspace = 3, follow = false }))
hl.bind(secondaryMod .. " + code:13", hl.dsp.window.move({ workspace = 4, follow = false }))
hl.bind(secondaryMod .. " + code:14", hl.dsp.window.move({ workspace = 5, follow = false }))
hl.bind(secondaryMod .. " + code:15", hl.dsp.window.move({ workspace = 6, follow = false }))
hl.bind(secondaryMod .. " + code:16", hl.dsp.window.move({ workspace = 7, follow = false }))
hl.bind(secondaryMod .. " + code:17", hl.dsp.window.move({ workspace = 8, follow = false }))
hl.bind(secondaryMod .. " + code:18", hl.dsp.window.move({ workspace = 9, follow = false }))
hl.bind(secondaryMod .. " + code:19", hl.dsp.window.move({ workspace = 10, follow = false }))
hl.bind(secondaryMod .. " + Q", hl.dsp.window.move({ workspace = 11, follow = false }))
hl.bind(secondaryMod .. " + W", hl.dsp.window.move({ workspace = 12, follow = false }))
hl.bind(secondaryMod .. " + E", hl.dsp.window.move({ workspace = 13, follow = false }))
hl.bind(secondaryMod .. " + R", hl.dsp.window.move({ workspace = 14, follow = false }))
hl.bind(secondaryMod .. " + T", hl.dsp.window.move({ workspace = 15, follow = false }))
hl.bind(secondaryMod .. " + S", hl.dsp.window.move({ workspace = 21, follow = false }))
hl.bind(secondaryMod .. " + B", hl.dsp.window.move({ workspace = 31, follow = false }))

hl.bind(secondaryMod .. " + SHIFT + code:10", hl.dsp.window.move({ workspace = 1 }))
hl.bind(secondaryMod .. " + SHIFT + code:11", hl.dsp.window.move({ workspace = 2 }))
hl.bind(secondaryMod .. " + SHIFT + code:12", hl.dsp.window.move({ workspace = 3 }))
hl.bind(secondaryMod .. " + SHIFT + code:13", hl.dsp.window.move({ workspace = 4 }))
hl.bind(secondaryMod .. " + SHIFT + code:14", hl.dsp.window.move({ workspace = 5 }))
hl.bind(secondaryMod .. " + SHIFT + code:15", hl.dsp.window.move({ workspace = 6 }))
hl.bind(secondaryMod .. " + SHIFT + code:16", hl.dsp.window.move({ workspace = 7 }))
hl.bind(secondaryMod .. " + SHIFT + code:17", hl.dsp.window.move({ workspace = 8 }))
hl.bind(secondaryMod .. " + SHIFT + code:18", hl.dsp.window.move({ workspace = 9 }))
hl.bind(secondaryMod .. " + SHIFT + code:19", hl.dsp.window.move({ workspace = 10 }))
hl.bind(secondaryMod .. " + SHIFT + Q", hl.dsp.window.move({ workspace = 11 }))
hl.bind(secondaryMod .. " + SHIFT + W", hl.dsp.window.move({ workspace = 12 }))
hl.bind(secondaryMod .. " + SHIFT + E", hl.dsp.window.move({ workspace = 13 }))
hl.bind(secondaryMod .. " + SHIFT + R", hl.dsp.window.move({ workspace = 14 }))
hl.bind(secondaryMod .. " + SHIFT + T", hl.dsp.window.move({ workspace = 15 }))
hl.bind(secondaryMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = 21 }))
hl.bind(secondaryMod .. " + SHIFT + B", hl.dsp.window.move({ workspace = 31 }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + comma", hl.dsp.focus({ monitor = "+1" }))
hl.bind(mainMod .. " + period", hl.dsp.focus({ monitor = -1 }))

hl.bind(secondaryMod .. " + SHIFT + B", hl.dsp.window.move({ workspace = 31 }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag())
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize())
local mainMod = "SUPER"
local scriptsDir = HOME .. "/.config/hypr/scripts"
local UserConfigs = HOME .. "/.config/hypr/UserConfigs"

-- for disabling Touchpad. hyprctl devices to get device name. 
local Touchpad_Device = "asue1209:00-04f3:319f-touchpad"

hl.bind("xf86KbdBrightnessDown", hl.dsp.exec_cmd(scriptsDir .. "/BrightnessKbd.sh --dec"), { repeating = true })
hl.bind("xf86KbdBrightnessUp", hl.dsp.exec_cmd(scriptsDir .. "/BrightnessKbd.sh --inc"), { repeating = true })
hl.bind("xf86Launch1", hl.dsp.exec_cmd("rog-control-center"))
hl.bind("xf86Launch3", hl.dsp.exec_cmd("asusctl led-mode -n"))
hl.bind("xf86Launch4", hl.dsp.exec_cmd("asusctl profile -n"))
hl.bind("xf86MonBrightnessDown", hl.dsp.exec_cmd(scriptsDir .. "/Brightness.sh --dec"), { repeating = true })
hl.bind("xf86MonBrightnessUp", hl.dsp.exec_cmd(scriptsDir .. "/Brightness.sh --inc"), { repeating = true })
hl.bind("xf86TouchpadToggle", hl.dsp.exec_cmd(scriptsDir .. "/TouchPad.sh"))

-- Screenshot keybindings using F6 (no PrinSrc button)
hl.bind(mainMod .. " + F6", hl.dsp.exec_cmd(scriptsDir .. "/ScreenShot.sh --now"))
hl.bind(mainMod .. " + SHIFT + F6", hl.dsp.exec_cmd(scriptsDir .. "/ScreenShot.sh --area"))
hl.bind(mainMod .. " + CTRL + F6", hl.dsp.exec_cmd(scriptsDir .. "/ScreenShot.sh --in5"))
hl.bind(mainMod .. " + ALT + F6", hl.dsp.exec_cmd(scriptsDir .. "/ScreenShot.sh --in10"))
hl.bind("ALT + F6", hl.dsp.exec_cmd(scriptsDir .. "/ScreenShot.sh --active"))
local mainMod = "CTRL + SUPER"
local secondaryMod = "ALT + SUPER"
local scriptsDir = HOME .. "/.config/hypr/scripts"
local UserScripts = HOME .. "/.config/hypr/UserScripts"
local UserConfigs = HOME .. "/.config/hypr/UserConfigs"

hl.env("EDITOR", "vim")

local edit = "${EDITOR:-nano}"

local term = "kitty"
local files = "thunar"

local Search_Engine = "\"https://duckduckgo.com/?q={}\""

hl.bind(mainMod .. " + D", hl.dsp.exec_cmd("pkill rofi || true && rofi -show drun -modi drun,filebrowser,run,window"))
hl.bind(mainMod .. " + P", hl.dsp.exec_cmd("pkill rofi || true && rofi -show drun -modi drun,filebrowser,run,window"))
hl.bind(secondaryMod .. " + Return", hl.dsp.exec_cmd("kitty --title kitty"))
hl.bind("ALT + Return", hl.dsp.exec_cmd("kitty --title kitty"))
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd("kitty --title kitty"))

hl.bind(mainMod .. " + A", hl.dsp.exec_cmd("playerctl -p spotify next"))
hl.bind(mainMod .. " + Z", hl.dsp.exec_cmd("playerctl -p spotify previous"))

hl.bind(secondaryMod .. " + I", hl.dsp.exec_cmd(scriptsDir .. "/RofiEmoji.sh"))
hl.bind(secondaryMod .. " + V", hl.dsp.exec_cmd(scriptsDir .. "/ClipManager.sh"))

hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }))
hl.bind(secondaryMod .. " + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))
hl.bind(mainMod .. " + M", function() local m = hl.get_active_monitor(); if not m then return end; hl.dispatch(hl.dsp.window.resize({ x = math.floor(m.width * 100 / 100), y = math.floor(m.height * 100 / 100) })) end)
hl.bind(mainMod .. " + G", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + SPACE", hl.dsp.window.float({ action = "toggle" }))
hl.bind(secondaryMod .. " + SHIFT + Return", hl.dsp.exec_cmd("[float; move 15% 5%; size 70% 60%] kitty --title kitty"))

local function zoom(factor)
    local current = hl.get_config("cursor.zoom_factor")
    hl.config({ cursor = { zoom_factor = math.max(1, current * factor) } })
end

hl.bind("mouse:279", function() zoom(2) end)
hl.bind("mouse:277", function() zoom(0.5) end)

hl.bind(mainMod .. " + ALT + B", hl.dsp.exec_cmd("pkill -SIGUSR1 waybar"))

hl.bind(mainMod .. " + SHIFT + M", hl.dsp.exec_cmd(UserScripts .. "/RofiBeats.sh"))
hl.bind("CTRL + ALT + W", hl.dsp.exec_cmd(UserScripts .. "/WallpaperRandom.sh"))
hl.bind(mainMod .. " + O", hl.dsp.exec_cmd("hyprctl setprop active opaque toggle"))
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.exec_cmd(scriptsDir .. "/KeyBinds.sh"))
hl.bind(mainMod .. " + SHIFT + A", hl.dsp.exec_cmd(scriptsDir .. "/Animations.sh"))
hl.bind(mainMod .. " + SHIFT + O", hl.dsp.exec_cmd(UserScripts .. "/ZshChangeTheme.sh"))
hl.bind("ALT_L + SHIFT_L", hl.dsp.exec_cmd(scriptsDir .. "/SwitchKeyboardLayout.sh"), { locked = true, non_consuming = true })
hl.bind(secondaryMod .. " + P", hl.dsp.exec_cmd(UserScripts .. "/RofiCalc.sh"))

hl.env("EDITOR", "vim")

local edit = "${EDITOR:-nano}"

local term = "kitty"
local files = "thunar"

local Search_Engine = "\"https://duckduckgo.com/?q={}\""

hl.monitor({
    output = "HDMI-A-2",
    mode = "highres",
    position = "0x0",
    scale = "2",
    bitdepth = 10,
    cm = "hdr",
})

hl.monitor({
    output = "DP-2",
    mode = "highres",
    position = "-1920x0",
    scale = "2",
    bitdepth = 10,
    cm = "hdr",
})

hl.monitor({
    output = "HDMI-A-3",
    mode = "highres",
    position = "1920x0",
    scale = "1",
    cm = "auto",
})

hl.monitor({
    output = "DP-3",
    mode = "highres",
    position = "960x1080",
    scale = "2",
    cm = "auto",
})

hl.workspace_rule({
    workspace = "1",
    default_name = "M1",
    monitor = "HDMI-A-2",
    persistent = true,
})

hl.workspace_rule({
    workspace = "2",
    default_name = "M2",
    monitor = "HDMI-A-2",
    persistent = true,
})

hl.workspace_rule({
    workspace = "3",
    default_name = "M3",
    monitor = "HDMI-A-2",
    persistent = true,
})

hl.workspace_rule({
    workspace = "4",
    default_name = "M4",
    monitor = "HDMI-A-2",
    persistent = true,
})

hl.workspace_rule({
    workspace = "5",
    default_name = "M5",
    monitor = "HDMI-A-2",
    persistent = true,
})

hl.workspace_rule({
    workspace = "6",
    default_name = "M6",
    monitor = "HDMI-A-2",
    persistent = true,
})

hl.workspace_rule({
    workspace = "7",
    default_name = "M7",
    monitor = "HDMI-A-2",
    persistent = true,
})

hl.workspace_rule({
    workspace = "8",
    default_name = "M8",
    monitor = "HDMI-A-2",
    persistent = true,
})

hl.workspace_rule({
    workspace = "9",
    default_name = "M9",
    monitor = "HDMI-A-2",
    persistent = true,
})

hl.workspace_rule({
    workspace = "10",
    default_name = "M0",
    monitor = "HDMI-A-2",
    persistent = true,
})

hl.workspace_rule({
    workspace = "11",
    default_name = "L1",
    monitor = "DP-2",
    persistent = true,
})

hl.workspace_rule({
    workspace = "12",
    default_name = "L2",
    monitor = "DP-2",
    persistent = true,
})

hl.workspace_rule({
    workspace = "13",
    default_name = "L3",
    monitor = "DP-2",
    persistent = true,
})

hl.workspace_rule({
    workspace = "14",
    default_name = "L4",
    monitor = "DP-2",
    persistent = true,
})

hl.workspace_rule({
    workspace = "15",
    default_name = "L5",
    monitor = "DP-2",
    persistent = true,
})

hl.workspace_rule({
    workspace = "16",
    default_name = "L6",
    monitor = "DP-2",
})

hl.workspace_rule({
    workspace = "17",
    default_name = "L7",
    monitor = "DP-2",
})

hl.workspace_rule({
    workspace = "18",
    default_name = "L8",
    monitor = "DP-2",
})

hl.workspace_rule({
    workspace = "19",
    default_name = "L9",
    monitor = "DP-2",
})

hl.workspace_rule({
    workspace = "20",
    default_name = "L0",
    monitor = "DP-2",
})

hl.workspace_rule({
    workspace = "21",
    default_name = "S1",
    monitor = "DP-3",
    persistent = true,
})

hl.workspace_rule({
    workspace = "22",
    default_name = "S2",
    monitor = "DP-3",
    persistent = true,
})

hl.workspace_rule({
    workspace = "23",
    default_name = "S3",
    monitor = "DP-3",
    persistent = true,
})

hl.workspace_rule({
    workspace = "24",
    default_name = "S4",
    monitor = "DP-3",
    persistent = true,
})

hl.workspace_rule({
    workspace = "25",
    default_name = "S5",
    monitor = "DP-3",
})

hl.workspace_rule({
    workspace = "26",
    default_name = "S6",
    monitor = "DP-3",
})

hl.workspace_rule({
    workspace = "27",
    default_name = "S7",
    monitor = "DP-3",
})

hl.workspace_rule({
    workspace = "28",
    default_name = "S8",
    monitor = "DP-3",
})

hl.workspace_rule({
    workspace = "29",
    default_name = "S9",
    monitor = "DP-3",
})

hl.workspace_rule({
    workspace = "30",
    default_name = "S0",
    monitor = "DP-3",
})

hl.workspace_rule({
    workspace = "31",
    default_name = "B1",
    monitor = "HDMI-A-3",
    persistent = true,
})

hl.workspace_rule({
    workspace = "32",
    default_name = "B2",
    monitor = "HDMI-A-3",
    persistent = true,
})

hl.workspace_rule({
    workspace = "33",
    default_name = "B3",
    monitor = "HDMI-A-3",
    persistent = true,
})

hl.workspace_rule({
    workspace = "34",
    default_name = "B4",
    monitor = "HDMI-A-3",
})

hl.workspace_rule({
    workspace = "35",
    default_name = "B5",
    monitor = "HDMI-A-3",
})

hl.workspace_rule({
    workspace = "36",
    default_name = "B6",
    monitor = "HDMI-A-3",
})

hl.workspace_rule({
    workspace = "37",
    default_name = "B7",
    monitor = "HDMI-A-3",
})

hl.workspace_rule({
    workspace = "38",
    default_name = "B8",
    monitor = "HDMI-A-3",
})

hl.workspace_rule({
    workspace = "39",
    default_name = "B9",
    monitor = "HDMI-A-3",
})

hl.workspace_rule({
    workspace = "40",
    default_name = "B0",
    monitor = "HDMI-A-3",
})

hl.on("hyprland.start", function()
    hl.exec_cmd(HOME .. "/bin/waybar")
    -- Restore the main display wallpaper after the wallpaper daemon is ready.
    hl.exec_cmd([[sh -c '"$HOME/bin/swww-daemon" --format xrgb & until "$HOME/bin/swww" query >/dev/null 2>&1; do sleep 0.2; done; "$HOME/bin/swww" img --outputs HDMI-A-2 --transition-type none "$HOME/.config/wallpapers/galaxy-room.3840x2160.mp4.frame0.png"']])
end)

-- Keyboard settings from UserConfigs/UserSettings.conf.
hl.config({
    input = {
        kb_layout = "us,ru",
        kb_variant = "",
        kb_model = "",
        kb_options = "grp:lwin_toggle,terminate:ctrl_alt_bksp,grp_led:scrolls",
        kb_rules = "",
        repeat_rate = 85,
        repeat_delay = 200,
        numlock_by_default = true,
    },
})

-- Switch workspaces without an animation.
hl.animation({ leaf = "workspaces", enabled = false })
hl.animation({ leaf = "specialWorkspace", enabled = false })

-- Apply zoom, window, workspace, and other changes without animations.
hl.config({ animations = { enabled = false } })

