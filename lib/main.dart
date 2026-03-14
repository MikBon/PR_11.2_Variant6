import 'package:flutter/material.dart';
import 'features/auth/auth_service.dart';
import 'features/graphql/graphql_service.dart';
import 'features/websocket/websocket_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Network Dashboard",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  final AuthService authService = AuthService();
  final GraphQLService graphQLService = GraphQLService();
  final WebSocketService webSocketService = WebSocketService();

  String status = "System ready";
  List<String> countries = [];
  List<String> messages = [];

  bool loading = false;

  final TextEditingController messageController = TextEditingController();

  Future<void> login() async {

    setState(() => loading = true);

    bool success = await authService.login("demo", "123");

    setState(() {
      status = success ? "JWT login successful" : "Login failed";
      loading = false;
    });
  }

  Future<void> loadGraphQL() async {

    setState(() => loading = true);

    final result = await graphQLService.getCountries();

    if (!result.hasException) {

      final data = result.data?['countries'];

      setState(() {
        countries = data
            .take(6)
            .map<String>((c) => "${c['name']} (${c['capital']})")
            .toList();
      });

    }

    setState(() {
      status = "GraphQL data loaded";
      loading = false;
    });
  }

  Future<void> connectSocket() async {

    await webSocketService.connect();

    webSocketService.onMessage = (msg) {

      setState(() {
        messages.add(msg);
      });

    };

    // тестове повідомлення
    webSocketService.sendMessage("Hello from Flutter");

    setState(() {
      status = "WebSocket connected";
    });

  }

  void sendMessage() {

    String text = messageController.text;

    if (text.isEmpty) return;

    webSocketService.sendMessage(text);

    messageController.clear();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: SafeArea(

        child: Column(

          children: [

            /// HEADER
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.indigo, Colors.blue],
                ),
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(25),
                ),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Network Features",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "Dio • GraphQL • WebSocket",
                    style: TextStyle(color: Colors.white70),
                  )
                ],
              ),
            ),

            const SizedBox(height: 10),

            /// STATUS
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [

                      const Icon(Icons.info_outline),

                      const SizedBox(width: 10),

                      Expanded(child: Text(status)),

                      if (loading)
                        const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )

                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),

            /// ACTION BUTTONS
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(

                children: [

                  _actionButton(
                    icon: Icons.login,
                    text: "Login",
                    onTap: login,
                  ),

                  _actionButton(
                    icon: Icons.cloud,
                    text: "GraphQL",
                    onTap: loadGraphQL,
                  ),

                  _actionButton(
                    icon: Icons.wifi,
                    text: "WebSocket",
                    onTap: connectSocket,
                  ),

                ],
              ),
            ),

            const SizedBox(height: 15),

            /// GRAPHQL DATA
            _sectionTitle("GraphQL Countries"),

            SizedBox(
              height: 150,
              child: ListView.builder(
                itemCount: countries.length,
                itemBuilder: (context, index) {

                  return Card(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 4,
                    ),
                    child: ListTile(
                      leading: const Icon(Icons.public),
                      title: Text(countries[index]),
                    ),
                  );

                },
              ),
            ),

            /// CHAT
            _sectionTitle("WebSocket Chat"),

            Expanded(

              child: ListView.builder(

                itemCount: messages.length,

                itemBuilder: (context, index) {

                  return Container(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 4,
                    ),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.indigo.shade50,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(messages[index]),
                  );

                },

              ),

            ),

            /// INPUT
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(

                children: [

                  Expanded(
                    child: TextField(
                      controller: messageController,
                      decoration: const InputDecoration(
                        hintText: "Enter message...",
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),

                  const SizedBox(width: 8),

                  IconButton(
                    icon: const Icon(Icons.send),
                    onPressed: sendMessage,
                  )

                ],

              ),
            )

          ],

        ),

      ),

    );
  }

  Widget _actionButton({
    required IconData icon,
    required String text,
    required VoidCallback onTap,
  }) {

    return Expanded(

      child: Padding(

        padding: const EdgeInsets.symmetric(horizontal: 4),

        child: ElevatedButton.icon(

          icon: Icon(icon),
          label: Text(text),
          onPressed: onTap,

        ),

      ),

    );
  }

  Widget _sectionTitle(String text) {

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 5),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}