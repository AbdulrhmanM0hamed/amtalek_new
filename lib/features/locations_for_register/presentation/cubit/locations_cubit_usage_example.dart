// /// مثال على استخدام LocationsCubit في صفحة Flutter
// /// 
// /// يمكنك نسخ هذا الكود واستخدامه في أي صفحة تريد عرض الدول أو المدن فيها

// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import '../../../../core/services/service_locator.dart';
// import '../cubit/locations_cubit.dart';

// // مثال 1: صفحة عرض الدول
// class CountriesExamplePage extends StatelessWidget {
//   const CountriesExamplePage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('الدول')),
//       body: BlocProvider(
//         create: (context) => getIt<LocationsCubit>()..getCountries(),
//         child: BlocBuilder<LocationsCubit, LocationsState>(
//           builder: (context, state) {
//             if (state is CountriesLoading) {
//               return const Center(child: CircularProgressIndicator());
//             } else if (state is CountriesLoaded) {
//               return ListView.builder(
//                 itemCount: state.countries.length,
//                 itemBuilder: (context, index) {
//                   final country = state.countries[index];
//                   return ListTile(
//                     leading: Image.network(
//                       country.image,
//                       width: 50,
//                       height: 50,
//                       fit: BoxFit.cover,
//                     ),
//                     title: Text(country.titleAr),
//                     subtitle: Text(country.titleEn),
//                   );
//                 },
//               );
//             } else if (state is CountriesError) {
//               return Center(child: Text(state.message));
//             }
//             return const SizedBox.shrink();
//           },
//         ),
//       ),
//     );
//   }
// }

// // مثال 2: صفحة عرض المدن مع Pagination
// class CitiesExamplePage extends StatelessWidget {
//   const CitiesExamplePage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('المدن')),
//       body: BlocProvider(
//         create: (context) => getIt<LocationsCubit>()..getCities(),
//         child: BlocBuilder<LocationsCubit, LocationsState>(
//           builder: (context, state) {
//             if (state is CitiesLoading) {
//               return const Center(child: CircularProgressIndicator());
//             } else if (state is CitiesLoaded) {
//               return NotificationListener<ScrollNotification>(
//                 onNotification: (scrollInfo) {
//                   // تحميل المزيد عند الوصول لنهاية القائمة
//                   if (scrollInfo.metrics.pixels ==
//                           scrollInfo.metrics.maxScrollExtent &&
//                       !state.isLoadingMore) {
//                     final cubit = context.read<LocationsCubit>();
//                     if (cubit.canLoadMore) {
//                       cubit.loadMoreCities();
//                     }
//                   }
//                   return false;
//                 },
//                 child: ListView.builder(
//                   itemCount: state.cities.length + (state.isLoadingMore ? 1 : 0),
//                   itemBuilder: (context, index) {
//                     if (index >= state.cities.length) {
//                       // Loading indicator في نهاية القائمة
//                       return const Center(
//                         child: Padding(
//                           padding: EdgeInsets.all(16.0),
//                           child: CircularProgressIndicator(),
//                         ),
//                       );
//                     }

//                     final city = state.cities[index];
//                     return Card(
//                       margin: const EdgeInsets.symmetric(
//                         horizontal: 16,
//                         vertical: 8,
//                       ),
//                       child: ListTile(
//                         leading: Image.network(
//                           city.mobileImage,
//                           width: 60,
//                           height: 60,
//                           fit: BoxFit.cover,
//                         ),
//                         title: Text(city.titleAr),
//                         subtitle: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(city.country.titleAr),
//                             Text('العقارات: ${city.countProperties}'),
//                             Text('المشاريع: ${city.countProjects}'),
//                           ],
//                         ),
//                         isThreeLine: true,
//                       ),
//                     );
//                   },
//                 ),
//               );
//             } else if (state is CitiesError) {
//               return Center(child: Text(state.message));
//             }
//             return const SizedBox.shrink();
//           },
//         ),
//       ),
//     );
//   }
// }

// // مثال 3: استخدام الـ Cubit بدون BlocProvider (في حالة استخدام existing cubit)
// class LocationsUsageExample extends StatefulWidget {
//   const LocationsUsageExample({super.key});

//   @override
//   State<LocationsUsageExample> createState() => _LocationsUsageExampleState();
// }

// class _LocationsUsageExampleState extends State<LocationsUsageExample> {
//   late final LocationsCubit _locationsCubit;

//   @override
//   void initState() {
//     super.initState();
//     _locationsCubit = getIt<LocationsCubit>();
//     // جلب البيانات
//     _locationsCubit.getCountries();
//     // أو
//     // _locationsCubit.getCities();
//   }

//   @override
//   void dispose() {
//     _locationsCubit.close();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('الدول والمدن')),
//       body: BlocBuilder<LocationsCubit, LocationsState>(
//         bloc: _locationsCubit,
//         builder: (context, state) {
//           // نفس الـ builder السابق
//           return const Center(child: Text('Example'));
//         },
//       ),
//     );
//   }
// }
