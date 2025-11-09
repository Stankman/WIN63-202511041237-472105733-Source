package com.sulake.habbo.avatar.wardrobe
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.habbo.avatar.common.ISideContentView;
   
   public class WardrobeView implements ISideContentView
   {
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_6558:WardrobeModel;
      
      private var _SafeStr_7986:IItemListWindow;
      
      private var _SafeStr_8615:IItemListWindow;
      
      private var _SafeStr_9027:_SafeCls_5959;
      
      public function WardrobeView(param1:WardrobeModel)
      {
         super();
         _SafeStr_6558 = param1;
         var _loc2_:XmlAsset = _SafeStr_6558.controller.manager.assets.getAssetByName("avatareditor_wardrobe_base") as XmlAsset;
         _window = _SafeStr_6558.controller.manager.windowManager.buildFromXML(_loc2_.content as XML) as _SafeCls_5986;
         _SafeStr_7986 = _window.findChildByName("hc_slots") as IItemListWindow;
         _SafeStr_8615 = _window.findChildByName("vip_slots") as IItemListWindow;
         _SafeStr_9027 = _window.findChildByName("slot_template");
         if(_SafeStr_9027)
         {
            _window.removeChild(_SafeStr_9027);
         }
         _window.visible = false;
      }
      
      public function get slotWindowTemplate() : _SafeCls_5959
      {
         return _SafeStr_9027;
      }
      
      public function dispose() : void
      {
         _SafeStr_6558 = null;
         _SafeStr_7986 = null;
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      public function update() : void
      {
         var _loc3_:WardrobeSlot = null;
         var _loc2_:int = 0;
         if(_SafeStr_7986)
         {
            _SafeStr_7986.removeListItems();
         }
         if(_SafeStr_8615)
         {
            _SafeStr_8615.removeListItems();
         }
         var _loc1_:Array = _SafeStr_6558.slots;
         _loc2_ = 0;
         while(_loc2_ < _loc1_.length)
         {
            _loc3_ = _loc1_[_loc2_];
            if(_loc2_ < 5)
            {
               if(_SafeStr_7986)
               {
                  _SafeStr_7986.addListItem(_loc3_.view);
                  _loc3_.view.visible = true;
               }
            }
            else if(_SafeStr_8615)
            {
               _SafeStr_8615.addListItem(_loc3_.view);
               _loc3_.view.visible = true;
            }
            _loc2_++;
         }
      }
      
      public function getWindowContainer() : _SafeCls_5986
      {
         return _window;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_6558 = "_-b1t"
 * @identifier _SafeStr_7986 = "_-51K"
 * @identifier _SafeStr_8615 = "_-rB"
 * @identifier _SafeStr_9027 = "_-w4"
 */
