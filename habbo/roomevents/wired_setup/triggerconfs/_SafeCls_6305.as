package com.sulake.habbo.roomevents.wired_setup.triggerconfs
{
   import com.sulake.habbo.roomevents.wired_setup.common.SliderWindowController;
   import com.sulake.habbo.utils.FriendlyTime;
   import flash.events.Event;
   
   public class _SafeCls_6305 extends _SafeCls_6304
   {
      
      public function _SafeCls_6305()
      {
         super();
      }
      
      override public function get code() : int
      {
         return _SafeCls_6486.PERIODIC_LONG;
      }
      
      override protected function onSliderChange(param1:Event) : void
      {
         var _loc2_:SliderWindowController = null;
         var _loc4_:Number = NaN;
         var _loc3_:String = null;
         if(param1.type == "change")
         {
            _loc2_ = param1.target as SliderWindowController;
            if(_loc2_)
            {
               _loc4_ = _loc2_.getValue();
               _loc3_ = FriendlyTime.getFriendlyTime(roomEvents.localization,_loc4_ * 5);
               roomEvents.localization.registerParameter("wiredfurni.params.setlongtime","time",_loc3_);
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6304 = "_-62d"
 * @identifier _SafeCls_6305 = "_-r1"
 * @identifier _SafeCls_6486 = "_-2h"
 */
