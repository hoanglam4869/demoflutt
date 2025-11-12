import 'package:flutter/material.dart';
import '../db/database_helper.dart';
import '../models/hike.dart';
import 'hike_add_page.dart';
import 'hike_edit_page.dart';
import 'hike_view_page.dart';

class HikeListPage extends StatefulWidget {
  const HikeListPage({Key? key}) : super(key: key);

  @override
  State<HikeListPage> createState() => _HikeListPageState();
}

class _HikeListPageState extends State<HikeListPage> {
  List<Hike> _hikes = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _refresh();
  }

  Future<void> _refresh() async {
    setState(() => _loading = true);
    _hikes = await DatabaseHelper.instance.getAllHikes();
    setState(() => _loading = false);
  }

  void _goAdd() async {
    final result = await Navigator.push(context, MaterialPageRoute(builder: (_) => const HikeAddPage()));
    if (result == true) _refresh();
  }

  void _view(Hike hike) async {
    await Navigator.push(context, MaterialPageRoute(builder: (_) => HikeViewPage(hike: hike)));
    _refresh();
  }

  void _edit(Hike hike) async {
    final result = await Navigator.push(context, MaterialPageRoute(builder: (_) => HikeEditPage(existing: hike)));
    if (result == true) _refresh();
  }

  void _delete(Hike hike) async {
    if (hike.id != null) {
      await DatabaseHelper.instance.deleteHike(hike.id!);
      _refresh();
    }
  }

  void _resetDB() async {
    await DatabaseHelper.instance.deleteAllHikes();
    _refresh();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hikes'),
        actions: [
          IconButton(icon: const Icon(Icons.delete_forever), onPressed: _resetDB),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _hikes.isEmpty
          ? const Center(child: Text('No hikes yet. Tap + to add.'))
          : ListView.builder(
        itemCount: _hikes.length,
        itemBuilder: (_, i) {
          final h = _hikes[i];
          return ListTile(
            title: Text(h.name),
            subtitle: Text('${h.location} • ${h.date} • ${h.lengthKm} km'),
            onTap: () => _view(h),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(icon: const Icon(Icons.edit), onPressed: () => _edit(h)),
                IconButton(icon: const Icon(Icons.delete), onPressed: () => _delete(h)),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _goAdd,
        child: const Icon(Icons.add),
      ),
    );
  }
}
