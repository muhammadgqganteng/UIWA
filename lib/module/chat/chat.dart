import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../model/user_model.dart';
import '../../service/user_service.dart';

class Chat extends StatefulWidget {
  const Chat({super.key});

  @override
  State<Chat> createState() => _ChatState();
}

class _ChatState extends State<Chat> {
  List<UserModel> users = [];
  bool isLoading = true;
  final UserService userService = UserService();

  @override
  void initState() {
    super.initState();
    fetchUsers();
  }

  Future<void> fetchUsers() async {
    try {
      final fetchedUsers = await userService.fetchUser();
      setState(() {
        users = fetchedUsers;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });

    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        titleSpacing: 0,
        title: InkWell(
          onTap: () {},
          child: Row(
            children: [
              SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Clone WA',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.camera_alt, color: Colors.white),
            onPressed: () {},
          ),
          PopupMenuButton<int>(
            color: Colors.grey[900],
            icon: Icon(Icons.more_vert, color: Colors.white),
            onSelected: (v) {},
            itemBuilder: (ctx) => [
              PopupMenuItem(
                value: 1,
                child: Text(
                  'View contact',
                  style: TextStyle(color: Colors.white),
                ),
              ),
              PopupMenuItem(
                value: 2,
                child: Text(
                  'Media, links, and docs',
                  style: TextStyle(color: Colors.white),
                ),
              ),
              PopupMenuItem(
                value: 3,
                child: Text('Search', style: TextStyle(color: Colors.white)),
              ),
              PopupMenuItem(
                value: 4,
                child: Text('Wallpaper', style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 12.0,
              vertical: 10.0,
            ),
            child: TextField(
              readOnly: true,
              onTap: () {},
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search, color: Colors.grey[600]),
                hintText: 'Tanya Meta AI atau Cari',
                hintStyle: TextStyle(color: Colors.grey[600]),
                filled: true,
                fillColor: Colors.grey[850],
                contentPadding: EdgeInsets.symmetric(vertical: 12.0),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.transparent),
                  borderRadius: BorderRadius.circular(24.0),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.transparent),
                  borderRadius: BorderRadius.circular(24.0),
                ),
              ),
            ),
          ),
          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4.0),
                  child: ChoiceChip(
                    label: Text('Semua'),
                    selected: true,
                    selectedColor: Colors.grey[700],
                    backgroundColor: Colors.grey[800],
                    labelStyle: TextStyle(color: Colors.white),
                    onSelected: (bool selected) {},
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4.0),
                  child: ChoiceChip(
                    label: Text('Belum dibaca'),
                    selected: false,
                    selectedColor: Colors.green[700],
                    backgroundColor: Colors.grey[800],
                    labelStyle: TextStyle(color: Colors.white),
                    onSelected: (bool selected) {},
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4.0),
                  child: ChoiceChip(
                    label: Text('Favorit'),
                    selected: false,
                    selectedColor: Colors.green[700],
                    backgroundColor: Colors.grey[800],
                    labelStyle: TextStyle(color: Colors.white),
                    onSelected: (bool selected) {},
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4.0),
                  child: ChoiceChip(
                    label: Text('Grup'),
                    selected: false,
                    selectedColor: Colors.green[700],
                    backgroundColor: Colors.grey[800],
                    labelStyle: TextStyle(color: Colors.white),
                    onSelected: (bool selected) {},
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4.0),
                  child: ChoiceChip(
                    label: Icon(Icons.add),
                    selected: false,
                    selectedColor: Colors.green[700],
                    backgroundColor: Colors.grey[800],
                    onSelected: (bool selected) {},
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: isLoading
                ? Center(child: CircularProgressIndicator())
                : ListView.separated(
                    itemCount: users.length,
                    separatorBuilder: (context, index) =>
                        Divider(color: Colors.grey[700]),
                    itemBuilder: (context, index) {
                      final user = users[index];
                      return ListTile(
                        leading: CircleAvatar(
                          backgroundImage: NetworkImage(user.avatar),
                        ),
                        title: Text(
                          '${user.firstName} ${user.lastName}',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        subtitle: Text(
                          'Last message preview...',
                          style: TextStyle(color: Colors.grey[400]),
                        ),
                        trailing: Text(
                          '12:34',
                          style: TextStyle(
                            color: Colors.grey[400],
                            fontSize: 12,
                          ),
                        ),
                        onTap: () {
                          // Handle chat item tap
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
