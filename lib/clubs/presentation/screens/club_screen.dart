import 'package:clubs/clubs/presentation/widget/club_list_tile.dart';
import 'package:clubs/clubs/provider/club_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ClubScreen extends StatefulWidget {
  final String schoolId;
  const ClubScreen({super.key, required this.schoolId});


  @override
  State<ClubScreen> createState() => _ClubScreenState();
}

class _ClubScreenState extends State<ClubScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.microtask(
      () =>
          Provider.of<ClubProvider>(
            context,
            listen: false,
          ).getClubsFromSchool(widget.schoolId),  
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<ClubProvider>(
        builder: (context, provider, child) {
          
          return SafeArea(
            child:
                provider.isLoading
                    ? Center(child: CircularProgressIndicator())
                    : provider.clubs.isEmpty
                    ? Center(
                      child: GestureDetector(
                        onTap: () {
                          provider.getClubsFromSchool(widget.schoolId);
                        },
                        child: Text("No Institutions Found"),
                      ),
                    )
                    : RefreshIndicator(
                      onRefresh: () async {
                       provider.getClubsFromSchool(widget.schoolId);
                      },
                      child: ListView.separated(
                        itemBuilder: (context, index) {
                          return ClubListTile(
                            club: provider.clubs[index],
                          );
                        },
                        separatorBuilder:
                            (context, index) => SizedBox(height: 10),
                        itemCount: provider.clubs.length,
                      ),
                    ),
          );
        },
      ),
    );
  }
}
