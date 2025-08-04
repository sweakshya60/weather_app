import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../widgets/weather_card.dart';

class FirestoreService {
  Future<void> addWeatherEntry(String city, Map<String, dynamic> data) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;
    
    await FirebaseFirestore.instance.collection('weather_history').add({
      'city': city,
      'temperature': data['temp'],
      'description': data['description'],
      'humidity': data['humidity'],
      'wind_speed': data['wind_speed'],
      'feels_like': data['feels_like'],
      'timestamp': FieldValue.serverTimestamp(),
      'userId': user.uid,
    });
  }

  Widget buildWeatherHistory(String userId) {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('weather_history')
          .where('userId', isEqualTo: userId)
          .orderBy('timestamp', descending: true)
          .limit(10)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        
        // if (snapshot.hasError) {
        //   return const Center(
        //     child: Text(
        //       'Error loading weather history',
        //       style: TextStyle(color: Colors.red),
        //     ),
        //   );
        // }
        
        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.history,
                  size: 64,
                  color: Colors.grey,
                ),
                SizedBox(height: 16),
                Text(
                  'No weather history yet',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                  ),
                ),
                Text(
                  'Search for weather to see your history here',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          );
        }
        
        final docs = snapshot.data!.docs;
        return ListView.builder(
          padding: const EdgeInsets.all(8),
          itemCount: docs.length,
          itemBuilder: (context, index) {
            final doc = docs[index];
            final timestamp = doc['timestamp'] as Timestamp?;
            final formattedTime = timestamp != null 
                ? _formatTimestamp(timestamp)
                : 'Unknown time';
                
            return WeatherCard(
              city: doc['city'] ?? 'Unknown City',
              description: doc['description'] ?? 'No description',
              temperature: (doc['temperature'] ?? 0).toDouble(),
              humidity: doc['humidity']?.toString(),
              windSpeed: doc['wind_speed']?.toString(),
              timestamp: formattedTime,
              onDelete: () async {
                await FirebaseFirestore.instance
                    .collection('weather_history')
                    .doc(doc.id)
                    .delete();
              },
            );
          },
        );
      },
    );
  }
  
  String _formatTimestamp(Timestamp timestamp) {
    final now = DateTime.now();
    final dateTime = timestamp.toDate();
    final difference = now.difference(dateTime);
    
    if (difference.inMinutes < 1) {
      return 'Just now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else {
      return '${difference.inDays}d ago';
    }
  }
}