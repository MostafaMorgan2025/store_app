import 'package:flutter/material.dart';
import 'package:store_app/models/product_model.dart';
import 'package:store_app/services/update_product.dart';
import 'package:store_app/widgets/custom_buttom.dart';
import 'package:store_app/widgets/custom_text_field.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class UpdateProductPage extends StatefulWidget {
   UpdateProductPage({super.key});
  static String id='update product';

  @override
  State<UpdateProductPage> createState() => _UpdateProductPageState();
}

class _UpdateProductPageState extends State<UpdateProductPage> {
  String? productName,desc,image;

  String? price;
bool isLoading=false;
  @override
  Widget build(BuildContext context) {
   ProductModel product=ModalRoute.of(context)!.settings.arguments as ProductModel;
    return ModalProgressHUD(
      inAsyncCall:isLoading   ,
      child: Scaffold(
        appBar: AppBar(
          title: Text('update product',style: TextStyle(
            color: Colors.black
          ),),
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(

              children: [
                SizedBox(height: 100,),
                CustomTextField(
              onChanged: (data) {
                productName = data;
              },
                  hintText: 'Product Name',
                ),
                SizedBox(height: 10,),
                CustomTextField(
                  onChanged: (data){
                    desc=data;
                  },
                  hintText: 'description',
                ),
                SizedBox(height: 10,),
                CustomTextField(
                  inputType: TextInputType.number,
                  onChanged: (data) {
                    price =data;
                  },
                  hintText: 'price',
                ),
                SizedBox(height: 10,),
                CustomTextField(
                  onChanged: (data) {
                    image = data;
                  },
                  hintText: 'image',
                ),
                SizedBox(height: 50,),
                CustomButton(
                    text: 'Update',
                onTap: ()async{
                      isLoading=true;
                      setState(() {

                      });

                      try {
                        await  updateProduct(product);
                        print('success');
                      }catch(e){
                        print(e.toString());
                      }
                      isLoading=false;
                      setState(() {

                      });

                },


                ),

              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> updateProduct(ProductModel product)async {
    await UpdateProductService().updateProduct(
      id: product.id,
      title: productName ?? product.title,
      price: price ?? product.price.toString(),
      desc: desc ?? product.description,
      image: image ?? product.image,
      category: product.category,
    );
  }
}
