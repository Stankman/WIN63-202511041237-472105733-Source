package com.sulake.habbo.friendbar.landingview.widget.elements
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.habbo.friendbar.landingview.HabboLandingView;
   import com.sulake.habbo.friendbar.landingview.widget.GenericWidget;
   
   public class _SafeCls_6536 extends _SafeCls_6522
   {
      
      private var _SafeStr_9116:String;
      
      public function _SafeCls_6536()
      {
         super();
      }
      
      override protected function onClick() : void
      {
         landingView.goToRoom(_SafeStr_9116);
         landingView.tracking.trackGoogle("landingView","click_promotedroom" + _SafeStr_9116);
      }
      
      override public function initialize(param1:HabboLandingView, param2:_SafeCls_5959, param3:Array, param4:GenericWidget) : void
      {
         super.initialize(param1,param2,param3,param4);
         if(param3.length > 1)
         {
            _SafeStr_9116 = param3[2];
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_6522 = "_-i1a"
 * @identifier _SafeCls_6536 = "_-O7"
 * @identifier _SafeStr_9116 = "_-NM"
 */
