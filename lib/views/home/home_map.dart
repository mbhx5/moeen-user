
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:moeen_user/utils/extensions.dart';
import 'package:stacked/stacked.dart';
import '../../app/locator.dart';
import '../../utils/image_utils.dart';
import '../../utils/color_utils.dart';
import '../../view_models/main_view_model.dart';
import '../../widgets/loader.dart';

class HomeMap extends StatefulWidget {

  const HomeMap({super.key});

  @override
  State<HomeMap> createState() => _HomeMapState();
}

class _HomeMapState extends State<HomeMap> {

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<MainViewModel>.reactive(
        onViewModelReady: (model) async {
          model.clearMarkers();
          model.requestLocationPermission(context);
          await model.getCurrentLocation();
        },
        viewModelBuilder: () => locator<MainViewModel>(),
        disposeViewModel: false,
        builder: (context, model, child) {
          return Stack(
            children: [

              //Google Map
              if(model.initialPosition != null)
                Column(
                  children: [

                    Expanded(
                      child: Stack(
                        children: [

                          GoogleMap(
                            onMapCreated: (controller) => model.mapController = controller,
                            initialCameraPosition: CameraPosition(target: model.initialPosition!, zoom: 14),
                            markers: model.markers,
                            // polylines: _polylines,
                            mapToolbarEnabled: false,
                            zoomControlsEnabled: false,
                            zoomGesturesEnabled: true,
                            mapType: MapType.normal,
                            myLocationEnabled: false,
                            myLocationButtonEnabled: false,
                          ),

                          Align(
                            alignment: Alignment.bottomRight,
                            child: Padding(
                              padding: EdgeInsets.only(right: 12, bottom: 6.h),
                              child: FloatingActionButton.small(
                                onPressed: model.goToMyLocation,
                                elevation: 2,
                                backgroundColor: ColorUtils.white,
                                child: SvgPicture.asset(ImageUtils.myLocationIcon, cacheColorFilter: true,),
                                shape: CircleBorder(),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    Container(
                      //height: MediaQuery.of(context).size.height * .35,
                      height: 280,
                      color: ColorUtils.white,
                    ),
                  ],
                ),

              if(model.initialPosition == null)
                Padding(
                  padding: EdgeInsets.only(bottom: 280),
                  child: Center(
                    child: Loader(),
                  ),
                ),
            ],
          );
        });
  }
}
