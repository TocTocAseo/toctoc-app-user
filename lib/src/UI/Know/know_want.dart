import 'package:animate_do/animate_do.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:toc_toc/src/Models/data_know_us.dart';
import 'package:toc_toc/src/Models/data_pets_VO.dart';
import 'package:toc_toc/src/Models/userKnow/DataComunication.dart';
import 'package:toc_toc/src/Models/userKnow/DataKnowUs.dart';
import 'package:toc_toc/src/Providers/provider_know.dart';
import 'package:toc_toc/src/Services/services_info_user.dart';
import 'package:toc_toc/src/Services/services_onboarding.dart';
import 'package:toc_toc/src/UI/Know/Widgets/widgets_know_want.dart';
import 'package:toc_toc/src/UI/Onboarding/Widgets/widgets_onboarding.dart';
import 'package:toc_toc/src/UI/Widgets/container_no_internet.dart';
import 'package:toc_toc/src/UI/Widgets/dialog_know.dart';
import 'package:toc_toc/src/UI/Widgets/menu_drawer.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/back_handle.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/strings.dart';
import 'package:toc_toc/src/Utils/validators.dart';

class KnowWantPage extends StatefulWidget {
  KnowWant createState() => KnowWant();
}

class KnowWant extends State<KnowWantPage> {
  final prefs = PreferencesUser();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  late ProviderKnow provider;
  CalendarFormat _calendarFormat = CalendarFormat.month;
  DateTime selectedDayTemp = DateTime.now();
  ServicesPets servicesPets = ServicesPets();
  ServicesOnboarding servicesOnboarding = ServicesOnboarding();
  List<SetPet> pet = [];
  List<SocialMedia> network = [];
  List<ContactOption> channel = [];
  //Init month and Date
  String startMonth = "01";
  String startDay = "01";
  List<DropdownMenuItem<String>>? _dropdownMenuItemsMonths;
  List<DropdownMenuItem<String>>? _dropdownMenuItemsDays;
  RefreshController refreshController =
  RefreshController(initialRefresh: false);
  @override
  void initState() {
    provider = Provider.of<ProviderKnow>(this.context, listen: false);
    WidgetsBinding.instance!.addPostFrameCallback((_) {
      provider.loadingView = true;
      provider.loadingDetailView = false;
      provider.pets = [];
      provider.communication = [];
      provider.knowUsSelected = [];
      provider.petsSelected = [];
      provider.communicationSelected = [];
      provider.knowUs = [];
      _dropdownMenuItemsMonths = validators.buildDropItems(validators.listMonths());
      _dropdownMenuItemsDays = validators.buildDropItems(validators.listDays());
      startMonth = _dropdownMenuItemsMonths?[0].value??"";
      startDay = _dropdownMenuItemsDays?[0].value??"";
    });
    init();
    super.initState();
  }
  @override
  void dispose() {
    refreshController.dispose();
    super.dispose();
  }

