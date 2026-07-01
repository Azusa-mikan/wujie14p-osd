import Gio from 'gi://Gio';
import * as Main from 'resource:///org/gnome/shell/ui/main.js';

const DBUS_IFACE = `
<node>
  <interface name="org.gnome.Shell.Extensions.EcPower">
    <method name="ShowOsd">
      <arg type="s" name="mode" direction="in"/>
    </method>
  </interface>
</node>`;

const ICONS = {
  quiet:      'battery-good-symbolic',
  balanced:   'battery-full-symbolic',
  unleashed:  'battery-full-charged-symbolic',
};
const LABELS = {
  quiet:      '省电模式',
  balanced:   '均衡模式',
  unleashed:  '性能模式',
};

export default class EcPowerOsd {
  enable() {
    this._dbus = Gio.DBusExportedObject.wrapJSObject(DBUS_IFACE, this);
    this._dbus.export(Gio.DBus.session, '/org/gnome/Shell/Extensions/EcPower');
  }

  ShowOsd(mode) {
    const icon = Gio.ThemedIcon.new(ICONS[mode] || 'dialog-information');
    Main.osdWindowManager.showAll(icon, LABELS[mode] || mode, null, null);
}

  disable() {
    this._dbus?.unexport();
    this._dbus = null;
  }
}
