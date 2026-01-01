class ProfileStatsModel {
  final int myOffers;
  final int myReceivedOffers;
  final int myProperties;
  final int myFavouriteProperties;
  final int myFavouriteProjects;
  final int myFavouriteVendors;
  final String currentPackage;

  ProfileStatsModel({
    required this.myOffers,
    required this.myReceivedOffers,
    required this.myProperties,
    required this.myFavouriteProperties,
    required this.myFavouriteProjects,
    required this.myFavouriteVendors,
    required this.currentPackage,
  });

  factory ProfileStatsModel.fromJson(Map<String, dynamic> json) {
    return ProfileStatsModel(
      myOffers: json['count'] as int? ?? 0,
      myReceivedOffers: json['count'] as int? ?? 0,
      myProperties: json['count'] as int? ?? 0,
      myFavouriteProperties: json['count'] as int? ?? 0,
      myFavouriteProjects: json['count'] as int? ?? 0,
      myFavouriteVendors: json['count'] as int? ?? 0,
      currentPackage: json['name'] as String? ?? 'Free',
    );
  }
}

class OffersCountResponse {
  final int count;

  OffersCountResponse({required this.count});

  factory OffersCountResponse.fromJson(Map<String, dynamic> json) {
    // API response structure: {status: 1, message: ..., data: {data: [], meta: {...}}}
    // We need to extract count from meta.total
    int count = 0;
    
    try {
      final data = json['data'];
      if (data is Map<String, dynamic>) {
        final meta = data['meta'];
        if (meta is Map<String, dynamic>) {
          final total = meta['total'];
          if (total is int) {
            count = total;
          } else if (total is String) {
            count = int.tryParse(total) ?? 0;
          }
        }
      }
    } catch (e) {
      // Silent fail - return 0
    }
    
    return OffersCountResponse(count: count);
  }
}

class PropertiesCountResponse {
  final int count;

  PropertiesCountResponse({required this.count});

  factory PropertiesCountResponse.fromJson(Map<String, dynamic> json) {
    int count = 0;
    
    try {
      var outerDataNode = json['data'];
      
      // Case 1: data is a List directly
      if (outerDataNode is List) {
        count = outerDataNode.length;
        return PropertiesCountResponse(count: count);
      }
      
      if (outerDataNode is Map<String, dynamic>) {
        var innerDataNode = outerDataNode['data'];
        
        // Case 2: data.data is a List (with meta at same level)
        if (innerDataNode is List) {
          final meta = outerDataNode['meta'];
          if (meta is Map<String, dynamic>) {
            final total = meta['total'];
            if (total is int) {
              count = total;
            } else if (total is String) {
              count = int.tryParse(total) ?? 0;
            }
          } else {
            count = innerDataNode.length;
          }
          return PropertiesCountResponse(count: count);
        }
        
        // Case 3: data.data is a Map with nested data and meta
        if (innerDataNode is Map<String, dynamic>) {
          final meta = innerDataNode['meta'];
          if (meta is Map<String, dynamic>) {
            final total = meta['total'];
            if (total is int) {
              count = total;
            } else if (total is String) {
              count = int.tryParse(total) ?? 0;
            }
          }
          return PropertiesCountResponse(count: count);
        }
        
        // Case 4: data has meta directly
        final meta = outerDataNode['meta'];
        if (meta is Map<String, dynamic>) {
          final total = meta['total'];
          if (total is int) {
            count = total;
          } else if (total is String) {
            count = int.tryParse(total) ?? 0;
          }
        }
      }
    } catch (e) {
      //print('[PropertiesCountResponse] Parse error: $e');
    }
    
    return PropertiesCountResponse(count: count);
  }
}

class PackageResponse {
  final String name;
  final String description;

  PackageResponse({
    required this.name,
    required this.description,
  });

  factory PackageResponse.fromJson(Map<String, dynamic> json) {
    String name = 'Free';
    String description = '';
    
    try {
      // Handle both direct response and nested data structure
      final data = json['data'];
      
      if (data is Map<String, dynamic>) {
        // Extract name - handle both String and int types
        final nameValue = data['name'] ?? data['package_name'] ?? 'Free';
        name = nameValue is String ? nameValue : nameValue.toString();
        
        // Extract description - handle both String and int types
        final descValue = data['description'] ?? data['package_description'] ?? '';
        description = descValue is String ? descValue : descValue.toString();
      } else if (data is List || data == null) {
        // Empty list or null data means no package
        name = 'Free';
        description = '';
      } else {
        // Try direct access from root
        final nameValue = json['name'] ?? json['package_name'] ?? 'Free';
        name = nameValue is String ? nameValue : nameValue.toString();
        
        final descValue = json['description'] ?? json['package_description'] ?? '';
        description = descValue is String ? descValue : descValue.toString();
      }
    } catch (e) {
      // Silent fail - use defaults
      name = 'Free';
      description = '';
    }
    
    return PackageResponse(name: name, description: description);
  }
}
