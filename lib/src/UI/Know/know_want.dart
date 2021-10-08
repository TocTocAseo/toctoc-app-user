import 'package:animate_do/animate_do.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:provider/provider.dart';
import 'package:toc_toc/src/Models/data_pets_VO.dart';
import 'package:toc_toc/src/Providers/provider_know.dart';
import 'package:toc_toc/src/UI/Know/Widgets/widgets_know_want.dart';
import 'package:toc_toc/src/UI/Onboarding/Widgets/widgets_onboarding.dart';
import 'package:toc_toc/src/UI/Widgets/container_no_internet.dart';
import 'package:toc_toc/src/UI/Widgets/menu_drawer.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/back_handle.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/strings.dart';

class KnowWantPage extends StatefulWidget {
  KnowWant createState() => KnowWant();
}
class KnowWant extends State<KnowWantPage>{
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  late ProviderKnow provider;

  @override
  void initState() {
    provider = Provider.of<ProviderKnow>(this.context,listen: false);
    WidgetsBinding.instance!.addPostFrameCallback((_) {
      provider.loadingView = true;
      provider.loadingDetailView = false;
      provider.pets = List<DataPetsVO>();
    });
    init();
    super.initState();
  }

  init()async{
    Future.delayed(const Duration(milliseconds: 2500),(){
      provider.loadingView = false;
      provider.addPets=DataPetsVO(idItem: 1,nameItem: 'Gato',iconItem: 'assets/images/ic_cat.png',select: false);
      provider.addPets=DataPetsVO(idItem: 2,nameItem: 'Perro',iconItem: 'assets/images/ic_dog.png',select: false);
      provider.addPets=DataPetsVO(idItem: 3,nameItem: 'Pajaro',iconItem: 'assets/images/ic_bird.png',select: false);
      provider.addPets=DataPetsVO(idItem: 4,nameItem: 'Ninguno',iconItem: 'assets/images/ic_sad_know.png',select: false);
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    singleton.contextGlobal = context;
    provider = Provider.of<ProviderKnow>(this.context);
    return WillPopScope(
      onWillPop: backHandle.callToast,
      child: Scaffold(
        key: _scaffoldKey,
        drawer: Theme(
            data: Theme.of(context).copyWith(
              canvasColor: Colors.transparent,
            ),
            child: MenuDrawer()),
        body: Builder(
          builder: (context){
            return _body(context);
          },
        ),
        backgroundColor: CustomColors.blue,
      ),
    );
  }

  Widget _body(BuildContext context) {
    return SafeArea(
      child: Container(
        width: MediaQuery.of(context).size.width,
        child: Stack(
          children: [
            /*Background*/
            Container(
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,
              color: CustomColors.white,
            ),
            /*Body form*/
            Container(
              margin: EdgeInsets.only(top: 70),
              child: SingleChildScrollView(child: _items(),),
            ),
            /*No internet*/
            ContainerNoInternet(),
            /*App Bar*/
            appBar(context,Strings.you_know,openMenuDrawer),
          ],
        ),
      ),
    );
  }

  _items(){
    return Padding(
      padding: EdgeInsets.only(left: 20, right: 20, bottom: 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: AnimationConfiguration.toStaggeredList(
          duration: const Duration(milliseconds: 10),
          delay: Duration(milliseconds: 0),
          childAnimationBuilder: (widget) => SlideAnimation(
            verticalOffset: 0.0,
            child: FadeInAnimation(
              child: widget,
            ),
          ),
          children: [
            /*Pet*/
            SizedBox(height: 25),
            FadeIn(delay:Duration(milliseconds: 300),duration: Duration(milliseconds: 450),child: labelText(context, Strings.have_a_pet, Strings.font_semiBold, Dimens.fontSize17, TextAlign.start, Alignment.centerLeft, CustomColors.black)),
            SizedBox(height: 20),
            provider.loadingView?listLoading(this.context, 1, itemLoadingKnowWant(this.context)):_listPets(),
            Divider(height: 15,color: CustomColors.grayBorder,thickness: 1,),
            /*Happy Birthday*/
            SizedBox(height: 20),
            FadeIn(delay:Duration(milliseconds: 300),duration: Duration(milliseconds: 450),child: labelText(context, Strings.happy_birthday, Strings.font_semiBold, Dimens.fontSize17, TextAlign.start, Alignment.centerLeft, CustomColors.black)),
            SizedBox(height: 20),
            Divider(height: 15,color: CustomColors.grayBorder,thickness: 1,),
            /*Channel communication*/
            SizedBox(height: 20),
            FadeIn(delay:Duration(milliseconds: 300),duration: Duration(milliseconds: 450),child: labelText(context, Strings.communication_channel, Strings.font_semiBold, Dimens.fontSize17, TextAlign.start, Alignment.centerLeft, CustomColors.black)),
            SizedBox(height: 20),
            provider.loadingView?listLoading(this.context, 1, itemLoadingKnowWant(this.context)):_listPets(),
            Divider(height: 15,color: CustomColors.grayBorder,thickness: 1,),
            /*How find*/
            SizedBox(height: 20),
            FadeIn(delay:Duration(milliseconds: 300),duration: Duration(milliseconds: 450),child: labelText(context, Strings.how_find, Strings.font_semiBold, Dimens.fontSize17, TextAlign.start, Alignment.centerLeft, CustomColors.black)),
            SizedBox(height: 20),
            provider.loadingView?listLoading(this.context, 1, itemLoadingKnowWant(this.context)):_listPets(),
            SizedBox(height: 25),
            //provider.loadingView?listLoading(context, 10, itemLoadingQuestion(context)):_listQuestion()
          ],
        ),
      ),
    );
  }

  _listPets(){
    return Container(
      alignment: Alignment.centerLeft,
      height: 100,
      child: AnimationLimiter(
        child: ListView.builder(
          padding: EdgeInsets.all(0.0),
          physics: BouncingScrollPhysics(),
          shrinkWrap: true,
          itemCount: provider.pets.length,
          scrollDirection: Axis.horizontal,
          itemBuilder: (BuildContext context, int index){
            return AnimationConfiguration.staggeredList(
                position: index,
                delay: Duration(milliseconds: 70),
                duration: Duration(milliseconds: 150),
                child: SlideAnimation(
                  horizontalOffset: 40.0,
                  curve: Curves.decelerate,
                  child: FadeInAnimation(
                      child: itemKnowWant(context, provider.pets[index].nameItem!,
                          provider.pets[index].iconItem!, provider.pets[index].select, _selectItemPet)
                  ),
                )
            );
          },
        ),
      ),
    );
  }

  /*View menu drawer*/
  openMenuDrawer(){_scaffoldKey.currentState!.openDrawer();}

  /*Select item*/
  _selectItemPet() {

  }

  /*Save info know user*/
  _saveYouKnow() {
  }

}