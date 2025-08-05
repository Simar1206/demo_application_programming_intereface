import 'package:demo_application_programming_intereface/api_model.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Future<dynamic> apiInit;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    apiInit = testApi();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Api News-Letter"),
        centerTitle: true,
        elevation: 2,
      ),
      body: Container(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: FutureBuilder<dynamic>(
                future: apiInit,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasError) {
                    return Text('Unexpected ${snapshot.error} has occured');
                  } else if (snapshot.hasData) {
                    final ApiModel apiModel = snapshot.data!;
                    final List<Article> articles = apiModel.articles;
                    return ListView.builder(
                      itemCount: articles.length,
                      itemBuilder: (context, index) {
                        final newsarticles = articles[index];

                        return Center(
                          child: Card(
                            //color: Colors.blue[300 + (index % 5) * 100],
                            elevation: 3,
                            shape: RoundedRectangleBorder(),
                            margin: const EdgeInsets.all(7),
                            child: Padding(
                              padding: const EdgeInsets.all(10.0),
                              child: Column(
                                children: [
                                  //* title
                                  Text(
                                    textAlign: TextAlign.center,
                                    newsarticles.title,
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontFamily: 'Romenesco',
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      //* News Title
                                      Text(
                                        'author: ${newsarticles.author}',
                                        style: TextStyle(
                                          color: Color(0xff707070),
                                          fontSize: 15,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 10),
                                  //* discription
                                  Text(newsarticles.description),

                                  const SizedBox(height: 5),
                                  //* Content
                                  Text(newsarticles.content),
                                  const SizedBox(height: 10),
                                  //*published
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      Text(
                                        'Published: ${newsarticles.publishedAt}',
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Color(0xff707070),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  }
                  return Container();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
