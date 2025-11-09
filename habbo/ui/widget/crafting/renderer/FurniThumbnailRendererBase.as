package com.sulake.habbo.ui.widget.crafting.renderer
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.room._SafeCls_6123;
   import com.sulake.habbo.room._SafeCls_5993;
   import com.sulake.habbo.session.furniture._SafeCls_5982;
   import com.sulake.habbo.ui.widget.crafting.CraftingWidget;
   import com.sulake.habbo.ui.widget.crafting.utils.CraftingFurnitureItem;
   import flash.display.BitmapData;
   
   public class FurniThumbnailRendererBase implements _SafeCls_5993
   {
      
      private const THUMB_BLEND_ITEMS_AVAILABLE:Number = 1;
      
      private const THUMB_BLEND_ITEMS_NOT_AVAILABLE:Number = 0.2;
      
      protected var _SafeStr_6541:CraftingWidget;
      
      protected var _SafeStr_2158:CraftingFurnitureItem;
      
      protected var _window:_SafeCls_5986;
      
      public function FurniThumbnailRendererBase(param1:CraftingFurnitureItem, param2:_SafeCls_5986, param3:CraftingWidget)
      {
         super();
         _SafeStr_6541 = param3;
         _window = param2;
         _SafeStr_2158 = param1;
         requestIconFromRoomEngine(furnitureData);
         updateItemCount();
         _window.procedure = onMouseDown;
         var _loc4_:IRegionWindow = param2.findChildByName("tooltip") as IRegionWindow;
         _loc4_.toolTipCaption = param1.furnitureData.localizedName;
      }
      
      public function dispose() : void
      {
         if(_window)
         {
            _window.removeEventListener("mouseDown",onMouseDown);
            _window.dispose();
            _window = null;
         }
      }
      
      private function requestIconFromRoomEngine(param1:_SafeCls_5982) : void
      {
         var _loc2_:_SafeCls_6123 = null;
         switch(param1.type)
         {
            case "s":
               _loc2_ = _SafeStr_6541.handler.container.roomEngine.getFurnitureIcon(param1.id,this);
               break;
            case "i":
               _loc2_ = _SafeStr_6541.handler.container.roomEngine.getWallItemIcon(param1.id,this);
         }
         if(_loc2_.data)
         {
            imageReady(0,_loc2_.data);
         }
      }
      
      public function imageReady(param1:int, param2:BitmapData) : void
      {
         if(!_window)
         {
            return;
         }
         var _loc3_:_SafeCls_6139 = _window.findChildByTag("BITMAP") as _SafeCls_6139;
         if(_loc3_ && param2)
         {
            _loc3_.bitmap = param2;
         }
      }
      
      public function imageFailed(param1:int) : void
      {
      }
      
      public function updateItemCount() : void
      {
      }
      
      protected function hideItemCount() : void
      {
         var _loc1_:_SafeCls_5959 = _window.findChildByName("number_container");
         if(_loc1_)
         {
            _loc1_.visible = false;
         }
      }
      
      protected function updateGroupItemCount(param1:int) : void
      {
         var _loc3_:ITextWindow = null;
         if(!_window || Boolean(_window.disposed))
         {
            return;
         }
         var _loc2_:_SafeCls_5959 = _window.findChildByName("number_container");
         _loc2_.visible = param1 > 0;
         if(param1 > 0)
         {
            _loc3_ = _window.findChildByName("number") as ITextWindow;
            _loc3_.text = String(param1);
         }
      }
      
      protected function updateBitmapBlend(param1:Boolean) : void
      {
         var _loc2_:_SafeCls_6139 = _window.findChildByName("bitmap") as _SafeCls_6139;
         if(param1)
         {
            _loc2_.blend = 1;
         }
         else
         {
            _loc2_.blend = 0.2;
         }
      }
      
      private function onMouseDown(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_DOWN")
         {
            return;
         }
         onTriggered();
      }
      
      protected function onTriggered() : void
      {
      }
      
      public function get content() : CraftingFurnitureItem
      {
         return _SafeStr_2158;
      }
      
      protected function get furnitureData() : _SafeCls_5982
      {
         return content ? content.furnitureData : null;
      }
      
      public function get window() : _SafeCls_5986
      {
         return _window;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5982 = "_-111"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_5993 = "_-y1q"
 * @identifier _SafeCls_6123 = "_-d1X"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeStr_2158 = "_-G1A"
 * @identifier _SafeStr_6541 = "_-c1n"
 */
