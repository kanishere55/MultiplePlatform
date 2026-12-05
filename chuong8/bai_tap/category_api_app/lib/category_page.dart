import 'package:category_api_app/category.dart';
import 'package:category_api_app/category_repository.dart';
import 'package:category_api_app/session_helper.dart';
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
  String? _email;

  @override
  void initState() {
    super.initState();
    _loadData();
    _loadEmail();
  }

  void _loadData() async {
    var data = await CategoryRepository.getCategories();
    setState(() {
      list = data;
    });
  }

  //Đọc email đã lưu, có email nghĩa là đã đăng nhập
  void _loadEmail() async {
    String? eml = await SessionHelper.email;
    setState(() {
      _email = eml;
    });
  }

  void _search() async {
    String keyword = keywordController.text.trim();
    if (keyword.isEmpty) {
      _loadData();
    } else {
      var data = await CategoryRepository.search(keyword);
      setState(() {
        list = data;
      });
    }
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
      endDrawer: Drawer(
        child: SafeArea(
          child: Column(
            children: [
              if (_email == null) ...[
                ElevatedButton.icon(
                  onPressed: _login,
                  label: Text('Login'),
                  icon: Icon(Icons.login),
                ),
              ] else ...[
                ElevatedButton.icon(
                  onPressed: _logout,
                  label: Text('Logout'),
                  icon: Icon(Icons.logout),
                ),
              ],
            ],
          ),
        ),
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

  void _login() async {
    var result = await Navigator.pushNamed(context, '/login');
    if (result == true) {
      _loadEmail();
    }
  }

  void _logout() async {
    await SessionHelper.delete();
    setState(() {
      _email = null;
    });
  }

  void _showMessage(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  void _save(Category obj, bool isAdd) async {
    //Thêm, sửa cần token; chưa đăng nhập thì báo
    String? token = await SessionHelper.token;
    if (token != null) {
      int ret = isAdd
          ? await CategoryRepository.add(obj, token)
          : await CategoryRepository.edit(obj, token);
      if (!mounted) return;
      if (ret > 0) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(isAdd ? 'Insert success' : 'Update success')),
        );
        _loadData();
        Navigator.pop(context);
      }
    } else {
      _showMessage('Please login');
    }
  }

  void _delete(int id) async {
    String? token = await SessionHelper.token;
    if (token != null) {
      int ret = await CategoryRepository.delete(id, token);
      if (!mounted) return;
      if (ret > 0) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Delete success')));
        _loadData();
      }
    } else {
      _showMessage('Please login');
    }
  }
}
