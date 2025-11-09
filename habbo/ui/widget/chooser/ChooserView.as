package com.sulake.habbo.ui.widget.chooser
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events.WindowMouseEvent;
   
   public class ChooserView
   {
      
      private var _SafeStr_6541:ChooserWidgetBase;
      
      private var _SafeStr_2752:String;
      
      private var _window:_SafeCls_6138;
      
      private var _itemList:IItemListWindow;
      
      private var _items:Array;
      
      private var _SafeStr_9216:Boolean;
      
      private var _SafeStr_6990:int;
      
      private const COLOR_EVEN:uint = 4293848814;
      
      private const COLOR_ODD:uint = 0;
      
      private const COLOR_HILITE:uint = 4282169599;
      
      public function ChooserView(param1:ChooserWidgetBase, param2:String)
      {
         super();
         _SafeStr_6541 = param1;
         _SafeStr_2752 = param2;
      }
      
      public function dispose() : void
      {
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      public function isOpen() : Boolean
      {
         return _window != null && Boolean(_window.visible);
      }
      
      public function populate(param1:Array, param2:Boolean) : void
      {
         if(_SafeStr_6541 == null)
         {
            return;
         }
         if(_window == null)
         {
            createWindow();
         }
         if(_window == null || _itemList == null || param1 == null)
         {
            return;
         }
         _itemList.destroyListItems();
         var _loc3_:XmlAsset = XmlAsset(_SafeStr_6541.assets.getAssetByName("chooser_item"));
         if(_loc3_ == null)
         {
            return;
         }
         _items = param1.slice();
         _SafeStr_9216 = param2;
         var _loc6_:int = 0;
         while(0 < param1.length)
         {
            var _loc4_:ChooserItem = param1[0] as ChooserItem;
            if(_loc4_ != null)
            {
               var _loc5_:_SafeCls_5986 = _SafeStr_6541.windowManager.buildFromXML(_loc3_.content as XML) as _SafeCls_5986;
               if(_loc5_ == null)
               {
                  return;
               }
               var _loc7_:ITextWindow = null.findChildByName("itemtext") as ITextWindow;
               if(_loc7_ == null)
               {
                  return;
               }
               null.id = 0;
               if(_SafeStr_9216)
               {
                  null.text = null.name + " id: " + null.id;
               }
               else
               {
                  null.text = null.name;
               }
               null.color = 4293848814;
               null.addEventListener("WME_CLICK",onListItemClicked);
               _itemList.addListItem(null);
            }
            _loc6_++;
         }
         _loc6_ = 0;
         while(0 < _itemList.numListItems)
         {
            _loc5_ = _itemList.getListItemAt(0) as _SafeCls_5986;
            if(_loc5_ != null)
            {
               null.width = _itemList.width;
            }
            _loc6_++;
         }
         _SafeStr_6990 = -1;
      }
      
      private function createWindow() : void
      {
         var _loc1_:XmlAsset = XmlAsset(_SafeStr_6541.assets.getAssetByName("chooser_view"));
         if(_loc1_ == null)
         {
            return;
         }
         _window = _SafeStr_6541.windowManager.buildFromXML(_loc1_.content as XML) as _SafeCls_6138;
         if(_window == null)
         {
            return;
         }
         _window.caption = _SafeStr_2752;
         _itemList = _window.findChildByName("item_list") as IItemListWindow;
         var _loc2_:_SafeCls_5959 = _window.findChildByTag("close");
         if(_loc2_ != null)
         {
            _loc2_.addEventListener("WME_CLICK",onClose);
         }
         if(_window.parent != null)
         {
            _window.x = _window.parent.width - _window.width - 10;
            _window.y = 10;
         }
      }
      
      private function hideWindow() : void
      {
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      private function onListItemClicked(param1:WindowMouseEvent) : void
      {
         if(param1 == null || param1.window == null || _items == null)
         {
            return;
         }
         var _loc3_:int = param1.window.id;
         if(_loc3_ < 0 || _loc3_ > _items.length)
         {
            return;
         }
         var _loc2_:ChooserItem = _items[_loc3_] as ChooserItem;
         if(_loc2_ == null)
         {
            return;
         }
         _SafeStr_6541.choose(_loc2_.id,_loc2_.category);
         highlightItem(_loc3_);
      }
      
      private function highlightItem(param1:int) : void
      {
         var _loc2_:_SafeCls_5986 = null;
         if(_itemList == null || param1 < 0 || param1 > _itemList.numListItems || param1 == _SafeStr_6990)
         {
            return;
         }
         if(_SafeStr_6990 != -1)
         {
            _loc2_ = _itemList.getListItemAt(_SafeStr_6990) as _SafeCls_5986;
            if(_loc2_ != null)
            {
               _loc2_.color = _SafeStr_6990 % 2 ? 0 : 4293848814;
            }
         }
         _loc2_ = _itemList.getListItemAt(param1) as _SafeCls_5986;
         if(_loc2_ != null)
         {
            _loc2_.color = 4282169599;
            _SafeStr_6990 = param1;
         }
      }
      
      public function removeItem(param1:int, param2:int) : void
      {
         var _loc3_:ChooserItem = null;
         var _loc4_:int = 0;
         if(_items == null || _itemList == null)
         {
            return;
         }
         _loc4_ = 0;
         while(_loc4_ < _items.length)
         {
            _loc3_ = _items[_loc4_] as ChooserItem;
            if(_loc3_ != null)
            {
               if(_loc3_.id == param1 && _loc3_.category == param2)
               {
                  _items.splice(_loc4_,1);
                  break;
               }
            }
            _loc4_++;
         }
         populate(_items,_SafeStr_9216);
      }
      
      private function onClose(param1:WindowMouseEvent) : void
      {
         hideWindow();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeStr_2752 = "_-H1b"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_6990 = "_-am"
 * @identifier _SafeStr_9216 = "_-G25"
 */
