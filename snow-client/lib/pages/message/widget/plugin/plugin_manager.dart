import 'package:snowclient/pages/message/widget/plugin/plugin.dart';

class PluginManager {
  List<Plugin> _list = <Plugin>[];

  PluginManager._();

  static PluginManager? _instance;

  static PluginManager getInstance() {
    return _instance ??= PluginManager._();
  }

  void addPlugin(Plugin plugin) {
    _list.add(plugin);
  }

  List<Plugin> getAllPlugin() {
    return _list;
  }
}
