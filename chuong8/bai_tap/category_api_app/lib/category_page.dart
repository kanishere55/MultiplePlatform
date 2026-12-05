import 'package:category_api_app/category.dart';
import 'package:category_api_app/category_repository.dart';
import 'package:flutter/material.dart';

class CategoryPage extends StatefulWidget {
  final String title;
  const CategoryPage({super.key, required this.title});

  @override
  State<StatefulWidget> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
  List<Category> list = [];
  final keywordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() async {
    var data = await CategoryRepository.getCategories();
    setState(() {
      list = data;
    });
  }

  void _search() async {
    String keyword = keywordController.text.trim();
    if (keyword.isEmpty) {
      _loadData();
      return;
    }
    var data = await CategoryRepository.search(keyword);
    setState(() {
      list = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: keywordController,
                    decoration: InputDecoration(labelText: 'Keyword'),
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: _search,
                  label: Text('Search'),
                  icon: Icon(Icons.search),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: list.length,
              itemBuilder: (context, index) {
                Category item = list[index];
                return ListTile(
                  leading: Text('${item.id}'),
                  title: Text(item.name),
                  subtitle: Text(item.description),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        onPressed: () => _showForm(item),
                        icon: Icon(Icons.edit),
                      ),
                      IconButton(
                        onPressed: () => _delete(item.id),
                        icon: Icon(Icons.delete),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showForm(null),
        child: Icon(Icons.add),
      ),
    );
  }

  //obj == null: thêm mới; obj != null: sửa
  void _showForm(Category? obj) {
    final nameController = TextEditingController(text: obj?.name);
    final descriptionController = TextEditingController(text: obj?.description);
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(obj == null ? 'Add Category' : 'Edit Category'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: InputDecoration(labelText: 'Name'),
              ),
              TextField(
                controller: descriptionController,
                decoration: InputDecoration(labelText: 'Description'),
              ),
            ],
          ),
          actions: [
            ElevatedButton.icon(
              onPressed: () {
                var item = Category(
                  id: obj?.id ?? 0,
                  name: nameController.text.trim(),
                  description: descriptionController.text.trim(),
                );
                _save(item, obj == null);
              },
              label: Text('Save'),
              icon: Icon(Icons.save),
            ),
            ElevatedButton.icon(
              onPressed: () => Navigator.pop(context),
              label: Text('Cancel'),
              icon: Icon(Icons.cancel),
            ),
          ],
        );
      },
    );
  }

  void _save(Category obj, bool isAdd) async {
    int ret = isAdd
        ? await CategoryRepository.add(obj)
        : await CategoryRepository.edit(obj);
    if (!mounted) return;
    if (ret > 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(isAdd ? 'Insert success' : 'Update success')),
      );
      _loadData();
      Navigator.pop(context);
    }
  }

  void _delete(int id) async {
    int ret = await CategoryRepository.delete(id);
    if (!mounted) return;
    if (ret > 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Delete success')),
      );
      _loadData();
    }
  }
}
