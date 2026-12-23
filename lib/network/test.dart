import 'dart:developer';
import 'dart:io';
import 'dart:nativewrappers/_internal/vm/lib/internal_patch.dart';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:mini_app/network/test_response_model.dart';
import 'package:rxdart/streams.dart';
import 'package:rxdart/subjects.dart';
import 'package:http/http.dart' as http;
// abstract class RxResponseInt<T> {
//   T empty;
//   BehaviorSubject<T> dataFetcher;
//   Map? map;
//   BehaviorSubject? dataFetcher2;

//   RxResponseInt({
//     required this.empty,
//     required this.dataFetcher,
//     this.map,
//     this.dataFetcher2,
//   });

//   dynamic handleSuccessWithReturn(T data) {
//     dataFetcher.sink.add(data);
//     return data;
//   }

//   dynamic handleErrorWithReturn(dynamic error) {
//     log(error.toString());
//     dataFetcher.sink.addError(error);
//     throw error;
//   }

//   void clean() {
//     dataFetcher.sink.add(empty);
//   }

//   void dispose() {
//     dataFetcher.close();
//   }
// }

// const String url = "https://Domain.com/api/v1/";

// final class PlayListApi {
//   static final PlayListApi _singleton = PlayListApi._internal();
//   PlayListApi._internal();
//   static PlayListApi get instance => _singleton;

//   Future<PlayListResponseModel> playListApi() async {
//     try {
//       Response response = await getHttp(Endpoints.playList());
//       if (response.statusCode == 200) {
//         // final data = json.decode(json.encode(response.data));
//         final data =
//             PlayListResponseModel.fromRawJson(json.encode(response.data));
//         return data;
//       } else {
//         throw DataSource.DEFAULT.getFailure();
//       }
//     } catch (error) {
//       rethrow;
//     }
//   }
// }

// final class PlayListRX extends RxResponseInt<PlayListResponseModel> {
//   final api = PlayListApi.instance;

//   PlayListRX({required super.empty, required super.dataFetcher});

//   ValueStream get articleSteam => dataFetcher.stream;

//   Future<void> playListRX() async {
//     try {
//       PlayListResponseModel data = await api.playListApi();
//       handleSuccessWithReturn(data);
//     } catch (error) {
//       return handleErrorWithReturn(error);
//     }
//   }

//   @override
//   handleErrorWithReturn(dynamic error) {
//     if (error is DioException) {
//       if (error.response?.statusCode == 422) {
//         ToastUtil.showShortToast(error.response!.data["message"]);
//       } else {
//         ToastUtil.showShortToast(error.response!.data["message"]);
//       }
//     }
//     log(error.toString());
//     dataFetcher.sink.addError(error);
//     // throw error;
//     return false;
//   }
// }

// DeleteAccountRx deleteAccountRxObj = DeleteAccountRx(
//   empty: {},
//   dataFetcher: BehaviorSubject<Map>(),
// );
// PrivacyPolicyRX privacyPolicyRXObj = PrivacyPolicyRX(
//   empty: PrvacyPolicyResponseModel(),
//   dataFetcher: BehaviorSubject<PrvacyPolicyResponseModel>(),
// );

// const String baseUrl =  'https://dummyjson.com';

// abstract class RxBase<T> {
//   T empty;
//   BehaviorSubject<T> dataFetcher;
//   BehaviorSubject? dataFetcher2;
//   Map? map;
//   RxBase({
//     this.dataFetcher2,
//     this.map,
//     required this.dataFetcher,
//     required this.empty,
//   });

//   dynamic success(T data) {
//     dataFetcher.sink.add(data);
//     return data;
//   }

//   dynamic errorStatus(dynamic error) {
//     dataFetcher.sink.addError(error);
//     throw error;
//   }

//   void clean() {
//     dataFetcher.sink.add(empty);
//   }

//   void dispose() {
//     dataFetcher.close();
//   }
// }

// final class TestApiClass {
//   TestApiClass._internal();
//   static final TestApiClass _singleton = TestApiClass._internal();
//   static TestApiClass get instance => _singleton;

//   Future<TestResponseModel> testApiClass() async {
//     try {
//       final http.Response response = await http.get(Uri.parse(baseUrl));
//       if (response.statusCode == 200) {
//         final data = TestResponseModel.fromRawJson(response.body);
//         return data;
//       } else {
//         throw Exception('API Call Faield');
//       }
//     } catch (error) {
//       rethrow;
//     }
//   }
// }

// final class TestRxClass extends RxBase<TestResponseModel> {
//   TestRxClass({required super.dataFetcher, required super.empty});

//   final api = TestApiClass.instance;
//   ValueStream get value => dataFetcher.stream;

