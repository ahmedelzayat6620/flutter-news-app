import 'package:flutter/material.dart';
import 'package:news/feature/home/data/api/api_app.dart';
import 'package:news/feature/home/data/model/articales_model.dart';
import 'package:news/feature/home/veiw/screen/details_screen.dart';
import 'package:news/feature/home/veiw/widget/image_item_widget.dart';
import 'package:news/network/result_friebase.dart';
import 'package:news/utils/app_dialog.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  static const routeName = 'HomeScreen';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
    List<Articles> articles = [];
  bool isLoading = false;
@override
void initState() {
  super.initState();
  getArticales();
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff202020),
      appBar: AppBar(
        backgroundColor: Color(0xff1877F2),
        title: Text('News App', style: Theme.of(context).textTheme.bodyLarge),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemBuilder: (context, index) {
          return ImageItemWidget(
            image: articles[index].urlToImage ?? dummyImage,
            title: articles[index].title ?? '',
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context)=>DetailsScreen(articles: articles[index]),
                )
              );
              
            },
          );
        },
        itemCount: articles.length,
      ),
    );
  }

    Future<void> getArticales() async {
      isLoading = true;

final result = await HomeApi.getDataHome();
if (result is SuccessApi<ArticlesModel>) {
  articles = result.data?.articles ?? [];
  isLoading = false;
} else if (result is ErroApi<ArticlesModel>) {
  AppDialog.showError(context, error: result.messageError);
  isLoading = false;
}

setState(() {});

  }
}

String dummyImage =
    'https://images.theconversation.com/files/651621/original/file-20250226-32-jxjhmy.jpg?ixlib=rb-4.1.0&rect=0%2C0%2C5991%2C3997&q=20&auto=format&w=320&fit=clip&dpr=2&usm=12&cs=strip';
