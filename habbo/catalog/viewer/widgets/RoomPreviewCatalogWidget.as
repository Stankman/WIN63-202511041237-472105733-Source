package com.sulake.habbo.catalog.viewer.widgets
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog._SafeCls_5979;
   import com.sulake.habbo.catalog.viewer._SafeCls_6078;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetInitPurchaseEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetUpdateRoomPreviewEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.SelectProductEvent;
   import com.sulake.habbo.room._SafeCls_6123;
   import com.sulake.habbo.room._SafeCls_5993;
   import com.sulake.room.utils.Vector3d;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class RoomPreviewCatalogWidget extends CatalogWidget implements _SafeCls_6184, _SafeCls_5993, _SafeCls_6078
   {
      
      private var _imageResultIdRoom:int = -1;
      
      private var _SafeStr_8860:int = -1;
      
      private var _SafeStr_6973:BitmapData = null;
      
      private var _SafeStr_7022:BitmapData = null;
      
      private var _SafeStr_7028:Object;
      
      private var _offer:_SafeCls_5979;
      
      public function RoomPreviewCatalogWidget(param1:_SafeCls_5986)
      {
         super(param1);
      }
      
      override public function dispose() : void
      {
         if(_SafeStr_6973 != null)
         {
            _SafeStr_6973.dispose();
            _SafeStr_6973 = null;
         }
         if(_SafeStr_7022 != null)
         {
            _SafeStr_7022.dispose();
            _SafeStr_7022 = null;
         }
         events.removeEventListener("UPDATE_ROOM_PREVIEW",onUpdateRoomPreview);
         super.dispose();
      }
      
      override public function init() : Boolean
      {
         if(!super.init())
         {
            return false;
         }
         var _loc1_:_SafeCls_6139 = window.getChildByName("catalog_floor_preview_example") as _SafeCls_6139;
         _loc1_.procedure = eventProc;
         events.addEventListener("UPDATE_ROOM_PREVIEW",onUpdateRoomPreview);
         events.addEventListener("SELECT_PRODUCT",onPreviewProduct);
         return true;
      }
      
      private function onPreviewProduct(param1:SelectProductEvent) : void
      {
         if(param1 == null)
         {
            return;
         }
         _offer = param1.offer;
      }
      
      private function eventProc(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_UP")
         {
            _SafeStr_7028 = null;
         }
         else if(param1.type == "WME_DOWN")
         {
            if(param2 == null)
            {
               return;
            }
            _SafeStr_7028 = param2;
         }
         else if(param1.type == "WME_OUT" && _SafeStr_7028 != null && _SafeStr_7028 == param2)
         {
            if(_offer)
            {
               (page.viewer.catalog as HabboCatalog).requestSelectedItemToMover(this,_offer);
               _SafeStr_7028 = null;
            }
         }
         else if(param1.type == "WME_UP")
         {
            _SafeStr_7028 == null;
         }
         else if(param1.type == "WME_CLICK")
         {
            _SafeStr_7028 == null;
         }
         else if(param1.type == "WME_DOUBLE_CLICK")
         {
            _SafeStr_7028 = null;
         }
      }
      
      public function onDragAndDropDone(param1:Boolean, param2:String) : void
      {
         if(disposed)
         {
            return;
         }
         if(param1)
         {
            events.dispatchEvent(new CatalogWidgetInitPurchaseEvent(false,param2));
         }
      }
      
      public function stopDragAndDrop() : void
      {
      }
      
      private function onUpdateRoomPreview(param1:CatalogWidgetUpdateRoomPreviewEvent) : void
      {
         var _loc3_:_SafeCls_6123 = page.viewer.roomEngine.getRoomImage(param1.floorType,param1.wallType,param1.landscapeType,param1.tileSize,this,"ads_twi_windw");
         var _loc5_:_SafeCls_6123 = page.viewer.roomEngine.getGenericRoomObjectImage("ads_twi_windw","",new Vector3d(180,0,0),param1.tileSize,this);
         if(_loc3_ != null && _loc5_ != null)
         {
            _imageResultIdRoom = _loc3_.id;
            _SafeStr_8860 = _loc5_.id;
            var _loc4_:BitmapData = _loc3_.data as BitmapData;
            var _loc2_:BitmapData = _loc5_.data as BitmapData;
            if(_SafeStr_6973 != null)
            {
               _SafeStr_6973.dispose();
            }
            if(_SafeStr_7022 != null)
            {
               _SafeStr_7022.dispose();
            }
            _SafeStr_6973 = null;
            _SafeStr_7022 = null;
            setRoomImage(null,null);
         }
      }
      
      private function setRoomImage(param1:BitmapData, param2:BitmapData) : void
      {
         var _loc3_:_SafeCls_6139 = null;
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc9_:int = 0;
         var _loc8_:int = 0;
         if(param1 != null && param2 != null && !window.disposed)
         {
            _loc3_ = window.getChildByName("catalog_floor_preview_example") as _SafeCls_6139;
            if(_loc3_ != null)
            {
               if(_loc3_.bitmap == null)
               {
                  _loc3_.bitmap = new BitmapData(_loc3_.width,_loc3_.height,true,16777215);
               }
               _loc5_ = -45;
               _loc4_ = 20;
               _loc3_.bitmap.fillRect(_loc3_.bitmap.rect,16777215);
               _loc6_ = (_loc3_.width - param1.width) / 2 + _loc5_;
               _loc7_ = (_loc3_.height - param1.height) / 2 + _loc4_;
               _loc3_.bitmap.copyPixels(param1,param1.rect,new Point(_loc6_,_loc7_),null,null,true);
               _loc9_ = _loc3_.width / 2 + _loc5_;
               _loc8_ = _loc3_.height / 2 + _loc4_ - param2.height;
               _loc9_ += 1;
               _loc8_ += 44;
               _loc3_.bitmap.copyPixels(param2,param2.rect,new Point(_loc9_,_loc8_),null,null,true);
               _loc3_.invalidate();
            }
         }
      }
      
      public function imageReady(param1:int, param2:BitmapData) : void
      {
         if(disposed)
         {
            return;
         }
         switch(param1)
         {
            case _imageResultIdRoom:
               _imageResultIdRoom = 0;
               if(_SafeStr_6973 != null)
               {
                  _SafeStr_6973.dispose();
               }
               _SafeStr_6973 = param2;
               break;
            case _SafeStr_8860:
               _SafeStr_8860 = 0;
               if(_SafeStr_7022 != null)
               {
                  _SafeStr_7022.dispose();
               }
               _SafeStr_7022 = param2;
         }
         if(_SafeStr_6973 != null && _SafeStr_7022 != null)
         {
            setRoomImage(_SafeStr_6973,_SafeStr_7022);
         }
      }
      
      public function imageFailed(param1:int) : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5979 = "_-s1F"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_5993 = "_-y1q"
 * @identifier _SafeCls_6078 = "_-wH"
 * @identifier _SafeCls_6123 = "_-d1X"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeCls_6184 = "_-HU"
 * @identifier _SafeStr_6973 = "_-q1b"
 * @identifier _SafeStr_7022 = "_-r1E"
 * @identifier _SafeStr_7028 = "_-GE"
 * @identifier _SafeStr_8860 = "_-Ox"
 */
