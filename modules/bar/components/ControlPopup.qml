import QtQuick
import QtQuick.Layouts
import Quickshell.Services.Pipewire
import qs.components

PopupPanel {
  id: root
  required property PwNode sink
  required property PwNode source

  RowLayout {
    Layout.fillWidth: true
    Text {
      font.family: "DepartureMono Nerd Font"
      font.bold: true
      text: `ボ Kaze`
      color: "#8fafbe"
      font.pixelSize: 15
    }
    Item { Layout.fillWidth: true }
    Text {
      font.family: "ZedMono Nerd Font"
      font.bold: true
      text: Time.time
      color: "#dcdcdc"
      font.pixelSize: 15
    }
  }

  SectionHeader { icon: "monitoring"; label: "System Monitor" }

  GridLayout {
    id: layout
    columns: 2
    rows: 2
    columnSpacing: 10
    rowSpacing: 10

    // Memory Usage
    Stats {
      iconLabel: "memory"
      value: mem.value
      titleLabel: "Memory Usage"
    }
    // GPU Temps
    Stats {
      iconLabel: "thermometer"
      value: `${gpumem.value}`
      titleLabel: "GPU Temps"
    }

    // Uptime Stat
    Stats {
      iconLabel: "hourglass"
      value: uptime.value
      titleLabel: "Uptime"
    }

    // CPU Usage
    Stats {
      iconLabel: "developer_board"
      value: cpu.value
      titleLabel: "CPU Temps"
    }
  }

  SectionHeader { icon: "tune"; label: "Levels" }

  LevelSlider {
    label: "Volume"
    value: root.sink?.audio?.volume ?? 0
    valueText: root.sink?.audio?.muted ? "Muted" : Math.round(value * 100) + "%"
    onMoved: v => {
      if (root.sink?.ready && root.sink?.audio) {
        root.sink.audio.muted = false
        root.sink.audio.volume = v
      }
    }
  }

  LevelSlider {
    label: "Microphone"
    value: root.source?.audio?.volume ?? 0
    valueText: root.source?.audio?.muted ? "Muted" : Math.round(value * 100) + "%"
    onMoved: v => {
      if (root.source?.ready && root.source?.audio) {
        root.source.audio.muted = false
        root.source.audio.volume = v
      }
    }
  }

  LevelSlider {
    label: "Brightness"
    value: Brightness.value
    valueText: Brightness.percent + "%"
    onMoved: v => Brightness.set(v)
  }

  SectionHeader { icon: "power"; label: "Power" }
  Power {}
  // Poller runs the command per interval and prints the value
  // This is useful when there monitoring, run certain commands that quickshell don't have.
  // Located at components/Poller.qml.
  Poller {
    id: mem
    command: "free -h | awk '/^Mem:/ {print $3 \"/\" $2}'"
    run: root.visible
    interval: 1000
  }

  Poller {
    id: whoami
    command: "whoami"
    run: root.visible 
    interval: 1000
  }

  Poller {
    id: gpumem
    command: "nvidia-smi --query-gpu=temperature.gpu --format=csv,noheader | awk -F',' '{print $1}'"
    run: root.visible 
    interval: 1000
  }

  Poller {
    id: cpu 
    command: "sensors | grep \"k10temp\" -A 3 | awk 'FNR == 3 {print $2}'"
    run: root.visible
    interval: 1000
  }

  Poller {
    id: uptime
    command: "awk '{d=int($1/86400); h=int($1%86400/3600); m=int($1%3600/60); if (d>0) printf \"%dd %dh %dm\\n\", d, h, m; else printf \"%dh %dm\\n\", h, m}' /proc/uptime"
    run: root.visible
    interval: 1000
  }
}
