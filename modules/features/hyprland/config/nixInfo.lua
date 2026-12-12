nixInfo = require("nix-info")
nixSettings = require("nix-settings")

autostart = nixInfo.autostart or {}

-- apps
browser = nixInfo.browser or ""
fileManager = nixInfo.fileManager or ""
launcher = nixInfo.launcher or ""
terminal = nixInfo.terminal or ""

-- environment
desktopShell = nixInfo.desktopShell or ""
lock = nixInfo.lock or ""
screenshot = nixInfo.screenshot or ""
shutdown = nixInfo.shutdown or ""
wallpaper = nixInfo.wallpaper or ""
waypaper = nixInfo.waypaper or "waypaper"