import 'package:flutter/material.dart';
import 'package:news_app/Network/NetworkClient.dart';
import 'package:news_app/Screens/DetailScreen.dart';

class HomeScreen extends StatefulWidget {
  @override
  HomeScreenState createState() => HomeScreenState();
}

class HomeScreenState extends State<HomeScreen> {
  NetworkClient client = NetworkClient();
  List<dynamic> articles = [];
  String selectedCategory = 'general';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await fetchNews(selectedCategory);
    });
  }

  Future<void> fetchNews(String category) async {
    setState(() {
      articles = [];
    });

    try {
      List<dynamic> newsArticles = await client.fetchNewsByCategory(category);
      setState(() {
        articles = newsArticles;
        selectedCategory = category;
      });
    } catch (error) {
      print(error);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Headlines Egypt'),
      ),
      body: articles.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: articles.length,
              itemBuilder: (context, index) {
                final article = articles[index];

                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailScreen(article: article),
                      ),
                    );
                  },
                  child: Card(
                    margin: const EdgeInsets.all(10.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        article['urlToImage'] != null
                            ? ClipRRect(
                                borderRadius: BorderRadius.vertical(
                                    top: Radius.circular(10)),
                                child: Image.network(
                                  article['urlToImage'],
                                  width: double
                                      .infinity,
                                  height:
                                      200,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Container(
                                      height: 200,
                                      color: Colors.grey[200],
                                      child: Icon(Icons.broken_image, size: 50),
                                    );
                                  },
                                ),
                              )
                            : Container(
                                height: 200,
                                color: Colors.grey[200],
                                child:
                                    Center(child: Icon(Icons.image_not_supported, size: 50)),
                              ),
                        Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Text(
                            article['title'],
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _getSelectedIndex(),
        onTap: (index) {
          switch (index) {
            case 0:
              fetchNews('general');
              break;
            case 1:
              fetchNews('sports');
              break;
            case 2:
              fetchNews('science');
              break;
            case 3:
              fetchNews('technology');
              break;
            case 4:
              fetchNews('entertainment');
              break;
          }
        },
        backgroundColor: Colors.black,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.collections),
            label: 'general',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.sports),
            label: 'Sports',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.science),
            label: 'Science',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.computer),
            label: 'Technology',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.movie),
            label: 'Entertainment',
          ),
        ],
      ),
    );
  }

  int _getSelectedIndex() {
    switch (selectedCategory) {
      case'general':
        return 0 ;
      case 'sports':
        return 1;
      case 'science':
        return 2;
      case 'technology':
        return 3;
      case 'entertainment':
        return 4;
      default:
        return 0;
    }
  }
}
