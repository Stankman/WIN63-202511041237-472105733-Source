package com.sulake.habbo.friendbar.landingview.layout
{
   import com.sulake.core.runtime._SafeCls_75;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.friendbar.landingview.HabboLandingView;
   import com.sulake.habbo.friendbar.landingview.layout.backgroundobjects.*;
   import flash.events.EventDispatcher;
   
   public class MovingBackgroundObjects implements _SafeCls_47, _SafeCls_75
   {
      
      private static const MAX_OBJECTS:int = 20;
      
      private var _landingView:HabboLandingView;
      
      private var _SafeStr_2247:Array = [];
      
      private var _SafeStr_7424:_SafeCls_58 = new _SafeCls_58();
      
      private var _SafeStr_2128:EventDispatcher = new EventDispatcher();
      
      private var _SafeStr_9120:String = "";
      
      public function MovingBackgroundObjects(param1:HabboLandingView)
      {
         super();
         _landingView = param1;
         initializeObjectTypeMapping();
      }
      
      private function initializeObjectTypeMapping() : void
      {
         _SafeStr_7424.add("line",_SafeCls_6482.CLASS_LINEAR);
         _SafeStr_7424.add("spiral",_SafeCls_6482.CLASS_SPIRAL);
         _SafeStr_7424.add("animated",_SafeCls_6482.CLASS_STATIC_ANIMATED);
         _SafeStr_7424.add("randomwalk",_SafeCls_6482.CLASS_RANDOM_WALK);
      }
      
      public function dispose() : void
      {
         _landingView = null;
         for each(var _loc1_ in _SafeStr_2247)
         {
            _loc1_.dispose();
         }
         _SafeStr_2247 = null;
         _SafeStr_7424.reset();
         _SafeStr_7424 = null;
         _SafeStr_2128 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _landingView == null;
      }
      
      public function initialize(param1:_SafeCls_5986) : void
      {
         var _loc4_:int = 0;
         var _loc2_:String = null;
         param1 = _SafeCls_5986(param1.findChildByName("moving_objects_container"));
         if(param1 == null)
         {
            return;
         }
         if(_SafeStr_2247.length > 0)
         {
            return;
         }
         _loc4_ = 1;
         while(_loc4_ <= 20)
         {
            if(_SafeStr_9120 == "")
            {
               _loc2_ = _landingView.getProperty("landing.view.bgobject." + _loc4_);
            }
            else
            {
               _loc2_ = _landingView.getProperty("landing.view." + _SafeStr_9120 + ".bgobject." + _loc4_);
            }
            if(_loc2_ != "")
            {
               var _loc3_:BackgroundObject = getObjectByDataContent(_loc4_,_loc2_,param1);
            }
            _loc4_++;
         }
      }
      
      public function update(param1:uint) : void
      {
         for each(var _loc2_ in _SafeStr_2247)
         {
            _loc2_.update(param1);
         }
      }
      
      private function getObjectByDataContent(param1:int, param2:String, param3:_SafeCls_5986) : BackgroundObject
      {
         var _loc6_:String = null;
         var _loc5_:Class = null;
         var _loc4_:Array = param2.split(";");
         if(_loc4_.length >= 2)
         {
            _loc6_ = _loc4_[1];
            _loc5_ = _SafeStr_7424.getValue(_loc6_);
            if(_loc5_ != null)
            {
               return new _loc5_(param1,param3,_SafeStr_2128,_landingView,param2);
            }
         }
         return null;
      }
      
      public function set timingCode(param1:String) : void
      {
         _SafeStr_9120 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6482 = "_-w1L"
 * @identifier _SafeStr_2128 = "_-125"
 * @identifier _SafeStr_2247 = "_-tC"
 * @identifier _SafeStr_7424 = "_-WA"
 * @identifier _SafeStr_9120 = "_-PU"
 */
