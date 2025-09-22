import 'package:flutter/material.dart';
import 'package:healthyfish/png.dart';
import 'package:dio/dio.dart';

class Recepies extends StatefulWidget {
  final dynamic user_idd;

  Recepies({super.key, this.user_idd});

  @override
  State<Recepies> createState() => _RecepiesState();
}

class _RecepiesState extends State<Recepies> {
  List datas = [];
  List chit=['assets/barbequed.jpeg','assets/tilapiaa.jpeg','assets/thaistyle.jpeg',"assets/seefish.jpeg",'assets/grilledsquidsalad.jpeg','assets/kilimeen.jpeg','assets/fishghreerice.jpeg','assets/pomfrett.jpeg','assets/kilimeen.jpeg'];
  bool _isred = false;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    makePostRequest();
  }

  Future<void> makePostRequest() async {
    final dio = Dio();
    final url =
        'https://meatshop.b4production.com/index.php?route=api/completeapi/getRecipes&api_token=';

    final formData = FormData.fromMap({
      'user_id': widget.user_idd,
      'key':
          'koFCpCMzm8hhn9ULj0BnUzZkpqM3rg9Mqdii3FwPRjBwZFQWriIJYgB5jjOhNIyasSl4RrmCFLW3tHDRtI39viQbYEP7nEkYvba2wstThYWjvkndZq0zaXJaWjuqeZo8vR3MMHa6OhBDKsFPmWOlIM4H1TgB1fudQndGKzUPg8YhAoaAoCxZ562zjbQdPO73ZkwyPV7iOIkyH11ZLAN42a5dgLH22Rs1VasEWBKdfkqMLPfDbLQpF9Ofqah4fqwc'
    });

    try {
      final response = await dio.post(url, data: formData);
      print(response.data);

      setState(() {
        datas = response.data['data'];
        _isLoading = false;
      });
    } catch (e) {
      print("Error fetching data: $e");
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.blue[700],
        centerTitle: false,
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.search, color: Colors.white),
          ),
          IconButton(
            onPressed: () {
              setState(() {
                _isred = !_isred;
              });
            },
            icon: Icon(Icons.favorite,
                color: _isred ? Colors.red : Colors.white),
          ),
        ],
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back, color: Colors.white, size: 30),
        ),
        title: Text("Recepies", style: TextStyle(color: Colors.white)),
      ),
      body: SafeArea(
        child: _isLoading
            ? Center(child: CircularProgressIndicator())
            : Container(
                color: Color.fromARGB(255, 233, 227, 227),
                padding: EdgeInsets.symmetric(
                  horizontal: screenWidth * 0.07,
                  vertical: 10,
                ),
                child: datas.isEmpty
                    ? Center(child: Text("No recipes found"))
                    : GridView.builder(
                        itemCount: datas.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                          childAspectRatio:
                              (MediaQuery.of(context).size.width /
                                      MediaQuery.of(context).size.height) *
                                  1.3,
                        ),
                        itemBuilder: (BuildContext context, int indexx) {
                          final item = datas[indexx];
                          //final imageUrl = item['image'];
                          final imagePath = chit[indexx];
                          

                          return Container(
                            color: Colors.white,
                            child: Column(
                              children: [
                                Expanded(
                                  child: InkWell(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => png(
                                            h: item['name'] ?? '',
                                            i: chit[indexx],
                                            ingrediants: item['ingredients']!=null
                                            ? item['ingredients'].toString().split(',').map((e)=>e.trim()).toList()
                                            :[]
                                            ,
                                            dis:item['description']!=null
                                            ? item['description'].toString().split(',').map((e)=>e.trim()).toList()
                                             :[],
                                          ),
                                        ),
                                      );
                                    },
                                    child: Image.asset(imagePath,fit: BoxFit.cover,
                                    width: double.infinity,
                                    errorBuilder: (context,error,StackTrace)=>Icon(Icons.broken_image),)
                                  ),
                                ),
                                Container(
                                  padding: EdgeInsets.symmetric(vertical: 8),
                                  width: double.infinity,
                                  child: Text(
                                    item['name'] ?? '',
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                    maxLines: 1,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
              ),
      ),
    );
  }
}
