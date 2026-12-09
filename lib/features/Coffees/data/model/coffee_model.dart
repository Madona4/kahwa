import '../../domain/entities/coffee_entity.dart';

class CoffeeModel {
  final String ?name;
  final String ?category;
  final double ?price;
  final double ?rating;
  final String?id;
  final String? imageUrl;
  CoffeeModel({ this.name, this.category, this.price, this.rating, this.id, this.imageUrl});
  factory CoffeeModel.fromJson(Map<String,dynamic>json,String id){
    return CoffeeModel(
      id:id,
      name:json['name'],
      category: json['category'],
      price: (json['price'] as num?)?.toDouble(),
      rating: (json['rating'] as num?)?.toDouble(),
      imageUrl: (json['imageUrl'])


    );
  }
  Map<String,dynamic>toJson(){
    return{
      'name':name,
      'price':price,
      'rating':rating,
      'category':category,
      'imageUrl':imageUrl

    };

  }
  factory CoffeeModel.fromEntity(CoffeeEntity e){
    return CoffeeModel(id:e.id,name:e.name,category:e.category,price:e.price,rating:e.rating,imageUrl:e.imageUrl);

  }
  CoffeeEntity toEntity(){
    return CoffeeEntity(
      id:id,
      name: name,
      category: category,
      price: price,
      rating: rating,
      imageUrl:imageUrl


    );
  }







} 