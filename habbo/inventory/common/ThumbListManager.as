package com.sulake.habbo.inventory.common
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.habbo.inventory.IThumbListDrawableItem;
   import flash.display.BitmapData;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class ThumbListManager
   {
      
      private var _SafeStr_8660:IThumbListDataProvider;
      
      private var _SafeStr_6924:int;
      
      private var _SafeStr_7549:int = 1;
      
      private var _SafeStr_6567:BitmapData;
      
      private var _SafeStr_10630:int;
      
      private var _listItemWidth:int;
      
      private var _viewWidth:int;
      
      private var _SafeStr_8178:int;
      
      private var _thumbWidth:int;
      
      private var _SafeStr_6687:int;
      
      private var _SafeStr_7613:BitmapData;
      
      private var _SafeStr_10053:BitmapData;
      
      public function ThumbListManager(param1:_SafeCls_55, param2:IThumbListDataProvider, param3:String, param4:String, param5:int, param6:int)
      {
         super();
         _SafeStr_8660 = param2;
         var _loc7_:BitmapDataAsset = BitmapDataAsset(param1.getAssetByName(param3));
         if(_loc7_ != null)
         {
            _SafeStr_7613 = BitmapData(_loc7_.content);
         }
         var _loc8_:BitmapDataAsset = BitmapDataAsset(param1.getAssetByName(param4));
         if(_loc8_ != null)
         {
            _SafeStr_10053 = BitmapData(_loc8_.content);
         }
         _thumbWidth = _SafeStr_7613.width;
         _SafeStr_6687 = _SafeStr_7613.height;
         _viewWidth = param5;
         _SafeStr_8178 = param6;
         _SafeStr_6924 = Math.floor(_viewWidth / _thumbWidth);
         _SafeStr_6567 = new BitmapData(_viewWidth,_SafeStr_8178);
      }
      
      public function dispose() : void
      {
         _SafeStr_8660 = null;
         _SafeStr_6567 = null;
      }
      
      public function updateImageFromList() : void
      {
         _SafeStr_7549 = resolveRowCountFromList();
         if(_SafeStr_7549 == 0)
         {
            _SafeStr_6567 = new BitmapData(_viewWidth,_SafeStr_8178);
            return;
         }
         _SafeStr_6567 = new BitmapData(Math.max(_SafeStr_6924 * _thumbWidth,_viewWidth),Math.max(_SafeStr_7549 * _SafeStr_6687,_SafeStr_8178),true,16777215);
         _SafeStr_6567.fillRect(_SafeStr_6567.rect,4294967295);
         var _loc6_:int = 0;
         var _loc4_:Array = getList();
         var _loc5_:int = 0;
         while(0 < _SafeStr_7549)
         {
            var _loc3_:int = 0;
            while(0 < _SafeStr_6924)
            {
               if(_loc6_ < _loc4_.length)
               {
                  var _loc1_:IThumbListDrawableItem = _loc4_[_loc6_];
                  _loc6_++;
               }
               _loc3_++;
            }
            _loc5_++;
         }
      }
      
      public function addItemAsFirst(param1:IThumbListDrawableItem) : void
      {
         var _loc2_:BitmapData = null;
         var _loc4_:Rectangle = null;
         if(param1 == null)
         {
            return;
         }
         var _loc5_:Point = resolveLastItemGridLoc();
         if(_loc5_.x == _SafeStr_6924 && _SafeStr_6567.height < _loc5_.y * _SafeStr_6687)
         {
            _loc2_ = new BitmapData(_SafeStr_6567.width,_SafeStr_6567.height + _SafeStr_6687);
         }
         else
         {
            _loc2_ = new BitmapData(_SafeStr_6567.width,_SafeStr_6567.height);
         }
         var _loc3_:BitmapData = createThumbImage(param1.iconImage,param1.isSelected);
         _loc2_.copyPixels(_loc3_,_loc3_.rect,new Point(0,0),null,null,true);
         _loc4_ = new Rectangle(0,0,_thumbWidth * (_SafeStr_6924 - 1),_SafeStr_6687);
         _loc2_.copyPixels(_SafeStr_6567,_loc4_,new Point(_thumbWidth,0),null,null,true);
         _loc4_ = new Rectangle(_thumbWidth * (_SafeStr_6924 - 1),0,_thumbWidth,_SafeStr_6567.height);
         _loc2_.copyPixels(_SafeStr_6567,_loc4_,new Point(0,_SafeStr_6687),null,null,true);
         _loc4_ = new Rectangle(0,_SafeStr_6687,_thumbWidth * (_SafeStr_6924 - 1),_SafeStr_6567.height - _SafeStr_6687);
         _loc2_.copyPixels(_SafeStr_6567,_loc4_,new Point(_thumbWidth,_SafeStr_6687),null,null,true);
         _SafeStr_6567 = _loc2_;
      }
      
      public function replaceItemImage(param1:int, param2:IThumbListDrawableItem) : void
      {
         if(param2 == null)
         {
            return;
         }
         var _loc4_:Point = resolveGridLocationFromIndex(param1);
         var _loc5_:Point = new Point(_loc4_.x * _thumbWidth,_loc4_.y * _SafeStr_6687);
         var _loc3_:BitmapData = createThumbImage(param2.iconImage,param2.isSelected);
         _SafeStr_6567.copyPixels(_loc3_,_loc3_.rect,_loc5_,null,null,true);
      }
      
      public function getListImage() : BitmapData
      {
         return _SafeStr_6567;
      }
      
      public function removeItemInIndex(param1:int) : void
      {
         var _loc2_:Point = resolveGridLocationFromIndex(param1);
         removeItemInImage(_loc2_);
      }
      
      public function removeItemInLocation(param1:Point) : void
      {
         var _loc2_:Point = resolveGridLocationFromImage(param1);
         removeItemInImage(_loc2_);
      }
      
      public function updateListItem(param1:int) : void
      {
         var _loc2_:IThumbListDrawableItem = getDrawableItem(param1);
         replaceItemImage(param1,_loc2_);
      }
      
      private function getList() : Array
      {
         var _loc1_:Array = null;
         if(_SafeStr_8660 != null)
         {
            _loc1_ = _SafeStr_8660.getDrawableList();
         }
         return _loc1_ ? _loc1_ : [];
      }
      
      private function getDrawableItem(param1:int) : IThumbListDrawableItem
      {
         var _loc2_:Array = getList();
         if(param1 >= 0 && param1 < _loc2_.length)
         {
            return _loc2_[param1] as IThumbListDrawableItem;
         }
         return null;
      }
      
      private function resolveRowCountFromList() : int
      {
         var _loc1_:Array = getList();
         return int(Math.ceil(_loc1_.length / _SafeStr_6924));
      }
      
      private function resolveLastItemGridLoc() : Point
      {
         var _loc2_:Array = getList();
         return resolveGridLocationFromIndex(_loc2_.length - 1);
      }
      
      public function resolveIndexFromImageLocation(param1:Point) : int
      {
         var _loc3_:Point = resolveGridLocationFromImage(param1);
         return int(_loc3_.y * _SafeStr_6924 + _loc3_.x);
      }
      
      private function resolveGridLocationFromImage(param1:Point) : Point
      {
         var _loc2_:int = Math.floor(param1.y / _SafeStr_6687);
         var _loc3_:int = Math.floor(param1.x / _thumbWidth);
         return new Point(_loc3_,_loc2_);
      }
      
      private function resolveGridLocationFromIndex(param1:int) : Point
      {
         var _loc2_:int = Math.floor(param1 / _SafeStr_6924);
         var _loc3_:int = param1 % _SafeStr_6924;
         return new Point(_loc3_,_loc2_);
      }
      
      private function removeItemInImage(param1:Point) : void
      {
         var _loc7_:Rectangle = null;
         var _loc3_:Point = null;
         var _loc6_:int = 0;
         var _loc8_:int = 0;
         var _loc2_:BitmapData = null;
         var _loc9_:BitmapData = null;
         var _loc5_:BitmapData = null;
         var _loc12_:BitmapData = null;
         if(param1.x >= _SafeStr_6924)
         {
            return;
         }
         if(param1.y >= _SafeStr_7549)
         {
            return;
         }
         var _loc11_:int = _SafeStr_6924 - param1.x - 1;
         _loc7_ = new Rectangle((param1.x + 1) * _thumbWidth,param1.y * _SafeStr_6687,_loc11_ * _thumbWidth,_SafeStr_6687);
         _loc3_ = new Point(param1.x * _thumbWidth,param1.y * _SafeStr_6687);
         var _loc4_:BitmapData = new BitmapData(_loc7_.width + _thumbWidth,_loc7_.height);
         _loc4_.fillRect(_loc4_.rect,4294967295);
         _loc4_.copyPixels(_SafeStr_6567,_loc7_,new Point(0,0),null,null,true);
         _SafeStr_6567.copyPixels(_loc4_,_loc4_.rect,_loc3_,null,null,true);
         if(param1.y < _SafeStr_7549 - 1)
         {
            _loc6_ = _SafeStr_6567.width - _thumbWidth;
            _loc8_ = _SafeStr_6567.height - (param1.y + 1) * _SafeStr_6687;
            _loc2_ = new BitmapData(_loc6_,_loc8_);
            _loc7_ = new Rectangle(_thumbWidth,(param1.y + 1) * _SafeStr_6687,_loc2_.width,_loc2_.height);
            _loc2_.copyPixels(_SafeStr_6567,_loc7_,new Point(0,0),null,null,true);
            _loc9_ = new BitmapData(_thumbWidth,_loc7_.height);
            _loc7_.x = 0;
            _loc7_.width = _thumbWidth;
            _loc9_.copyPixels(_SafeStr_6567,_loc7_,new Point(0,0),null,null,true);
            _SafeStr_6567.fillRect(new Rectangle(0,_SafeStr_6567.height - _SafeStr_6687,_SafeStr_6567.width,_SafeStr_6687),4294967295);
            _loc3_ = new Point(_SafeStr_6567.width - _thumbWidth,_loc7_.y - _SafeStr_6687);
            _SafeStr_6567.copyPixels(_loc9_,_loc9_.rect,_loc3_,null,null,true);
            _loc3_ = new Point(0,_loc7_.y);
            _SafeStr_6567.copyPixels(_loc2_,_loc2_.rect,_loc3_,null,null,true);
         }
         var _loc10_:int = getList().length - 1;
         if(_loc10_ > 0)
         {
            param1 = resolveGridLocationFromIndex(_loc10_);
            if(param1.x == _SafeStr_6924 - 1)
            {
               _loc5_ = new BitmapData(_SafeStr_6567.width,_SafeStr_6567.height - _SafeStr_6687);
               _loc7_ = new Rectangle(0,0,_SafeStr_6567.width,_SafeStr_6567.height - _SafeStr_6687);
               _loc5_.copyPixels(_SafeStr_6567,_loc7_,new Point(0,0),null,null,true);
               _SafeStr_6567 = _loc5_;
               _SafeStr_7549 = _SafeStr_7549 - 1;
            }
         }
         if(_SafeStr_6567.height < _SafeStr_8178)
         {
            _loc12_ = new BitmapData(_SafeStr_6567.width,_SafeStr_8178);
            _loc12_.fillRect(_loc12_.rect,4294967295);
            _loc12_.copyPixels(_SafeStr_6567,_SafeStr_6567.rect,new Point(0,0),null,null,true);
            _SafeStr_6567 = _loc12_;
         }
      }
      
      private function createThumbImage(param1:BitmapData = null, param2:Boolean = false) : BitmapData
      {
         var _loc3_:Point = null;
         var _loc4_:BitmapData = new BitmapData(_SafeStr_7613.width,_SafeStr_7613.height);
         if(param2)
         {
            _loc4_.copyPixels(_SafeStr_10053,_SafeStr_7613.rect,new Point(0,0),null,null,false);
         }
         else
         {
            _loc4_.copyPixels(_SafeStr_7613,_SafeStr_7613.rect,new Point(0,0),null,null,false);
         }
         if(param1 != null)
         {
            _loc3_ = new Point((_loc4_.width - param1.width) / 2,(_loc4_.height - param1.height) / 2);
            _loc4_.copyPixels(param1,param1.rect,_loc3_,null,null,true);
         }
         return _loc4_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeStr_6567 = "_-h1"
 * @identifier _SafeStr_6687 = "_-ip"
 * @identifier _SafeStr_6924 = "_-P1q"
 * @identifier _SafeStr_7549 = "_-rp"
 * @identifier _SafeStr_7613 = "_-zk"
 * @identifier _SafeStr_8178 = "_-cD"
 * @identifier _SafeStr_8660 = "_-Yp"
 * @identifier _SafeStr_10053 = "_-9X"
 * @identifier _SafeStr_10630 = "_-o1R"
 */
