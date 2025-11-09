package com.sulake.habbo.window.widgets
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.enum.PivotPoint;
   import com.sulake.core.window.iterators.EmptyIterator;
   import com.sulake.core.window.theme._SafeCls_6164;
   import com.sulake.core.window.utils.IIterator;
   import com.sulake.core.window.utils.PropertyStruct;
   import com.sulake.core.window.utils._SafeCls_6125;
   import com.sulake.habbo.room._SafeCls_6123;
   import com.sulake.habbo.room._SafeCls_5993;
   import com.sulake.habbo.session.furniture._SafeCls_5982;
   import com.sulake.habbo.window.HabboWindowManagerComponent;
   import com.sulake.habbo.window.utils.EffectPreviewer;
   import com.sulake.habbo.window.utils._SafeCls_6431;
   import com.sulake.room.utils.Vector3d;
   import flash.display.BitmapData;
   
   public class ProductImageWidget implements _SafeCls_6025, _SafeCls_5993
   {
      
      public static const TYPE:String = "product_image";
      
      private var _SafeStr_8031:Number;
      
      private var _SafeStr_6691:_SafeCls_6062;
      
      private var _windowManager:HabboWindowManagerComponent;
      
      private var _SafeStr_7358:EffectPreviewer;
      
      private var _SafeStr_2622:_SafeCls_5986;
      
      private var _disposed:Boolean;
      
      private var _SafeStr_3383:IProductDisplayInfo;
      
      private var _SafeStr_7929:uint;
      
      private var _SafeStr_7248:Number = 1;
      
      private var _SafeStr_9601:int = -1;
      
      private var _SafeStr_9581:String = "";
      
      private var _SafeStr_7139:int = 0;
      
      public function ProductImageWidget(param1:_SafeCls_6062, param2:HabboWindowManagerComponent)
      {
         super();
         _SafeStr_6691 = param1;
         _windowManager = param2;
         _SafeStr_2622 = _SafeCls_5986(_windowManager.buildFromXML(XML(_windowManager.assets.getAssetByName("product_image_xml").content)));
         _SafeStr_7358 = new EffectPreviewer(effectImageWidget,param2.avatarRenderer);
         _SafeStr_6691.rootWindow = _SafeStr_2622;
         _SafeStr_2622.width = _SafeStr_6691.width;
         _SafeStr_2622.height = _SafeStr_6691.height;
         setPlaceholder();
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
         var _loc2_:Array = [];
         if(_disposed)
         {
            return _loc2_;
         }
         var _loc1_:_SafeCls_6164 = _windowManager.getThemeManager().getPropertyDefaults(_SafeStr_6691.style);
         _loc2_.push(_loc1_._SafeStr_2484("pivot_point").withValue(PivotPoint.PIVOT_NAMES[_SafeStr_7929]));
         return _loc2_;
      }
      
      public function set properties(param1:Array) : void
      {
         for each(var _loc2_ in param1)
         {
            var _loc3_:* = _loc2_.key;
            if("pivot_point" === _loc3_)
            {
               pivot = PivotPoint.pivotFromName(String(_loc2_.value));
            }
         }
      }
      
      public function get pivot() : uint
      {
         return _SafeStr_7929;
      }
      
      public function set pivot(param1:uint) : void
      {
         _SafeStr_7929 = param1;
         (productPreviewBitmap as _SafeCls_6125).pivotPoint = param1;
         (badgeImageWidget.widget as BadgeImageWidget).pivotPoint = param1;
         placeholderImage.pivotPoint = param1;
         refresh();
      }
      
      private function refresh() : void
      {
         if(_SafeStr_3383 != null)
         {
            previewImage(_SafeStr_3383);
         }
      }
      
      public function get iterator() : IIterator
      {
         return EmptyIterator.INSTANCE;
      }
      
      public function previewImage(param1:IProductDisplayInfo) : void
      {
         var _loc6_:String = null;
         var _loc3_:_SafeCls_5982 = null;
         _loc3_ = null;
         var _loc2_:_SafeCls_6123 = null;
         var _loc4_:BitmapData = null;
         if(param1 == null)
         {
            setUnknownImage();
            return;
         }
         if(handlePreviewImageEasterEgg(param1))
         {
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
               var _loc5_:int = _SafeCls_6431.categoryMapping("I",_loc3_.id);
               if(_loc5_ == 1)
               {
                  imageResult = _windowManager.roomEngine.getWallItemImage(_loc3_.id,new Vector3d(90),64,this);
                  break;
               }
               clearPreviewer();
               break;
            case 2:
               _loc3_ = _windowManager.sessionDataManager.getFloorItemData(parseInt(param1.itemTypeId));
               if(_loc3_ == null)
               {
                  clearPreviewer();
                  break;
               }
               imageResult = _windowManager.roomEngine.getFurnitureImage(_loc3_.id,new Vector3d(90,0,0),64,this);
               break;
            case 3:
               if(param1.itemTypeId == "")
               {
                  clearPreviewer();
                  break;
               }
               setEffectResult(_windowManager.sessionDataManager.figure,parseInt(param1.itemTypeId));
               break;
            case 5:
               badgeResult = param1.itemTypeId;
               break;
            case 10:
               _loc2_ = new _SafeCls_6123();
               _loc4_ = _SafeCls_6431.createChatItemPreview(_windowManager,parseInt(param1.itemTypeId));
               if(_loc4_ == null)
               {
                  clearPreviewer();
                  break;
               }
               _loc2_.data = _loc4_;
               imageResult = _loc2_;
               break;
            case 11:
               petResult = param1.petFigureString;
               break;
            case 12:
               avatarResult = _loc6_ = _windowManager.avatarRenderer.getFigureStringWithFigureIds(_windowManager.sessionDataManager.figure,_windowManager.sessionDataManager.gender,param1.figureSetIds);
               break;
            default:
               _SafeCls_48.log("[ProductImageWidget] Can not yet handle this type of product: ");
               clearPreviewer();
         }
      }
      
      private function handlePreviewImageEasterEgg(param1:IProductDisplayInfo) : Boolean
      {
         if(param1.productTypeId == _SafeStr_9601 && param1.itemTypeId == _SafeStr_9581)
         {
            _SafeStr_7139 += 1;
         }
         else
         {
            _SafeStr_7139 = 1;
         }
         _SafeStr_9601 = param1.productTypeId;
         _SafeStr_9581 = param1.itemTypeId;
         if(param1.productTypeId == 9)
         {
            var _loc4_:String = "";
            if(_SafeStr_7139 == 7)
            {
               _loc4_ = "Evil Frank";
            }
            if(_SafeStr_7139 == 10)
            {
               _loc4_ = "Bonne Blonde";
            }
            if(_SafeStr_7139 == 15)
            {
               _loc4_ = "Furni fairy";
            }
            if(_SafeStr_7139 == 22)
            {
               _loc4_ = "Wacky Wired";
            }
            if(_SafeStr_7139 == 35)
            {
               _loc4_ = "Quacky duck";
            }
            if(_SafeStr_7139 == 70)
            {
               _loc4_ = "Pixel poo";
            }
            if(_SafeStr_7139 == 100)
            {
               _loc4_ = "Bobba filtered";
            }
            var _loc2_:_SafeCls_6123 = new _SafeCls_6123();
            var _loc3_:BitmapData = _SafeCls_6431.createChatItemPreview(_windowManager,parseInt(param1.itemTypeId),null);
            return false;
         }
         return false;
      }
      
      public function clearPreviewer() : void
      {
         _SafeStr_8031 = -1;
         avatarImageWidget.visible = false;
         productPreviewBitmap.visible = false;
         badgeImageWidget.visible = false;
         placeholderImage.visible = false;
         petImageWidget.visible = false;
         _SafeStr_7358.visible = false;
         unknownImageWindow.visible = false;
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
      
      private function centerWindow(param1:_SafeCls_6062) : void
      {
         param1.x = _SafeStr_2622.width / 2 - param1.width / 2;
         param1.y = _SafeStr_2622.height / 2 - param1.height / 2;
      }
      
      private function set avatarResult(param1:String) : void
      {
         clearPreviewer();
         avatarImageWidget.visible = true;
         var _loc2_:_SafeCls_6167 = avatarImageWidget.widget as _SafeCls_6167;
         _loc2_.figure = param1;
         centerWindow(avatarImageWidget);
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
      
      private function setEffectResult(param1:String, param2:int) : void
      {
         clearPreviewer();
         centerWindow(effectImageWidget);
         effectImageWidget.y += 50;
         _SafeStr_7358.visible = true;
         _SafeStr_7358.update(param1,param2);
      }
      
      private function setUnknownImage() : void
      {
         clearPreviewer();
         unknownImageWindow.visible = true;
      }
      
      public function setPlaceholder() : void
      {
         clearPreviewer();
         placeholderImage.visible = true;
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
         if(_SafeStr_7358 != null)
         {
            _SafeStr_7358.dispose();
            _SafeStr_7358 = null;
         }
         _SafeStr_8031 = -1;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function get placeholderImage() : IStaticBitmapWrapperWindow
      {
         return _SafeStr_2622.findChildByName("placeholder_image") as IStaticBitmapWrapperWindow;
      }
      
      private function get productPreviewBitmap() : _SafeCls_6139
      {
         return _SafeStr_2622.findChildByName("product_preview") as _SafeCls_6139;
      }
      
      private function get avatarImageWidget() : _SafeCls_6062
      {
         return _SafeStr_2622.findChildByName("avatar_image_widget") as _SafeCls_6062;
      }
      
      private function get badgeImageWidget() : _SafeCls_6062
      {
         return _SafeStr_2622.findChildByName("badge_image_widget") as _SafeCls_6062;
      }
      
      private function get petImageWidget() : _SafeCls_6062
      {
         return _SafeStr_2622.findChildByName("pet_image_widget") as _SafeCls_6062;
      }
      
      private function get effectImageWidget() : _SafeCls_6062
      {
         return _SafeStr_2622.findChildByName("effect_image_widget") as _SafeCls_6062;
      }
      
      private function get unknownImageWindow() : IStaticBitmapWrapperWindow
      {
         return _SafeStr_2622.findChildByName("unknown_image") as IStaticBitmapWrapperWindow;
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
 * @identifier _SafeCls_6025 = "_-32z"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6123 = "_-d1X"
 * @identifier _SafeCls_6125 = "_-O1n"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeCls_6164 = "_-l1b"
 * @identifier _SafeCls_6167 = "_-AY"
 * @identifier _SafeCls_6241 = "_-aM"
 * @identifier _SafeCls_6282 = "_-r1Z"
 * @identifier _SafeCls_6431 = "_-kW"
 * @identifier _SafeStr_2484 = "get"
 * @identifier _SafeStr_2622 = "_-w1N"
 * @identifier _SafeStr_3383 = "_-62"
 * @identifier _SafeStr_6691 = "_-f10"
 * @identifier _SafeStr_7139 = "_-Xz"
 * @identifier _SafeStr_7248 = "_-g8"
 * @identifier _SafeStr_7358 = "_-DL"
 * @identifier _SafeStr_7929 = "_-pp"
 * @identifier _SafeStr_8031 = "_-Y1k"
 * @identifier _SafeStr_9581 = "_-cT"
 * @identifier _SafeStr_9601 = "_-O2Y"
 */
