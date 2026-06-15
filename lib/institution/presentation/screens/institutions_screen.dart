import 'package:clubs/institution/presentation/widget/institution_list_tile.dart';
import 'package:clubs/institution/provider/institution_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class InstitutionsScreen extends StatefulWidget {
  const InstitutionsScreen({super.key});

  @override
  State<InstitutionsScreen> createState() => _InstitutionsScreenState();
}

class _InstitutionsScreenState extends State<InstitutionsScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.microtask(
      () =>
          Provider.of<InstitutionProvider>(
            context,
            listen: false,
          ).getInstitutions(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<InstitutionProvider>(
        builder: (context, provider, child) {
          
          return SafeArea(
            child:
                provider.isLoading
                    ? Center(child: CircularProgressIndicator())
                    : provider.institutions.isEmpty
                    ? Center(
                      child: GestureDetector(
                        onTap: () {
                          provider.getInstitutions();
                        },
                        child: Text("No Institutions Found"),
                      ),
                    )
                    : RefreshIndicator(
                      onRefresh: () async {
                        provider.getInstitutions();
                      },
                      child: ListView.separated(
                        itemBuilder: (context, index) {
                          return InstitutionListTile(
                            institution: provider.institutions[index],
                          );
                        },
                        separatorBuilder:
                            (context, index) => SizedBox(height: 10),
                        itemCount: provider.institutions.length,
                      ),
                    ),
          );
        },
      ),
    );
  }
}
