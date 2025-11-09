package com.sulake.habbo.avatar.common
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components.IScrollableGridWindow;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   
   public class AvatarEditorGridView implements _SafeCls_6272
   {
      
      public static const REMOVE_ITEM:String = "REMOVE_ITEM";
      
      public static const GET_MORE:String = "GET_MORE";
      
      private const MAX_COLOR_LAYERS:int = 2;
      
      private var _SafeStr_6543:_SafeCls_5986;
      
      private var _SafeStr_6558:_SafeCls_6181;
      
      private var _SafeStr_7075:IItemGridWindow;
      
      private var _SafeStr_7180:Array;
      
      private var _SafeStr_2629:String;
      
      private var _SafeStr_8034:_SafeCls_5959;
      
      private var _SafeStr_2752:_SafeCls_5959;
      
      public function AvatarEditorGridView(param1:_SafeCls_5986)
      {
         super();
         _SafeStr_6543 = param1;
         _SafeStr_7075 = _SafeStr_6543.findChildByName("thumbs") as IItemGridWindow;
         _SafeStr_7180 = [];
         _SafeStr_7180.push(_SafeStr_6543.findChildByName("palette0") as IItemGridWindow);
         _SafeStr_7180.push(_SafeStr_6543.findChildByName("palette1") as IItemGridWindow);
         _SafeStr_8034 = _SafeStr_6543.findChildByName("content_notification");
         _SafeStr_2752 = _SafeStr_6543.findChildByName("content_title");
         _SafeStr_8034.visible = false;
         _SafeStr_2752.visible = false;
      }
      
      public function dispose() : void
      {
         if(_SafeStr_7075)
         {
            _SafeStr_7075.dispose();
            _SafeStr_7075 = null;
         }
         if(_SafeStr_7180)
         {
            for each(var _loc1_ in _SafeStr_7180)
            {
               if(_loc1_ != null)
               {
                  _loc1_.dispose();
                  _loc1_ = null;
               }
            }
            _SafeStr_7180 = null;
         }
         _SafeStr_6558 = null;
         if(_SafeStr_6543)
         {
            _SafeStr_6543.dispose();
            _SafeStr_6543 = null;
         }
      }
      
      public function get window() : _SafeCls_5986
      {
         if(_SafeStr_6543 == null)
         {
            return null;
         }
         if(_SafeStr_6543.disposed)
         {
            return null;
         }
         return _SafeStr_6543;
      }
      
      public function initFromList(param1:_SafeCls_6181, param2:String) : void
      {
         var _loc4_:CategoryData = param1.getCategoryData(param2);
         if(!_loc4_)
         {
            return;
         }
         _SafeStr_6543.visible = true;
         _SafeStr_6558 = param1;
         _SafeStr_2629 = param2;
         _SafeStr_7075.removeGridItems();
         if(_loc4_.parts.length == 0)
         {
            _SafeStr_2752.visible = true;
            _SafeStr_8034.visible = true;
            return;
         }
         _SafeStr_2752.visible = false;
         _SafeStr_8034.visible = false;
         for each(var _loc8_ in _SafeStr_7180)
         {
            _loc8_.removeGridItems();
         }
         for each(var _loc5_ in _loc4_.parts)
         {
            if(_loc5_)
            {
               _SafeStr_7075.addGridItem(_loc5_.view);
               _loc5_.view.addEventListener("WME_CLICK",onGridItemClicked);
               if(_loc5_.isSelected)
               {
                  showPalettes(_loc5_.colorLayerCount);
               }
            }
         }
         var _loc3_:int = 0;
         while(true)
         {
            var _loc6_:Array = _loc4_.getPalette(0);
            _loc8_ = _SafeStr_7180[0] as IItemGridWindow;
            _loc3_++;
         }
      }
      
      public function showPalettes(param1:int) : void
      {
         var _loc4_:IScrollableGridWindow = _SafeStr_6543.findChildByName("palette0") as IScrollableGridWindow;
         var _loc3_:IScrollableGridWindow = _SafeStr_6543.findChildByName("palette1") as IScrollableGridWindow;
         var _loc5_:int = int(_SafeStr_7075.width);
         var _loc2_:int = (_SafeStr_7075.width - 10) / 2;
         if(param1 <= 1)
         {
            _loc4_.width = _loc5_;
            _loc4_.visible = true;
            _loc3_.visible = false;
         }
         else
         {
            _loc4_.width = _loc2_;
            _loc3_.width = _loc2_;
            _loc3_.x = _loc4_.right + 10;
            _loc4_.visible = true;
            _loc3_.visible = true;
         }
      }
      
      public function updatePart(param1:int, param2:_SafeCls_5986) : void
      {
         var _loc3_:_SafeCls_5959 = _SafeStr_7075.getGridItemAt(param1);
         if(!_loc3_)
         {
            return;
         }
         _loc3_ = param2;
      }
      
      private function onGridItemClicked(param1:WindowMouseEvent) : void
      {
         var _loc2_:int = 0;
         switch(param1.target.name)
         {
            case "REMOVE_ITEM":
               _loc2_ = _SafeStr_7075.getGridItemIndex(param1.window);
               _SafeStr_6558.selectPart(_SafeStr_2629,_loc2_);
               break;
            case "GET_MORE":
               _SafeStr_6558.controller.manager.catalog.openCatalogPage(_SafeStr_6558.controller.manager.getProperty("catalog.clothes.page"));
               break;
            default:
               _loc2_ = _SafeStr_7075.getGridItemIndex(param1.window);
               _SafeStr_6558.selectPart(_SafeStr_2629,_loc2_);
         }
      }
      
      private function paletteEventProc(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc4_:IItemGridWindow = null;
         var _loc7_:int = 0;
         var _loc3_:_SafeCls_5959 = null;
         var _loc6_:int = 0;
         if(param1.type == "WME_CLICK")
         {
            _loc3_ = param1.window;
            _loc6_ = 0;
            while(_loc6_ < 2)
            {
               if(_SafeStr_7180.length > _loc6_)
               {
                  _loc4_ = _SafeStr_7180[_loc6_] as IItemGridWindow;
                  _loc7_ = _loc4_.getGridItemIndex(_loc3_);
                  if(_loc7_ > -1)
                  {
                     _SafeStr_6558.selectColor(_SafeStr_2629,_loc7_,_loc6_);
                     return;
                  }
               }
               _loc6_++;
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6181 = "_-y15"
 * @identifier _SafeCls_6272 = "_-W"
 * @identifier _SafeStr_2629 = "_-E1c"
 * @identifier _SafeStr_2752 = "_-H1b"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_6558 = "_-b1t"
 * @identifier _SafeStr_7075 = "_-f1B"
 * @identifier _SafeStr_7180 = "_-k1i"
 * @identifier _SafeStr_8034 = "_-nI"
 */
