package com.sulake.habbo.friendbar.landingview.widget.elements
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.habbo.friendbar.landingview.HabboLandingView;
   import com.sulake.habbo.friendbar.landingview.widget.GenericWidget;
   
   public class _SafeCls_6527 extends _SafeCls_6522
   {
      
      private var _SafeStr_2630:String;
      
      private var _SafeStr_8758:String;
      
      public function _SafeCls_6527()
      {
         super();
      }
      
      override public function initialize(param1:HabboLandingView, param2:_SafeCls_5959, param3:Array, param4:GenericWidget) : void
      {
         super.initialize(param1,param2,param3,param4);
         _SafeStr_2630 = param3[2];
         _SafeStr_8758 = param4.configurationCode;
      }
      
      override protected function onClick() : void
      {
         landingView.context.createLinkEvent(_SafeStr_2630);
         landingView.tracking.trackEventLog("LandingView",_SafeStr_8758,"client_link",_SafeStr_2630);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_6522 = "_-i1a"
 * @identifier _SafeCls_6527 = "_-C20"
 * @identifier _SafeStr_2630 = "_-8W"
 * @identifier _SafeStr_8758 = "_-oq"
 */
