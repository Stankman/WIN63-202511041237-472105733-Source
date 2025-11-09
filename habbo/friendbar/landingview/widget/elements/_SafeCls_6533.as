package com.sulake.habbo.friendbar.landingview.widget.elements
{
   import _SafePkg_158._SafeCls_652;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.habbo.friendbar.landingview.HabboLandingView;
   import com.sulake.habbo.friendbar.landingview.widget.GenericWidget;
   
   public class _SafeCls_6533 extends _SafeCls_6522
   {
      
      private var _SafeStr_3031:String;
      
      public function _SafeCls_6533()
      {
         super();
      }
      
      override public function initialize(param1:HabboLandingView, param2:_SafeCls_5959, param3:Array, param4:GenericWidget) : void
      {
         super.initialize(param1,param2,param3,param4);
         _SafeStr_3031 = param3[2];
      }
      
      override protected function onClick() : void
      {
         landingView.questEngine.reenableRoomCompetitionWindow();
         landingView.send(new _SafeCls_652(_SafeStr_3031));
         landingView.tracking.trackGoogle("landingView","click_gotocompetitionroom");
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_652 = "_-d1r"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_6522 = "_-i1a"
 * @identifier _SafeCls_6533 = "_-O1o"
 * @identifier _SafePkg_158 = "_-HQ"
 * @identifier _SafeStr_3031 = "_-w11"
 */
