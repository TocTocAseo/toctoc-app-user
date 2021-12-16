import 'package:animate_do/animate_do.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:toc_toc/src/Models/data_dates.dart';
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
import 'package:toc_toc/src/UI/Widgets/dialog_rating.dart';
import 'package:toc_toc/src/UI/Widgets/menu_drawer.dart';
import 'package:toc_toc/src/UI/Widgets/widgets_custom.dart';
import 'package:toc_toc/src/Utils/back_handle.dart';
import 'package:toc_toc/src/Utils/colors.dart';
import 'package:toc_toc/src/Utils/dimens.dart';
import 'package:toc_toc/src/Utils/functions.dart';
import 'package:toc_toc/src/Utils/preferences_user.dart';
import 'package:toc_toc/src/Utils/strings.dart';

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
  @override
  void initState() {
    provider = Provider.of<ProviderKnow>(this.context, listen: false);
    WidgetsBinding.instance!.addPostFrameCallback((_) {
      provider.loadingView = true;
      provider.loadingDetailView = false;
      provider.pets = [];
      provider.petsSelected = [];
      provider.communicationSelected = [];
      provider.knowUs = [];
    });
    init();
    super.initState();
  }

  init() async {
    provider.pets = await (servicesPets.serviceGetPet(context));
    Future.delayed(const Duration(milliseconds: 500), () {
      provider.loadingView = false;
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
              child: SingleChildScrollView(
                child: _items(),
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
        decoration: BoxDecoration(
            color: CustomColors.backgroundBlue.withOpacity(0.80),
            border: Border.all(color: CustomColors.blue, width: 1),
            borderRadius: BorderRadius.all(Radius.circular(5))),
        child: TableCalendar(
          firstDay: DateTime.utc(2010, 10, 16),
          lastDay: DateTime.now(),
          focusedDay: selectedDayTemp,
          selectedDayPredicate: (day) {
            return isSameDay(selectedDayTemp, day);
          },
          onDaySelected: (selectedDay, focusedDay) {
            selectedDayTemp = selectedDay;
            _onDaySelected(DataDates(date: selectedDay), focusedDay);
          },
          onFormatChanged: (format) {
            setState(() {
              _calendarFormat = format;
            });
          },
        ));
  }

  void _onDaySelected(DataDates daySelect, DateTime dayFocus) async {
    provider.birthDay = daySelect.date;
    print(provider.birthDay);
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
  _getData(){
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
  _saveSocialMedia ()async{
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
  _saveContact()async{
    //Send communication
    bool? setCommunication =
        await servicesPets.serviceContactOption(context, channel);
    if (setCommunication ?? false) {
      _saveBirthday();
    } else {
      functions.openSnackBarInfo(context, Strings.error_add_know_us,
          CustomColors.red, 'ic_sad.png');
    }
  }
  _saveBirthday()async{
    String date = DateFormat("yyyy-MM-dd").parse(provider.birthDay.toString()).toString();
    bool? setBithday = await servicesOnboarding.serviceUpdateBirthday(context, date);
    if (setBithday ?? false) {
      dialogKnow(context, Strings.conf_know, Strings.continue_tour, _functionDialogHome);
    } else {
      functions.openSnackBarInfo(context, Strings.error_add_know_us,
          CustomColors.red, 'ic_sad.png');
    }
  }
  /*Function dialog select days*/
  _functionDialogHome() {
    functions.openHome(context);
  }
}
