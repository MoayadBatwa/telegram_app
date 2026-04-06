import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:telegram_app/core/general_style/general_color.dart';
import 'package:telegram_app/features/home/bloc/home_bloc.dart';
import 'package:telegram_app/features/home/widgets/chat_tile_widget.dart';
import 'package:telegram_app/features/home/widgets/pup_up_item_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: GeneralColor.mainWhiteColor,
      body: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          return CustomScrollView(
            slivers: [
              SliverAppBar(
                shadowColor: GeneralColor.appBarShadow,
                foregroundColor: GeneralColor.mainDarkGreyColor,
                backgroundColor: GeneralColor.mainWhiteColor,
                surfaceTintColor: GeneralColor.mainWhiteColor,
                pinned: true,
                title: Text(
                  'Telegram',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: GeneralColor.mainBlueColor,
                  ),
                ),

                actions: [
                  IconButton(onPressed: () {}, icon: Icon(Icons.search)),

                  // Three dots menu
                  PopupMenuButton(
                    color: Colors.white,
                    constraints: BoxConstraints(maxWidth: 200),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    onSelected: (value) {
                      if (value == 'night') {
                        //! Toggle theme logic here ======================
                      }
                    },
                    itemBuilder: (context) => [
                      PopupMenuItem(
                        value: 'night',
                        child: PupUpItemWidget(
                          icon: Icons.nightlight_outlined,
                          title: 'Night Mode',
                        ),
                      ),

                      PopupMenuItem(
                        child: PupUpItemWidget(
                          icon: Icons.group_outlined,
                          title: 'New Group',
                        ),
                      ),
                      PopupMenuItem(
                        child: PupUpItemWidget(
                          icon: Icons.bookmark_border,
                          title: 'Saved Messages',
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              SliverToBoxAdapter(
                child: Container(
                  padding: .all(8),
                  margin: .all(8),
                  height: 46,
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(164, 237, 237, 237),
                    borderRadius: .circular(30),
                  ),
                  child: TextField(
                    onTapOutside: (t) {
                      FocusManager.instance.primaryFocus?.unfocus();
                    },
                    decoration: InputDecoration(
                      hint: Text(
                        'Search Chats',
                        style: TextStyle(fontSize: 15),
                      ),
                      border: .none,
                      prefixIcon: Icon(Icons.search, size: 20),
                      //! suffixIcon: Icon(Icons.clear, size: 20),=================
                    ),
                  ),
                ),
              ),

              BlocBuilder<HomeBloc, HomeState>(
                builder: (context, state) {
                  switch (state) {
                    case InitialState _:
                      return SliverToBoxAdapter(
                        child: Center(
                          child: LinearProgressIndicator(
                            color: GeneralColor.mainBlueColor,
                          ),
                        ),
                      );
                    case SuccessState _:
                      return SliverList.builder(
                        itemCount: state.chatsData.length,
                        itemBuilder: (context, index) {
                          return ChatTileWidget(chat: state.chatsData[index]);
                        },
                      );
                  }
                },
              ),
              SliverToBoxAdapter(child: Gap(120)),
            ],
          );
        },
      ),

    );
  }
}
