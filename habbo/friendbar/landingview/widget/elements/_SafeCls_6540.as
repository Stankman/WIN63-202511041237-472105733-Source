package com.sulake.habbo.friendbar.landingview.widget.elements
{
   import _SafePkg_477._SafeCls_1031;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.habbo.friendbar.landingview.HabboLandingView;
   import com.sulake.habbo.friendbar.landingview.interfaces.elements.IElementHandler;
   import com.sulake.habbo.friendbar.landingview.interfaces.elements._SafeCls_6506;
   import com.sulake.habbo.friendbar.landingview.widget.GenericWidget;
   
   public class _SafeCls_6540 implements IElementHandler, _SafeCls_6506
   {
      
      private var _SafeStr_2940:IStaticBitmapWrapperWindow;
      
      private var _SafeStr_2288:int;
      
      private var _SafeStr_2494:int;
      
      private var _SafeStr_2682:int;
      
      public function _SafeCls_6540()
      {
         super();
      }
      
      public function initialize(param1:HabboLandingView, param2:_SafeCls_5959, param3:Array, param4:GenericWidget) : void
      {
         _SafeStr_2940 = IStaticBitmapWrapperWindow(param2);
         var _loc5_:String = param3[1];
         _SafeStr_2940.assetUri = _loc5_;
         _SafeStr_2940.x = param3.length > 2 ? int(param3[2]) : 0;
         _SafeStr_2940.y = param3.length > 3 ? int(param3[3]) : 0;
         _SafeCls_48.log("Init Concurrent users meter: " + _loc5_);
         param1.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_1031(onConcurrentUsersGoalProgress));
      }
      
      public function refresh() : void
      {
      }
      
      public function isFloating(param1:Boolean) : Boolean
      {
         return true;
      }
      
      private function onConcurrentUsersGoalProgress(param1:_SafeCls_1031) : void
      {
         _SafeStr_2288 = param1.getParser().state;
         _SafeStr_2494 = param1.getParser().userCount;
         _SafeStr_2682 = param1.getParser().userCountGoal;
         var _loc3_:int = _SafeStr_2494 / _SafeStr_2682 * 100;
         _loc3_ = Math.max(20,Math.min(100,_loc3_));
         _loc3_ = Math.floor(_loc3_ / 10) * 10;
         var _loc2_:String = "challenge_meter_" + _loc3_;
         _SafeStr_2940.assetUri = "${image.library.url}reception/" + _loc2_ + ".png";
         _SafeCls_48.log("Updating meter: " + _loc2_);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_1031 = "_-A1b"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_6506 = "_-D19"
 * @identifier _SafeCls_6540 = "_-p1X"
 * @identifier _SafePkg_477 = "_-U1I"
 * @identifier _SafeStr_2288 = "_-6c"
 * @identifier _SafeStr_2494 = "_-92E"
 * @identifier _SafeStr_2682 = "_-11k"
 * @identifier _SafeStr_2940 = "_-41T"
 */
