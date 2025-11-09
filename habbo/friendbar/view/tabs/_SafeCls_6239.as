package com.sulake.habbo.friendbar.view.tabs
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.events.WindowMouseEvent;
   
   public class _SafeCls_6239 extends Tab
   {
      
      protected static const ICON:String = "icon";
      
      protected static const HEADER:String = "header";
      
      private static const _SafeStr_10861:String = "new_open_messenger_tab_xml";
      
      private static const DEFAULT_COLOR:uint = 8374494;
      
      private static const _SafeStr_10302:uint = 9560569;
      
      private static const FRIENDS_Y_PADDING:int = 10;
      
      private static const _SafeStr_8462:Array = [];
      
      private static const _SafeStr_8426:Array = [];
      
      public function _SafeCls_6239()
      {
         super();
      }
      
      public static function allocate() : _SafeCls_6239
      {
         var _loc1_:_SafeCls_6239 = _SafeStr_8462.length > 0 ? _SafeStr_8462.pop() : new _SafeCls_6239();
         _loc1_._SafeStr_6627 = false;
         _loc1_._window = _loc1_.allocateEntityWindow();
         return _loc1_;
      }
      
      public function allocateEntityWindow() : _SafeCls_5986
      {
         var _loc1_:_SafeCls_5986 = _SafeStr_8426.length > 0 ? _SafeStr_8426.pop() : WINDOWING.buildFromXML(ASSETS.getAssetByName("new_open_messenger_tab_xml").content as XML) as _SafeCls_5986;
         _loc1_.addEventListener("WME_CLICK",onButtonClick);
         _loc1_.addEventListener("WME_OVER",onMouseOver);
         _loc1_.addEventListener("WME_OUT",onMouseOut);
         _loc1_.height = HEIGHT;
         return _loc1_;
      }
      
      private function releaseEntityWindow(param1:_SafeCls_5986) : void
      {
         if(param1 && !param1.disposed)
         {
            param1.procedure = null;
            param1.removeEventListener("WME_CLICK",onMouseClick);
            param1.removeEventListener("WME_OVER",onMouseOver);
            param1.removeEventListener("WME_OUT",onMouseOut);
            param1.width = WIDTH;
            param1.height = HEIGHT;
            if(_SafeStr_8426.indexOf(param1) == -1)
            {
               _SafeStr_8426.push(param1);
            }
         }
      }
      
      override public function recycle() : void
      {
         if(!disposed)
         {
            if(!_SafeStr_6627)
            {
               if(_window)
               {
                  releaseEntityWindow(_window);
                  _window = null;
               }
               _SafeStr_6627 = true;
               _SafeStr_8462.push(this);
            }
         }
      }
      
      override protected function expose() : void
      {
         super.expose();
         _window.color = exposed ? 9560569 : 8374494;
      }
      
      override protected function conceal() : void
      {
         super.conceal();
         _window.color = exposed ? 9560569 : 8374494;
      }
      
      private function onButtonClick(param1:WindowMouseEvent) : void
      {
         if(!disposed && !recycled)
         {
            DATA.toggleMessenger();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6239 = "_-22B"
 * @identifier _SafeStr_6627 = "_-Sk"
 * @identifier _SafeStr_8426 = "_-m1M"
 * @identifier _SafeStr_8462 = "_-Ul"
 * @identifier _SafeStr_10302 = "_-gf"
 * @identifier _SafeStr_10861 = "_-Z1U"
 */
