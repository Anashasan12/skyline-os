panels().forEach(p => p.remove());
const top = new Panel;
top.location = "top"; top.height = 30; top.floating = true;
["kickoff", "appmenu", "panelspacer", "systemtray", "digitalclock"].forEach(w => top.addWidget("org.kde.plasma." + w));
const dock = new Panel;
dock.location = "bottom"; dock.height = 64; dock.floating = true;
dock.alignment = "center"; dock.lengthMode = "fit";
dock.addWidget("org.kde.plasma.kickerdash");
const tasks = dock.addWidget("org.kde.plasma.icontasks");
tasks.currentConfigGroup = ["General"];
tasks.writeConfig("launchers", ["org.kde.dolphin", "firefox", "org.kde.konsole", "org.kde.elisa", "org.kde.kate", "systemsettings"].map(n => "applications:" + n + ".desktop"));
dock.addWidget("org.kde.plasma.trash");
desktops().forEach(d => {
  d.wallpaperPlugin = "org.kde.image";
  d.currentConfigGroup = ["Wallpaper", "org.kde.image", "General"];
  d.writeConfig("Image", "file:///usr/share/skyline/wallpaper.svg");
});
