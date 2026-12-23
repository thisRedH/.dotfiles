// Red badge on every screen while the default microphone is muted.
import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland

ShellRoot {
    id: root
    property bool muted: false
    property point cursor: Qt.point(-100000, -100000)

    // Keyboard light: Esc turns red while muted (OpenRGB profiles "muted" and "default").
    property bool keyboardMuted: false
    onMutedChanged: syncKeyboard()

    function syncKeyboard() {
        if (keyboard.running || keyboardMuted === muted)
            return;
        keyboardMuted = muted;
        keyboard.command = ["openrgb", "--nodetect", "--client", "127.0.0.1:6742",
            "--profile", muted ? "muted" : "default"];
        keyboard.running = true;
    }

    Process {
        id: keyboard
        // Catch up if the mute state changed while this was running.
        onRunningChanged: if (!running) root.syncKeyboard()
    }

    // Poll the pointer only while muted; the badge itself takes no mouse input.
    Timer {
        interval: 100
        repeat: true
        running: root.muted
        onTriggered: pointer.running = true
    }

    Process {
        id: pointer
        command: ["hyprctl", "cursorpos"]
        stdout: StdioCollector {
            onStreamFinished: {
                const [x, y] = text.split(",").map(Number);
                root.cursor = Qt.point(x, y);
            }
        }
    }

    Process {
        id: check
        command: ["pactl", "get-source-mute", "@DEFAULT_SOURCE@"]
        environment: ({ LC_ALL: "C" })
        running: true
        stdout: StdioCollector {
            onStreamFinished: root.muted = text.trim() === "Mute: yes"
        }
    }

    // Re-check whenever a source or the default device changes.
    Process {
        command: ["pactl", "subscribe"]
        environment: ({ LC_ALL: "C" })
        running: true
        stdout: SplitParser {
            onRead: line => {
                if (/ on (source|server)( |$)/.test(line))
                    debounce.restart();
            }
        }
    }

    Timer {
        id: debounce
        interval: 50
        onTriggered: check.running = true
    }

    Variants {
        model: Quickshell.screens

        PanelWindow {
            required property var modelData
            screen: modelData
            // Hide while the pointer is near, so whatever is underneath can be seen.
            readonly property bool hovered: {
                const pad = 24;
                const left = modelData.x + margins.left;
                const bottom = modelData.y + modelData.height - margins.bottom;
                return root.cursor.x >= left - pad && root.cursor.x <= left + implicitWidth + pad
                    && root.cursor.y >= bottom - implicitHeight - pad && root.cursor.y <= bottom + pad;
            }
            visible: root.muted && !hovered

            // Overlay layer stays above fullscreen windows.
            WlrLayershell.layer: WlrLayer.Overlay
            WlrLayershell.namespace: "mic-indicator"
            exclusionMode: ExclusionMode.Ignore
            anchors { bottom: true; left: true }
            margins { bottom: 16; left: 16 }
            implicitWidth: label.implicitWidth + 24
            implicitHeight: label.implicitHeight + 12
            color: "transparent"
            mask: Region {} // click-through

            Rectangle {
                anchors.fill: parent
                radius: 8
                color: "#e00000"
                border { color: "white"; width: 3 }

                Text {
                    id: label
                    anchors.centerIn: parent
                    text: "MIC MUTED"
                    color: "white"
                    font.pixelSize: 18
                    font.weight: Font.Black
                }
            }
        }
    }
}