//   Future<void> testRxClass() async {
//     try {
//       TestResponseModel data = await api.testApiClass();
//       return success(data);
//     } catch (error) {
//       return errorStatus(error);
//     }
//   }
// }

// TestRxClass testRxClassObj = TestRxClass(
//   dataFetcher: BehaviorSubject<TestResponseModel>(),
//   empty: TestResponseModel(),
// );

// class TextScreen extends StatefulWidget {
//   const TextScreen({super.key});

//   @override
//   State<TextScreen> createState() => _TextScreenState();
// }

// class _TextScreenState extends State<TextScreen> {
//   // @override
//   // void initState() {
//   //   super.initState();
//   //   testRxClassObj.testRxClass();
//   // }

//   // late Future<TestResponseModel> futureData;

//   // @override
//   // void initState() {
//   //   super.initState();
//   //   futureData = TestApiClass.instance.testApiClass();
//   // }

//   late Future<TestResponseModel> data;
//   @override
//   void initState() {
//     super.initState();
//     data = TestApiClass.instance.testApiClass();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SingleChildScrollView(
//         padding: EdgeInsets.all(20),
//         child: Column(
//           children: [
//             FutureBuilder(
//               future: data,
//               builder: (context, snapshot) {
//                 final data = snapshot.data?.products;

//                 if (snapshot.connectionState == ConnectionState.waiting) {
//                   return CircularProgressIndicator();
//                 }
//                 if (snapshot.hasError) {
//                   return Center(child: Text('Error: ${snapshot.error}'));
//                 }
//                 if (data!.isEmpty) {
//                   return Center(child: Text('There Are No data'));
//                 }
//                 return ListView.builder(
//                   shrinkWrap: true,
//                   padding: EdgeInsets.zero,
//                   physics: BouncingScrollPhysics(),

//                   itemCount: data.length,
//                   itemBuilder: (context, index) {
//                     final item = data[index];
//                     return Text(item.price.toString());
//                   },
//                 );
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   @override
//   void dispose() {
//     super.dispose();
//   }
// }

const String baseUrl = 'httsadflnslajdfnklasjdfklasjdnf';

abstract class RxBase<T> {
  T empty;
  BehaviorSubject<T> dataFetcher;
  BehaviorSubject? dataFetcher2;
  Map? map;
  RxBase({
    required this.dataFetcher,
    required this.empty,
    this.dataFetcher2,
    this.map,
  });

  dynamic successWith(T data) {
    dataFetcher.sink.add(data);
    return data;
  }

  dynamic errorWith(dynamic error) {
    dataFetcher.sink.addError(error);
    throw error;
  }

  void clean() {
    dataFetcher.add(empty);
  }

  void dispose() {
    dataFetcher.close();
  }
}

final class TestApi {
  TestApi._internal();
  static final TestApi _singleton = TestApi._internal();
  static TestApi get instance => _singleton;

  Future<TestResponseModel> testApi() async {
    try {
      final http.Response response = await http.get(Uri.parse(baseUrl));
      if (response.statusCode == 200) {
        final data = TestResponseModel.fromRawJson(response.body);
        return data;
      } else {
        throw Exception('Api Called Faield');
      }
    } on SocketException {
      throw Exception('No Internet');
    } on FormatException {
      throw Exception('Invalid data');
    } catch (error) {
      rethrow;
    }
  }
}

final class TestRx extends RxBase<TestResponseModel> {
  TestRx({required super.dataFetcher, required super.empty});
  final api = TestApi.instance;
  ValueStream get value => dataFetcher.stream;

  Future<void> testRx() async {
    try {
      TestResponseModel data = await api.testApi();
      return successWith(data);
    } catch (error) {
      return errorWith(error);
    }
  }
}

TestRx testRxObj = TestRx(
  dataFetcher: BehaviorSubject<TestResponseModel>(),
  empty: TestResponseModel(),
);

class TestScreen extends StatefulWidget {
  const TestScreen({super.key});

  @override
  State<TestScreen> createState() => _TestScreenState();
}

class _TestScreenState extends State<TestScreen> {
  late Future<TestResponseModel> apiData;
  @override
  void initState() {
    super.initState();
    testRxObj.testRx();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            StreamBuilder(
              stream: testRxObj.dataFetcher,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return Center(child: Text('Error Loading data'));
                }
                final data = snapshot.data;
                return ListView.builder(
                  itemCount: data?.products?.length,
                  itemBuilder: (context, index) {
                    final item = data?.products?[index];
                    return ListTile(
                      title: Text(item?.title ?? ""),
                      subtitle: Text(item?.description ?? ''),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    testRxObj.dispose();
    super.dispose();
  }
}
