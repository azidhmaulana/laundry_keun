import 'package:flutter/material.dart';
import 'package:laundry_keun/detailPage/detail_laundry_page.dart';
import 'package:laundry_keun/utils/my_button.dart';
import 'package:laundry_keun/dummyData/laundry_place.dart';

class HomePage extends StatelessWidget {

  const HomePage({Key? key, }):super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          children: [
            Container(
              padding: EdgeInsets.all(20),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Location",
                        style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w300,
                            color: Colors.grey.shade500),
                      ),
                      const SizedBox(
                        height: 3.0,
                      ),
                      RichText(
                        text: TextSpan(children: [
                          TextSpan(
                              text: 'Bandung, Buahbatu',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 18,
                              )),
                          WidgetSpan(
                              child: Icon(
                            Icons.expand_more,
                            color: Colors.grey,
                            size: 18,
                          ))
                        ]),
                      ),
                    ],
                  ),
                  Expanded(child: Container()),
                  Container(
                    width: 48,
                    height: 48,
                    child: ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: SizedBox.fromSize(
                            size: const Size.fromRadius(20),
                            child: Image.asset("assets/images/yazid.jpg"))),
                  )
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Container(
                    width: MediaQuery.of(context).size.width - 100,
                    height: 48,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10)),
                    child: TextFormField(
                      decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: "Cari Laundry Favoritmu ...",
                          hintStyle: TextStyle(
                            color: Colors.black.withOpacity(0.2),
                          ),
                          prefixIcon: const Icon(
                            Icons.search,
                            color: Colors.grey,
                          )),
                    ),
                  ),
                  const SizedBox(width: 12),
                  InkWell(
                    onTap: () {
                      print('ini filter');
                    },
                    child: Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                          color: Colors.blue,
                          borderRadius: BorderRadius.circular(10)),
                      child: const Icon(
                        Icons.tune,
                        color: Colors.white,
                      ),
                    ),
                  )
                ],
              ),
            ),
            Container(
              margin: const EdgeInsets.only(left: 20, right: 20, top: 20),
              child: const Row(
                children: [
                  Text(
                    'Kategori',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24,color: Color.fromRGBO(11, 71, 160, 1)),
                  ),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      itemKategori(
                          buttonText: 'Ekonomi',
                          icon: 'assets/images/washing-machine.png'),
                      itemKategori(
                          buttonText: 'Promo', icon: 'assets/images/promo.png'),
                      itemKategori(
                          buttonText: 'Gratis Antar',
                          icon: 'assets/images/delivery-man.png'),
                      itemKategori(
                          buttonText: 'Premium',
                          icon: 'assets/images/premium-quality.png'),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 8,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                ),
              ),
            ),
            SingleChildScrollView(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 20,vertical: 10),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Laundry Terdekat',
                      style: TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 24,color: Color.fromRGBO(11, 71, 160, 1)),
                      ),
                    SizedBox(height: 10),
                    SizedBox(
                      height: 200,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index){
                          final LaundryPlace laundry = laundryPlaceList[index];
                          return Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: Stack(
                                children: [
                                  Container(
                                    width: 300,
                                    height: 180,
                                    color: Colors.blue,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            margin: EdgeInsets.only(right: 10),
                                            width: 40,
                                            height: 40,
                                            decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius: BorderRadius.circular(50)),
                                            child: const Icon(
                                              Icons.place,
                                              color: Colors.blue,
                                            ),
                                          ),
                                          Expanded(
                                            child: Container(
                                              margin: EdgeInsets.symmetric(vertical: 5),
                                              height: 40,
                                              width: 230,
                                              child: Text(
                                                laundry.location,
                                                maxLines: 5,
                                                overflow: TextOverflow.ellipsis,
                                                style: TextStyle(color: Colors.white,fontSize: 12),
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                  Align(
                                    alignment: Alignment.bottomCenter,
                                    child: Container(
                                      width: 300,
                                      height: 140,
                                      color: Colors.white,
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Text(
                                              laundry.name,
                                              style: TextStyle(
                                                  color: Colors.blue,
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w500
                                              ),
                                            ),
                                            Expanded(
                                              child: Padding(
                                                padding: const EdgeInsets.symmetric(vertical: 8),
                                                child: Row(
                                                  children: [
                                                    Wrap(
                                                      children: List.generate(5, (index){
                                                          return Icon(Icons.star, color: index < laundry.start ? Colors.yellow : Colors.grey);
                                                        }),
                                                    ),
                                                    SizedBox(width: 10),
                                                    Text('(${laundry.start.toString()}.0)'),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            InkWell(
                                              onTap: (){
                                                Navigator.push(context, MaterialPageRoute(builder: (context){
                                                  return DetailLaundryPage(laundry: laundry,);
                                                }));
                                              },
                                              child: Container(
                                                width: 150,
                                                height: 40,
                                                decoration: BoxDecoration(
                                                  color: Colors.blue,
                                                  borderRadius: BorderRadius.circular(50),
                                                ),
                                                child: Padding(
                                                  padding: const EdgeInsets.symmetric(horizontal: 10),
                                                  child: Row(
                                                    children: [
                                                      const Icon(
                                                        Icons.send,
                                                        color: Colors.white,
                                                      ),
                                                      Container(
                                                          alignment: Alignment.center,
                                                          margin: EdgeInsets.symmetric(horizontal: 7),
                                                          child: Text(
                                                            'Laundry Disini',
                                                            style: TextStyle(color: Colors.white),
                                                          )
                                                      )
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            ),
                          );
                        },
                        itemCount: laundryPlaceList.length,
                      ),
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
