package com.sulake.habbo.friendbar.landingview.widget.elements
{
   import _SafePkg_512._SafeCls_596;
   import _SafePkg_689._SafeCls_860;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_642;
   import com.sulake.habbo.friendbar.landingview.HabboLandingView;
   import com.sulake.habbo.friendbar.landingview.interfaces.elements._SafeCls_6506;
   import com.sulake.habbo.friendbar.landingview.widget.GenericWidget;
   
   public class _SafeCls_6531 extends _SafeCls_6522 implements _SafeCls_6506
   {
      
      private var _SafeStr_8291:String;
      
      private var _SafeStr_9502:Boolean = true;
      
      public function _SafeCls_6531()
      {
         super();
      }
      
      override public function initialize(param1:HabboLandingView, param2:_SafeCls_5959, param3:Array, param4:GenericWidget) : void
      {
         super.initialize(param1,param2,param3,param4);
         _SafeStr_8291 = param3[2];
         param2.x = int(param3[3]);
         param2.y = int(param3[4]);
         if(param3.length > 5)
         {
            _SafeStr_9502 = param3[5] == "true";
         }
         param1.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_860(onInfo));
         param1.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_642(onReward));
      }
      
      override protected function onClick() : void
      {
         landingView.requestBadge(_SafeStr_8291);
         landingView.tracking.trackGoogle("landingView","click_requestbadge_" + _SafeStr_8291);
      }
      
      override public function refresh() : void
      {
         super.refresh();
         landingView.send(new _SafeCls_596(_SafeStr_8291));
      }
      
      public function isFloating(param1:Boolean) : Boolean
      {
         return _SafeStr_9502;
      }
      
      private function onInfo(param1:_SafeCls_860) : void
      {
         if(param1.getParser().requestCode == _SafeStr_8291)
         {
            window.visible = !param1.getParser().fulfilled;
         }
      }
      
      private function onReward(param1:_SafeCls_642) : void
      {
         if(window)
         {
            landingView.send(new _SafeCls_596(_SafeStr_8291));
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_596 = "_-E1A"
 * @identifier _SafeCls_642 = "_-h6"
 * @identifier _SafeCls_860 = "_-72"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_6506 = "_-D19"
 * @identifier _SafeCls_6522 = "_-i1a"
 * @identifier _SafeCls_6531 = "_-S"
 * @identifier _SafePkg_512 = "_-A2Z"
 * @identifier _SafePkg_689 = "_-S1u"
 * @identifier _SafeStr_8291 = "_-f1g"
 * @identifier _SafeStr_9502 = "_-H1M"
 */
