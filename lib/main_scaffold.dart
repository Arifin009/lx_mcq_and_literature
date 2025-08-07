import 'package:flutter/material.dart';
import 'HomeScreen.dart';
import 'WebViewPage.dart';
import 'package:flutter/services.dart';

class MainScaffold extends StatefulWidget {
  static final GlobalKey<_MainScaffoldState> globalKey = GlobalKey<_MainScaffoldState>();

  MainScaffold({Key? key}) : super(key: globalKey);

  static void openWebView(String title, String url) {
    globalKey.currentState?.showWebView(title, url);
  }

  @override
  _MainScaffoldState createState() => _MainScaffoldState();
}

class _MainScaffoldState extends State<MainScaffold> {
  int _selectedIndex = 0;

  String? _webViewUrl;
  String? _webViewTitle;

  void _onTabTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });

    switch (index) {
      case 0:
        setState(() {
          _webViewUrl = null;
          _webViewTitle = null;
        });
        break;
      case 1:
        showWebView("LXMCQ", "https://lxmcq.com/");
        break;
      case 2:
        showWebView("BCS", "https://lxmcq.com/live/bisies");
        break;
      case 3:
        showWebView("LXNOTES", "https://lxnotes.com/");
        break;
      case 4:
        showWebView("Hand Notes", "https://literaturexpres.com/");
        break;
    }
  }


  void showWebView(String title, String url) {
    setState(() {
      _webViewTitle = title;
      _webViewUrl = url;
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget currentScreen;

    if (_webViewUrl != null && _webViewTitle != null) {
      currentScreen = Column(
        children: [
          AppBar(
            title: Text(
              _webViewTitle!,
              style: const TextStyle(color: Colors.white),
            ),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () {
                setState(() {
                  _webViewUrl = null;
                  _webViewTitle = null;
                });
              },
            ),
            backgroundColor: const Color(0xFF119B8C),
            actions: [
              IconButton(
                icon: const Icon(Icons.exit_to_app, color: Colors.white),
                tooltip: 'Exit',
                onPressed: () async {
                  final shouldExit = await showDialog<bool>(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Exit Confirmation'),
                      content: const Text('Do you really want to exit?'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(false),
                          child: const Text('No'),
                        ),
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(true),
                          child: const Text('Yes'),
                        ),
                      ],
                    ),
                  );
                  if (shouldExit == true) {
                    SystemNavigator.pop();
                  }
                },
              )
            ],
          ),

          Expanded(
            child: WebViewPage(title: _webViewTitle!, url: _webViewUrl!),
          ),
        ],
      );
    } else {
      currentScreen = HomeScreen();
    }

    return Scaffold(
      body: currentScreen,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Color(0xFF0F4C47),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        onTap: _onTabTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.school), label: 'LXMCQ'),
          BottomNavigationBarItem(icon: Icon(Icons.book), label: 'BCS'),
          BottomNavigationBarItem(icon: Icon(Icons.notes), label: 'LXNOTES'),
          BottomNavigationBarItem(icon: Icon(Icons.note_alt), label: 'Hand Notes'),
        ],
      ),
    );
  }
}
