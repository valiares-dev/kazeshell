pragma Singleton

import Quickshell

Singleton {
  property bool open: false
  function toggle(): void { open = !open }
}
