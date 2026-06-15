
import 'package:clubs/school/presentation/widgets/school_list_tile.dart';
import 'package:clubs/school/provider/school_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SchoolScreen extends StatelessWidget {
  const SchoolScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<SchoolProvider>(
        builder: (context, provider, child) {
          
          return SafeArea(
            child:
                provider.isLoading
                    ? Center(child: CircularProgressIndicator())
                    : provider.schools.isEmpty
                    ? Center(
                      child: Text("No Schools Found"),
                    )
                    : ListView.separated(
                      itemBuilder: (context, index) {
                        return SchoolListTile(
                         school: provider.schools[index],
                        );
                      },
                      separatorBuilder:
                          (context, index) => SizedBox(height: 10),
                      itemCount: provider.schools.length,
                    ),
          );
        },
      ),
    );
  }
}
