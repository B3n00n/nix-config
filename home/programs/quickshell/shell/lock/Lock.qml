pragma ComponentBehavior: Bound
import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland

Scope {
    LockContext {
        id: lockContext
        onUnlocked: session.locked = false
    }

    WlSessionLock {
        id: session

        LockSurface {
            context: lockContext
        }
    }

    IpcHandler {
        target: "lock"

        function lock(): void {
            if (session.locked) return;
            lockContext.reset();
            session.locked = true;
        }
    }
}
