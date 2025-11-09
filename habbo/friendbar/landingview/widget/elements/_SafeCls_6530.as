package com.sulake.habbo.friendbar.landingview.widget.elements
{
   import _SafePkg_158._SafeCls_257;
   import _SafePkg_413._SafeCls_700;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.habbo.friendbar.landingview.HabboLandingView;
   import com.sulake.habbo.friendbar.landingview.widget.GenericWidget;
   
   public class _SafeCls_6530 extends _SafeCls_6529
   {
      
      private var _SafeStr_3578:String;
      
      public function _SafeCls_6530()
      {
         super();
      }
      
      override public function initialize(param1:HabboLandingView, param2:_SafeCls_5959, param3:Array, param4:GenericWidget) : void
      {
         super.initialize(param1,param2,param3,param4);
         _SafeStr_3578 = param3[6];
         param1.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_700(onTime));
      }
      
      override public function refresh() : void
      {
         landingView.send(new _SafeCls_257(_SafeStr_3578));
      }
      
      private function onTime(param1:_SafeCls_700) : void
      {
         if(param1.getParser().timeStr == _SafeStr_3578)
         {
            setTimer(param1.getParser().secondsUntil);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_257 = "_-Q1W"
 * @identifier _SafeCls_700 = "_-M2S"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_6529 = "_-J12"
 * @identifier _SafeCls_6530 = "_-71p"
 * @identifier _SafePkg_158 = "_-HQ"
 * @identifier _SafePkg_413 = "_-UU"
 * @identifier _SafeStr_3578 = "_-H1o"
 */
