import QtQuick
import Quickshell.Io
import qs.Common
import qs.Widgets
import qs.Modules.Plugins

// DMS port of the Omarchy bar widget io.github.ejuro.blow-off-some-steam
// (https://github.com/erikrjohansson/blow-off-some-steam, MIT).
// Replaces Omarchy's BarWidget/BarIconButton: the pill opens the weapon case
// as a DMS popout, right-click holsters, and the fullscreen Arena overlay is
// loaded once and kept alive like in the original.
PluginComponent {
    id: root

    layerNamespacePlugin: "blow-off-some-steam"

    readonly property var arena: arenaLoader.item
    readonly property bool armed: arena ? arena.armed === true : false
    readonly property string barSide: String(SettingsData.positionToSide(barConfig?.position ?? 0) || "top")
    property bool pillHovered: false

    popoutWidth: 372
    pillRightClickAction: function () {
        if (root.arena)
            root.arena.holster();
    }

    Loader {
        id: arenaLoader
        active: true
        source: Qt.resolvedUrl("Arena.qml")
        visible: false
    }

    // Warm the audio worker while the case is open or the pill is hovered,
    // so the first shot is not silent (same as the original).
    Binding {
        target: arenaLoader.item
        property: "audioPreviewActive"
        value: root.interactionActive || root.pillHovered
        when: !!arenaLoader.item
    }

    IpcHandler {
        target: "blowOffSomeSteam"
        function open(): void {
            if (!root.interactionActive)
                root.triggerPopout();
        }
        function close(): void {
            root.closePopout();
        }
        function toggle(): void {
            if (root.interactionActive)
                root.closePopout();
            else
                root.triggerPopout();
        }
        function holster(): void {
            if (root.arena)
                root.arena.holster();
        }
        function audioStatus(): string {
            var audio = root.arena ? root.arena.audio : null;
            if (!audio)
                return JSON.stringify({ active: false, ready: false });
            return JSON.stringify({ active: audio.active, ready: audio.ready, failed: audio.failed, workerPid: audio.workerPid, voices: Object.keys(audio.voices).length });
        }
    }

    component SteamGlyph: StyledText {
        // nf-md-pistol, like the Omarchy original; fontconfig falls back to a Nerd Font.
        text: "󰜃"
        font.pixelSize: root.iconSize
        color: root.armed ? Theme.primary : Theme.surfaceText
        HoverHandler {
            onHoveredChanged: root.pillHovered = hovered
        }
    }

    horizontalBarPill: Component {
        SteamGlyph {}
    }

    verticalBarPill: Component {
        SteamGlyph {}
    }

    popoutContent: Component {
        WeaponCase {
            hostWidget: root
            arena: root.arena
        }
    }
}
