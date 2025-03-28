import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_linkify/flutter_linkify.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:taurus/Components/CustomAppBarWidget/CustomAppBarWidget.dart';
import 'package:taurus/Components/CustomBackgroundLayer/customBackgroundLayer.dart';
import 'package:taurus/Components/CustomOutlineTextField/CustomOutlineTextField.dart';
import 'package:taurus/Components/Text/StaticLocalizeText.dart';
import 'package:taurus/Provider/KnowledgeProvider/KnowledgeProvider.dart';
import 'package:taurus/Provider/UserProfileProvider/UserProfileProvider.dart';
import 'package:taurus/Utils/HelperFunction/HelperFunction.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../Utils/Constants/ColorConstants.dart';

class ChatAIView extends StatefulWidget {
  const ChatAIView({super.key});

  @override
  State<ChatAIView> createState() => _ChatAIViewState();
}

class _ChatAIViewState extends State<ChatAIView> {
  TextEditingController messageController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return CustomBackgroundLayer(
        child: Scaffold(
      drawer: HelperFunction().getDrawer(context),
      backgroundColor: Colors.transparent,
      appBar: CustomAppBarWidget(
        title: 'AI',
        showBackButton: false,
      ),
      body: Consumer<KnowledgeProvider>(builder: (context, knowledgeProvider, child) {
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 17.w, vertical: 20.sp),
          child: Column(
            children: [
              Expanded(
                  child: ListView.builder(
                itemCount: knowledgeProvider.chatMessages.length,
                reverse: true,
                itemBuilder: (context, index) {
                  var chatData = knowledgeProvider.chatMessages[index];
                  return _buildChatBubble(chatData.isSender, chatData.message);
                },
              )),
              CustomOutlineTextFormField(
                filled: true,
                fillColor: ColorConstants.chatGrey,
                borderSideColor: Colors.transparent,
                controller: messageController,
                fontSize: 14.sp,
                borderRadius: 25.r,
                hintText: 'Type a message here',
                suffixIcon: InkWell(
                  onTap: () {
                    if (messageController.text.isNotEmpty) {
                      knowledgeProvider.sendMessage(context, messageController.text.trim());
                      setState(() {
                        messageController.clear();
                      });
                    }
                  },
                  child: knowledgeProvider.isLoading
                      ? CupertinoActivityIndicator()
                      : Icon(
                          CupertinoIcons.paperplane_fill,
                          color: ColorConstants.appPrimaryColor,
                          size: 17.sp,
                        ),
                ),
              ),
            ],
          ),
        );
      }),
    ));
  }

  Widget _buildChatBubble(bool isSender, String? message) {
    return Row(
      mainAxisAlignment: isSender ? MainAxisAlignment.end : MainAxisAlignment.start,
      children: [
        isSender
            ? SizedBox()
            : Padding(
                padding: EdgeInsets.only(right: 11.w),
                child: CircleAvatar(
                  radius: 20.5.r,
                  backgroundColor: ColorConstants.chatGrey,
                  child: const Icon(
                    Icons.smart_toy_outlined,
                    color: ColorConstants.appPrimaryColor,
                  ),
                ),
              ),
        Container(
          constraints: BoxConstraints(maxWidth: 256.w),
          // width: 256.w,
          margin: EdgeInsets.symmetric(vertical: 7.sp),
          padding: isSender
              ? EdgeInsets.fromLTRB(25.w, 10.sp, 14.w, 10.sp)
              : EdgeInsets.fromLTRB(14.w, 10.sp, 25.w, 10.sp),
          decoration: BoxDecoration(
              color: isSender ? ColorConstants.appPrimaryColor : ColorConstants.chatGrey,
              borderRadius: BorderRadius.circular(25.r)),
          child: message!.contains('http')
              ? Linkify(
                  text: message,
                  linkStyle: GoogleFonts.rubik(
                    textStyle: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      letterSpacing: -0.3,
                      color: ColorConstants.darkText,
                    ),
                  ),
                  onOpen: (link) async {
                    if (!await launchUrl(Uri.parse(link.url))) {
                      throw Exception('Could not launch ${link.url}');
                    }
                  },
                )
              : StaticLocalizedText(
                  message,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                  fontColor: isSender ? ColorConstants.whiteColor : ColorConstants.darkText,
                ),
        ),
        isSender
            ? Padding(
                padding: EdgeInsets.only(left: 11.w),
                child: CircleAvatar(
                  radius: 20.5.r,
                  backgroundImage: isSender &&
                          context.read<UserProfileProvider>().getUserProfile()!.file != null
                      ? Image.network(context.read<UserProfileProvider>().getUserProfile()!.file!.path!).image
                      : null,
                ),
              )
            : SizedBox(),
      ],
    );
  }
}
