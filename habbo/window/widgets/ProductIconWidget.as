package com.sulake.habbo.window.widgets
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IIconWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.iterators.EmptyIterator;
   import com.sulake.core.window.utils.IIterator;
   import com.sulake.habbo.catalog.purse._SafeCls_6093;
   import com.sulake.habbo.room._SafeCls_6123;
   import com.sulake.habbo.room._SafeCls_5993;
   import com.sulake.habbo.session.furniture._SafeCls_5982;
   import com.sulake.habbo.window.HabboWindowManagerComponent;
   import com.sulake.habbo.window.utils._SafeCls_6431;
   import flash.display.BitmapData;
   
   public class ProductIconWidget implements _SafeCls_6153, _SafeCls_5993
   {
      
      public static const TYPE:String = "product_icon";
      
      private var _SafeStr_8031:Number;
      
      private var _SafeStr_6691:_SafeCls_6062;
      
      private var _windowManager:HabboWindowManagerComponent;
      
      private var _SafeStr_2622:_SafeCls_5986;
      
      private var _disposed:Boolean;
      
      private var _SafeStr_3383:IProductDisplayInfo;
      
      private var _SafeStr_7248:Number;
      
      public function ProductIconWidget(param1:_SafeCls_6062, param2:HabboWindowManagerComponent)
      {
         super();
         _SafeStr_6691 = param1;
         _windowManager = param2;
         _SafeStr_2622 = _SafeCls_5986(_windowManager.buildFromXML(XML(_windowManager.assets.getAssetByName("product_icon_xml").content)));
         _SafeStr_6691.rootWindow = _SafeStr_2622;
         clearPreviewer();
      }
      
      public function set productInfo(param1:IProductDisplayInfo) : *
      {
         _SafeStr_3383 = param1;
         previewImage(param1);
      }
      
      public function get productInfo() : IProductDisplayInfo
      {
         return _SafeStr_3383;
      }
      
      public function get properties() : Array
      {
         return [];
      }
      
      public function set properties(param1:Array) : void
      {
      }
      
      public function get iterator() : IIterator
      {
         return EmptyIterator.INSTANCE;
      }
      
      public function previewImage(param1:IProductDisplayInfo) : void
      {
         var _loc3_:_SafeCls_5982 = null;
         _loc3_ = null;
         var _loc2_:_SafeCls_6123 = null;
         var _loc5_:int = 0;
         _loc2_ = null;
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         if(param1 == null)
         {
            setUnknownImage();
            return;
         }
         switch(param1.productTypeId - -1)
         {
            case 0:
               setUnknownImage();
               break;
            case 1:
               _loc3_ = _windowManager.sessionDataManager.getWallItemData(parseInt(param1.itemTypeId));
               if(_loc3_ == null)
               {
                  clearPreviewer();
                  break;
               }
               var _loc4_:int = _SafeCls_6431.categoryMapping("I",_loc3_.id);
               if(_loc4_ == 1)
               {
                  imageResult = _windowManager.roomEngine.getWallItemIcon(_loc3_.id,this);
                  break;
               }
               clearPreviewer();
               break;
            case 2:
            case 12:
               _loc3_ = _windowManager.sessionDataManager.getFloorItemData(parseInt(param1.itemTypeId));
               if(_loc3_ == null)
               {
                  clearPreviewer();
                  break;
               }
               imageResult = _windowManager.roomEngine.getFurnitureIcon(_loc3_.id,this);
               break;
            case 3:
               _loc2_ = new _SafeCls_6123();
               _loc2_.data = _windowManager.catalog.getPixelEffectIcon(parseInt(param1.itemTypeId));
               imageResult = _loc2_;
               break;
            case 5:
               badgeResult = param1.itemTypeId;
               break;
            case 9:
               _loc7_ = parseInt(param1.itemTypeId);
               _loc6_ = _SafeCls_6093.getIconStyleFor(_loc7_,_windowManager.context.configuration,true);
               if(_loc6_ == 0)
               {
                  clearPreviewer();
                  break;
               }
               iconResult = _loc6_;
               break;
            case 10:
               _loc5_ = parseInt(param1.itemTypeId);
               _loc2_ = new _SafeCls_6123();
               _loc2_.data = _windowManager.freeFlowChat.chatStyleLibrary.getStyle(_loc5_).selectorPreview;
               imageResult = _loc2_;
               break;
            case 11:
               petResult = param1.petFigureString;
               break;
            default:
               _SafeCls_48.log("[ProductIconWidget] Can not yet handle this type of product: ");
               clearPreviewer();
         }
      }
      
      public function clearPreviewer() : void
      {
         _SafeStr_8031 = -1;
         productPreviewBitmap.visible = false;
         badgeImageWidget.visible = false;
         petImageWidget.visible = false;
         unknownImageWindow.visible = false;
         iconWindow.visible = false;
      }
      
      private function set imageResult(param1:_SafeCls_6123) : void
      {
         clearPreviewer();
         if(param1 != null)
         {
            _SafeStr_8031 = param1.id;
            setPreviewImage(param1.data);
         }
      }
      
      private function set badgeResult(param1:String) : void
      {
         clearPreviewer();
         badgeImageWidget.visible = true;
         var _loc2_:_SafeCls_6241 = badgeImageWidget.widget as _SafeCls_6241;
         _loc2_.badgeId = param1;
      }
      
      private function set petResult(param1:String) : void
      {
         clearPreviewer();
         petImageWidget.visible = true;
         var _loc2_:_SafeCls_6282 = petImageWidget.widget as _SafeCls_6282;
         _loc2_.figure = param1;
      }
      
      private function setUnknownImage() : void
      {
         clearPreviewer();
         unknownImageWindow.visible = true;
      }
      
      private function setPreviewImage(param1:BitmapData) : void
      {
         if(productPreviewBitmap == null)
         {
            return;
         }
         if(param1 == null)
         {
            productPreviewBitmap.visible = false;
            return;
         }
         productPreviewBitmap.bitmap = param1.clone();
         productPreviewBitmap.visible = true;
      }
      
      private function set iconResult(param1:int) : void
      {
         clearPreviewer();
         iconWindow.visible = true;
         iconWindow.style = param1;
         iconWindow.fitToSize();
      }
      
      public function imageReady(param1:int, param2:BitmapData) : void
      {
         if(_SafeStr_8031 == param1 && productPreviewBitmap != null)
         {
            setPreviewImage(param2);
         }
      }
      
      public function imageFailed(param1:int) : void
      {
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         _SafeStr_8031 = -1;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function get productPreviewBitmap() : _SafeCls_6139
      {
         return _SafeStr_2622.findChildByName("bitmap") as _SafeCls_6139;
      }
      
      private function get badgeImageWidget() : _SafeCls_6062
      {
         return _SafeStr_2622.findChildByName("badge_image_widget") as _SafeCls_6062;
      }
      
      private function get petImageWidget() : _SafeCls_6062
      {
         return _SafeStr_2622.findChildByName("pet_image_widget") as _SafeCls_6062;
      }
      
      private function get unknownImageWindow() : IStaticBitmapWrapperWindow
      {
         return _SafeStr_2622.findChildByName("unknown_image") as IStaticBitmapWrapperWindow;
      }
      
      private function get iconWindow() : IIconWindow
      {
         return _SafeStr_2622.findChildByName("icon") as IIconWindow;
      }
      
      public function set blend(param1:Number) : *
      {
         _SafeStr_7248 = param1;
         productPreviewBitmap.blend = blend;
         unknownImageWindow.blend = blend;
         badgeImageWidget.blend = blend;
         petImageWidget.blend = blend;
         (petImageWidget.widget as _SafeCls_6282).refresh();
         (badgeImageWidget.widget as _SafeCls_6241).refresh();
      }
      
      public function get blend() : Number
      {
         return _SafeStr_7248;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_5982 = "_-111"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_5993 = "_-y1q"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6093 = "_-z11"
 * @identifier _SafeCls_6123 = "_-d1X"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeCls_6153 = "_-nY"
 * @identifier _SafeCls_6241 = "_-aM"
 * @identifier _SafeCls_6282 = "_-r1Z"
 * @identifier _SafeCls_6431 = "_-kW"
 * @identifier _SafeStr_2622 = "_-w1N"
 * @identifier _SafeStr_3383 = "_-62"
 * @identifier _SafeStr_6691 = "_-f10"
 * @identifier _SafeStr_7248 = "_-g8"
 * @identifier _SafeStr_8031 = "_-Y1k"
 */
