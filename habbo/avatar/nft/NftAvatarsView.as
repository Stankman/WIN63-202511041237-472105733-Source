package com.sulake.habbo.avatar.nft
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.avatar.common._SafeCls_6310;
   import com.sulake.habbo.avatar.wardrobe.NftOutfit;
   
   public class NftAvatarsView implements _SafeCls_6310
   {
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_6558:NftAvatarsModel;
      
      private var _SafeStr_7882:IItemGridWindow;
      
      public function NftAvatarsView(param1:NftAvatarsModel)
      {
         super();
         _SafeStr_6558 = param1;
      }
      
      public function init() : void
      {
         if(_SafeStr_7882)
         {
            _SafeStr_7882.removeGridItems();
         }
         if(!_window)
         {
            _window = _SafeStr_6558.controller.view.getCategoryContainer("nfts") as _SafeCls_5986;
            _SafeStr_7882 = _window.findChildByName("nfts") as IItemGridWindow;
            _window.visible = false;
         }
         update();
      }
      
      public function dispose() : void
      {
         _SafeStr_7882.removeGridItems();
         _window = null;
         _SafeStr_6558 = null;
      }
      
      public function update() : void
      {
         var _loc2_:_SafeCls_5959 = null;
         _SafeStr_7882.removeGridItems();
         for each(var _loc1_ in _SafeStr_6558.nftAvatars)
         {
            _loc2_ = _loc1_.view.window;
            _SafeStr_7882.addGridItem(_loc2_);
            _loc2_.procedure = nftAvatarsEventProc;
         }
      }
      
      public function getWindowContainer() : _SafeCls_5986
      {
         return _window;
      }
      
      private function nftAvatarsEventProc(param1:_SafeCls_5966, param2:_SafeCls_5959 = null) : void
      {
         var _loc3_:int = 0;
         if(param2 == null)
         {
            param2 = param1.target as _SafeCls_5959;
         }
         if(param1.type == "WME_CLICK")
         {
            _loc3_ = _SafeStr_7882.getGridItemIndex(param2.parent);
            _SafeStr_6558.selectNftAvatar(_loc3_);
         }
      }
      
      public function switchCategory(param1:String) : void
      {
      }
      
      public function showPalettes(param1:String, param2:int) : void
      {
      }
      
      public function reset() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6310 = "_-q1t"
 * @identifier _SafeStr_6558 = "_-b1t"
 * @identifier _SafeStr_7882 = "_-oi"
 */
