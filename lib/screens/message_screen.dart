import 'package:admin_app/software/message.dart';
import 'package:admin_app/widgets/quote_details.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class Messagescreen extends StatelessWidget {
  const Messagescreen({super.key});

  @override
  Widget build(BuildContext context) {
    CollectionReference quotes = FirebaseFirestore.instance.collection('Quotes');
    
    return FutureBuilder<QuerySnapshot>(
      future: quotes.get(),
      builder: (context, snapshot) {
        // Handle loading state
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        // Handle error state
        if (snapshot.hasError) {
          return Text('Error: ${snapshot.error}');
        }

        // Handle data state
        if (snapshot.hasData  && snapshot.data!.docs.isNotEmpty ) {
          List<Message> messageList = snapshot.data!.docs
              .map((doc) => Message.fromjson(doc))
              .toList();

          // Sort messages by timestamp (assuming your Message class has a timestamp field)
          messageList.sort((a, b) => b.timestamp.compareTo(a.timestamp)); // Newest first
          // For oldest first, use: a.timestamp.compareTo(b.timestamp)

          return Scaffold(
            body: ListView.builder(
              itemCount: messageList.length,
              itemBuilder: (context, index) => Quotedetails(
                name: messageList[index].name,
                email: messageList[index].email,
                phone: messageList[index].phone,
                description: messageList[index].description,
                // Add timestamp to your QuoteDetails if needed
                //timestamp: messageList[index].timestamp,
              ),
            ),
          );
        }

        return Scaffold(
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.inbox_outlined,
                  size: 80,
                  color: Colors.grey[400],
                ),
                SizedBox(height: 20),
                Text(
                  "No Quote Requests",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[600],
                  ),
                ),
                SizedBox(height: 12),
                Text(
                  "When customers submit quote requests,\nthey will appear here.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[500],
                  ),
                ),
                SizedBox(height: 30),
                ElevatedButton.icon(
                  onPressed: () {
                    // Refresh the page
                    // You might want to use a state management solution for better refresh
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Messagescreen(),
                      ),
                    );
                  },
                  icon: Icon(Icons.refresh , color: Colors.white,),
                  label: Text("Refresh", style: TextStyle(color: Colors.white),),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepOrange,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}