  init() async {
    //provider.pets = await (servicesPets.serviceGetPet(context));
    Future.delayed(const Duration(milliseconds: 500), () {
      provider.loadingView = false;
      //Add Pets
      provider.addPets = DataPetsVO(
          id: 1,
          name: "Gato",
          photoUrl: 'assets/images/ic_cat.png',
          select: false);provider.addPets = DataPetsVO(
          id: 2,
          name: "Perro",
          photoUrl: 'assets/images/ic_dog.png',
          select: false);
       /*   provider.addPets = DataPetsVO(
          id: 3,
          name: "Pájaro",
          photoUrl: 'assets/images/ic_bird.png',
          select: false);provider.addPets = DataPetsVO(
          id: 4,
          name: "Pez",
          photoUrl: 'assets/images/ic_fish.png',
          select: false);provider.addPets = DataPetsVO(
          id: 5,
          name: "Ninguno",
          photoUrl: 'assets/images/ic_sad_know.png',
          select: false);*/
      //Add communication media
      provider.addCommunication = DataCommunicationVO(
          id: 1,
          name: 'Mensaje',
          photoUrl: 'assets/images/ic_message.png',
          select: false);
      provider.addCommunication = DataCommunicationVO(
          id: 2,
          name: 'Mailing',
          photoUrl: 'assets/images/ic_mailing.png',
          select: false);
      provider.addCommunication = DataCommunicationVO(
          id: 3,
          name: 'Llamada',
          photoUrl: 'assets/images/ic_calling.png',
          select: false);
      provider.addCommunication = DataCommunicationVO(
          id: 4,
          name: 'Whatsapp',
          photoUrl: 'assets/images/ic_whatsapp_know.png',
          select: false);
      provider.addCommunication = DataCommunicationVO(
          id: 5,
          name: 'Ninguna',
          photoUrl: 'assets/images/ic_sad_know.png',
          select: false);

      //Add media know
      provider.addKnowUs = DataKnowUsVO(
          id: 1,
          name: 'Redes sociales',
          photoUrl: 'assets/images/ic_social_media.png',
          select: false);
      provider.addKnowUs = DataKnowUsVO(
          id: 2,
          name: 'Publicidad',
          photoUrl: 'assets/images/ic_advertising.png',
          select: false);
      provider.addKnowUs = DataKnowUsVO(
          id: 3,
          name: 'Un amigo',
          photoUrl: 'assets/images/ic_friend.png',
          select: false);
      provider.addKnowUs = DataKnowUsVO(
          id: 4,
          name: 'Ninguna',
          photoUrl: 'assets/images/ic_sad_know.png',
          select: false);
    });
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
          builder: (context) {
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
              child: SmartRefresher(
                enablePullDown: true,
                enablePullUp: true,
                footer: ClassicFooter(
                  loadingText: 'Cargando...',
                  textStyle: TextStyle(
                      fontFamily: Strings.font_book,
                      fontSize: Dimens.fontSize17,
                      color: CustomColors.blue),
                ),
                header: MaterialClassicHeader(
                  color: CustomColors.white,
                  backgroundColor: CustomColors.blue,
                ),
                physics: BouncingScrollPhysics(),
                controller: refreshController,
                onRefresh: _onRefresh,
                onLoading: _onLoading,
                child: SingleChildScrollView(
                  child: _items(),
                ),
              ),
            ),
            /*No internet*/
            ContainerNoInternet(),
            /*App Bar*/
            appBar(context, Strings.you_know, openMenuDrawer),
          ],
        ),
      ),
    );
  }
  /*Refresh list*/
  void _onRefresh() async {
    await Future.delayed(Duration(milliseconds: 1000));
    provider.pets = [];
    provider.communication = [];
    provider.knowUsSelected = [];
    provider.petsSelected = [];
    provider.communicationSelected = [];
    provider.knowUs = [];
    _dropdownMenuItemsMonths = validators.buildDropItems(validators.listMonths());
    _dropdownMenuItemsDays = validators.buildDropItems(validators.listDays());
    startMonth = _dropdownMenuItemsMonths?[0].value??"";
    startDay = _dropdownMenuItemsDays?[0].value??"";
    init();
    refreshController.refreshCompleted();
  }

  /*Refresh list loading*/
  void _onLoading() async {
    await Future.delayed(Duration(milliseconds: 1000));
    init();
    refreshController.loadComplete();
  }
  _items() {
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
            FadeIn(
                delay: Duration(milliseconds: 300),
                duration: Duration(milliseconds: 450),
                child: labelText(
                    context,
                    Strings.have_a_pet,
                    Strings.font_semiBold,
                    Dimens.fontSize17,
                    TextAlign.start,
                    Alignment.centerLeft,
                    CustomColors.black)),
            SizedBox(height: 20),
            provider.loadingView
                ? listLoading(
                    this.context, 1, itemLoadingKnowWant(this.context))
                : _listPets(),
            Divider(
              height: 15,
              color: CustomColors.grayBorder,
              thickness: 1,
            ),
            /*Happy Birthday*/
            SizedBox(height: 20),
            FadeIn(
                delay: Duration(milliseconds: 300),
                duration: Duration(milliseconds: 450),
                child: labelText(
                    context,
                    Strings.happy_birthday,
                    Strings.font_semiBold,
                    Dimens.fontSize17,
                    TextAlign.start,
                    Alignment.centerLeft,
                    CustomColors.black)),
            SizedBox(height: 20),
            provider.loadingView
                ? listLoading(
                    this.context, 1, itemLoadingKnowWant(this.context))
                : _birthdayCalendar(),
            Divider(
              height: 15,
              color: CustomColors.grayBorder,
              thickness: 1,
            ),
            /*Channel communication*/
            SizedBox(height: 20),
            FadeIn(
                delay: Duration(milliseconds: 300),
                duration: Duration(milliseconds: 450),
                child: labelText(
                    context,
                    Strings.communication_channel,
                    Strings.font_semiBold,
                    Dimens.fontSize17,
                    TextAlign.start,
                    Alignment.centerLeft,
                    CustomColors.black)),
            SizedBox(height: 20),
            provider.loadingView
                ? listLoading(
                    this.context, 1, itemLoadingKnowWant(this.context))
                : _listCommunication(),
            Divider(
              height: 15,
              color: CustomColors.grayBorder,
              thickness: 1,
            ),
            /*How find*/
            SizedBox(height: 20),
            FadeIn(
                delay: Duration(milliseconds: 300),
                duration: Duration(milliseconds: 450),
                child: labelText(
                    context,
                    Strings.how_find,
                    Strings.font_semiBold,
                    Dimens.fontSize17,
                    TextAlign.start,
                    Alignment.centerLeft,
                    CustomColors.black)),
            SizedBox(height: 20),
            provider.loadingView
                ? listLoading(
                    this.context, 1, itemLoadingKnowWant(this.context))
                : _listKnow(),
            SizedBox(height: 25),
            btnCustom(
                context,
                _getData,
                "Guardar",
                CustomColors.blueDark,
                CustomColors.blueDark,
                CustomColors.white,
                Strings.font_semiBold,
                Dimens.fontSize20,
                TextAlign.center,
                40,
                false),
            SizedBox(height: 25)
          ],
        ),
      ),
    );
  }

  _listPets() {
    return Container(
      alignment: Alignment.centerLeft,
      height: 100,
      child: AnimationLimiter(
        child: ListView.builder(
          padding: EdgeInsets.all(0.0),
          physics: BouncingScrollPhysics(),
          shrinkWrap: true,
          itemCount: provider.pets!.length,
          scrollDirection: Axis.horizontal,
          itemBuilder: (BuildContext context, int index) {
            return AnimationConfiguration.staggeredList(
                position: index,
                delay: Duration(milliseconds: 70),
                duration: Duration(milliseconds: 150),
                child: SlideAnimation(
                  horizontalOffset: 40.0,
                  curve: Curves.decelerate,
                  child: FadeInAnimation(
                      child: itemPet(
                          context,
                          provider.pets?[index].name ?? "",
                          provider.pets?[index].photoUrl ?? "",
                          provider.pets?[index].select,
                          provider.pets?[index],
                          _selectItemPet)),
                ));
          },
        ),
      ),
    );
  }

  _listCommunication() {
    return Container(
      alignment: Alignment.centerLeft,
      height: 100,
      child: AnimationLimiter(
        child: ListView.builder(
          padding: EdgeInsets.all(0.0),
          physics: BouncingScrollPhysics(),
          shrinkWrap: true,
          itemCount: provider.communication!.length,
          scrollDirection: Axis.horizontal,
          itemBuilder: (BuildContext context, int index) {
            return AnimationConfiguration.staggeredList(
                position: index,
                delay: Duration(milliseconds: 70),
                duration: Duration(milliseconds: 150),
                child: SlideAnimation(
                  horizontalOffset: 40.0,
                  curve: Curves.decelerate,
                  child: FadeInAnimation(
                      child: itemCommunication(
                          context,
                          provider.communication?[index].name ?? "",
                          provider.communication?[index].photoUrl ?? "",
                          provider.communication?[index].select,
                          provider.communication?[index],
                          _selectItemCommunication)),
                ));
          },
        ),
      ),
    );
  }

  _listKnow() {
    return Container(
      alignment: Alignment.centerLeft,
      height: 100,
      child: AnimationLimiter(
        child: ListView.builder(
          padding: EdgeInsets.all(0.0),
          physics: BouncingScrollPhysics(),
          shrinkWrap: true,
          itemCount: provider.knowUs!.length,
          scrollDirection: Axis.horizontal,
          itemBuilder: (BuildContext context, int index) {
            return AnimationConfiguration.staggeredList(
                position: index,
                delay: Duration(milliseconds: 70),
                duration: Duration(milliseconds: 150),
                child: SlideAnimation(
                  horizontalOffset: 40.0,
                  curve: Curves.decelerate,
                  child: FadeInAnimation(
                      child: itemKnow(
                          context,
                          provider.knowUs?[index].name ?? "",
                          provider.knowUs?[index].photoUrl ?? "",
                          provider.knowUs?[index].select,
                          provider.knowUs?[index],
                          _selectItemKnow)),
                ));
          },
        ),
      ),
    );
  }

  _birthdayCalendar() {
    return Container(
      height: MediaQuery.of(context).size.height*0.12,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Column(
              children: [
                labelText(
                    context,
                    Strings.month,
                    Strings.font_semiBold,
                    Dimens.fontSize14,
                    TextAlign.start,
                    Alignment.centerLeft,
                    CustomColors.black),
                _dropDownMonths(),
              ],
            ),
            SizedBox(width: 20),
            Column(
              children: [
                labelText(
                    context,
                    Strings.day,
                    Strings.font_semiBold,
                    Dimens.fontSize14,
                    TextAlign.start,
                    Alignment.centerLeft,
                    CustomColors.black),
                _dropDownDays(),
              ],
            ),
          ]
      ),
    );
  }
  Widget _dropDownMonths() {
    return DropdownButton(
      value: startMonth,
      items: _dropdownMenuItemsMonths,
      isExpanded: false,
      iconEnabledColor: CustomColors.blue,
      underline: Container(color: CustomColors.white),
      hint: Text(
        Strings.selection,
        textAlign: TextAlign.start,
        style: TextStyle(
            fontFamily: Strings.font_book,
            fontSize: Dimens.fontSize17,
            color: CustomColors.blackText.withOpacity(0.3)),
      ),
      icon: Image(
        height: 40,
        width: 35,
        fit: BoxFit.cover,
        image: AssetImage('assets/images/ic_arrow_drop.png'),
      ),
      onChanged: (dynamic option) {
        setState(() {
          startMonth = option;
        });
      },
    );
  }
  Widget _dropDownDays() {
    return DropdownButton(
      value: startDay,
      items: _dropdownMenuItemsDays,
      isExpanded: false,
      iconEnabledColor: CustomColors.blue,
      underline: Container(color: CustomColors.white),
      hint: Text(
        Strings.selection,
        textAlign: TextAlign.start,
        style: TextStyle(
            fontFamily: Strings.font_book,
            fontSize: Dimens.fontSize17,
            color: CustomColors.blackText.withOpacity(0.3)),
      ),
      icon: Image(
        height: 40,
        width: 35,
        fit: BoxFit.cover,
        image: AssetImage('assets/images/ic_arrow_drop.png'),
      ),
      onChanged: (dynamic option) {
        setState(() {
          startDay = option;
        });
      },
    );
  }

  /*View menu drawer*/
  openMenuDrawer() {
    _scaffoldKey.currentState!.openDrawer();
  }

  /*Select Pet*/
  _selectItemPet(DataPetsVO petSelected) {
    if (petSelected.select ?? false) {
      petSelected.select = false;
      provider.petsSelected?.remove(petSelected);
      setState(() {});
    } else {
      petSelected.select = true;
      provider.petsSelected?.add(petSelected);
      setState(() {});
    }
  }

  /*Select communication*/
  _selectItemCommunication(DataCommunicationVO communicationSelected) {
    if (communicationSelected.select ?? false) {
      communicationSelected.select = false;
      provider.communicationSelected?.remove(communicationSelected);
      setState(() {});
    } else {
      communicationSelected.select = true;
      provider.communicationSelected?.add(communicationSelected);
      setState(() {});
    }
  }

  /*Select know*/
  _selectItemKnow(DataKnowUsVO knowSelected) {
    if (knowSelected.select ?? false) {
      knowSelected.select = false;
      provider.knowUsSelected?.remove(knowSelected);
      setState(() {});
    } else {
      knowSelected.select = true;
      provider.knowUsSelected?.add(knowSelected);
      setState(() {});
    }
  }

  _getData() {
    //Created list of pets
    provider.petsSelected?.forEach((element) {
      SetPet setP = SetPet(pet: element.id);
      pet.add(setP);
    });

    // Create list of social media
    provider.communicationSelected?.forEach((element) {
      SocialMedia socialMedia = SocialMedia(network: element.name);
      network.add(socialMedia);
    });

    //Create list of contact
    provider.knowUsSelected?.forEach((element) {
      ContactOption contactOption = ContactOption(channel: element.name);
      channel.add(contactOption);
    });
    _savePet();
  }

  /*Save info know user*/
  _savePet() async {
    //Send Pet
    bool? setPet = await servicesPets.serviceSendPet(context, pet);
    if (setPet ?? false) {
      _saveSocialMedia();
    } else {
      functions.openSnackBarInfo(
          context, Strings.error_add_know_us, CustomColors.red, 'ic_sad.png');
    }
    //Send Social Media
  }

  _saveSocialMedia() async {
    //Send social media
    bool? setSocialMedia =
        await servicesPets.serviceSendSocialMedia(context, network);
    if (setSocialMedia ?? false) {
      _saveContact();
    } else {
      functions.openSnackBarInfo(
          context, Strings.error_add_know_us, CustomColors.red, 'ic_sad.png');
    }
  }

  _saveContact() async {
    //Send communication
    bool? setCommunication =
        await servicesPets.serviceContactOption(context, channel);
    if (setCommunication ?? false) {
      _saveBirthday();
    } else {
      functions.openSnackBarInfo(
          context, Strings.error_add_know_us, CustomColors.red, 'ic_sad.png');
    }
  }

  _saveBirthday() async {
    provider.birthDay = '2000'+'-'+startMonth+'-'+startDay;
    String date =provider.birthDay??"";

    bool? setBithday =
        await servicesOnboarding.serviceUpdateBirthday(context, date);
    if (setBithday ?? false) {
      singleton.idItemMenu=1;
      dialogKnow(context, Strings.conf_know, Strings.continue_tour,
          _functionDialogHome);
    } else {
      functions.openSnackBarInfo(
          context, Strings.error_add_know_us, CustomColors.red, 'ic_sad.png');
    }
  }

  /*Function dialog select days*/
  _functionDialogHome() {

    functions.openHome(context);
  }
}
