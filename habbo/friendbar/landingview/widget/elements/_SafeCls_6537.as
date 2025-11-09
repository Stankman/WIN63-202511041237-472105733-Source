package com.sulake.habbo.friendbar.landingview.widget.elements
{
   import _SafePkg_158._SafeCls_620;
   import _SafePkg_158._SafeCls_157;
   import _SafePkg_413._SafeCls_835;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.habbo.friendbar.landingview.HabboLandingView;
   import com.sulake.habbo.friendbar.landingview.widget.GenericWidget;
   
   public class _SafeCls_6537 extends _SafeCls_6522
   {
      
      private var _submittedKey:String;
      
      private var _SafeStr_3031:String;
      
      private var _SafeStr_3469:Boolean;
      
      private var _SafeStr_3207:int;
      
      public function _SafeCls_6537()
      {
         super();
      }
      
      override public function initialize(param1:HabboLandingView, param2:_SafeCls_5959, param3:Array, param4:GenericWidget) : void
      {
         super.initialize(param1,param2,param3,param4);
         _submittedKey = param3[2];
         _SafeStr_3031 = param3[3];
         param1.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_835(onInfo));
      }
      
      override public function refresh() : void
      {
         super.refresh();
         landingView.send(new _SafeCls_620(_SafeStr_3031));
      }
      
      override protected function onClick() : void
      {
         landingView.questEngine.reenableRoomCompetitionWindow();
         if(_SafeStr_3469)
         {
            landingView.navigator.goToPrivateRoom(_SafeStr_3207);
            landingView.tracking.trackGoogle("landingView","click_submittedroom");
         }
         else
         {
            landingView.send(new _SafeCls_157());
            landingView.tracking.trackGoogle("landingView","click_startsubmit");
         }
      }
      
      private function onInfo(param1:_SafeCls_835) : void
      {
         _SafeStr_3469 = param1.getParser().isPartOf;
         _SafeStr_3207 = param1.getParser().targetId;
         if(_SafeStr_3469)
         {
            window.caption = "${" + _submittedKey + "}";
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_157 = "_-Q1h"
 * @identifier _SafeCls_620 = "_-029"
 * @identifier _SafeCls_835 = "_-o1A"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_6522 = "_-i1a"
 * @identifier _SafeCls_6537 = "_-E1x"
 * @identifier _SafePkg_158 = "_-HQ"
 * @identifier _SafePkg_413 = "_-UU"
 * @identifier _SafeStr_3031 = "_-w11"
 * @identifier _SafeStr_3207 = "_-aV"
 * @identifier _SafeStr_3469 = "_-B2k"
 */
