import QtQuick
import Quickshell

// dotfiles fork: a normal xdg-toplevel window (tiles, moves and takes window rules in Hyprland) instead of
// upstream's full-screen wlr-layer-shell overlay. The card fills the window; "fold" hides the window and keeps
// the session running.
FloatingWindow {
    id: win
    property var targetScreen: null
    readonly property alias experience: experience
    signal finished()
    // set by the shell controller so toggle keybinds can hide and show it
    property var controller: null
    Component.onCompleted: {
        if (controller) controller.overlay = win;
        Quickshell.execDetached(["mkdir", "-p", experience.store.runDir]);
    }

    title: "Claude Panel"
    screen: targetScreen || Quickshell.screens[0]
    implicitWidth: 1380
    implicitHeight: 770
    minimumSize: Qt.size(720, 480)
    color: "#0A0807"

    // the compositor closed the window (SUPER + W): end the session like the close button does
    onClosed: {
        experience.store.stopSession();
        win.finished();
    }

    PanelSfx { id: sfx }

    ClaudeExperience {
        id: experience
        anchors.fill: parent
        windowed: true
        frameInset: 0
        startX: 29
        startY: height - 29
        startHoleR: 25
        shaderUrl: sfx.shaderUrl
        showCloseButton: true
        onSfxRequested: function(file, vol) { sfx.play(file, vol) }
        onHideRequested: win.visible = false
        onFinished: win.finished()
    }
}
